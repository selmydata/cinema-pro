package com.selmydata.cinemapro;

import android.content.Context;
import android.content.ContentValues;
import android.graphics.SurfaceTexture;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraConstrainedHighSpeedCaptureSession;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.params.OutputConfiguration;
import android.hardware.camera2.params.SessionConfiguration;
import android.media.MediaRecorder;
import android.media.MediaScannerConnection;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.os.Build;
import android.os.Environment;
import android.net.Uri;
import android.provider.MediaStore;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Size;
import android.util.Range;
import android.view.Surface;
import android.view.TextureView;
import android.view.WindowManager;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.concurrent.Executor;

/** Camera2 recorder that reuses the selected logical/physical lens route. */
final class Camera2VideoRecorder implements AutoCloseable {
    interface Listener {
        void onStarted(File output);
        void onStopped(File output);
        void onError(String message);
        default void onAudioLevel(float normalized) {}
        default void onAudioProcessingWarning(String message) {}
    }

    private final Context appContext;
    private final CameraManager manager;
    private final AudioManager audioManager;
    private final HandlerThread thread = new HandlerThread("CinemaPro-Camera2Recorder");
    private final Handler worker;
    private final Handler main = new Handler(android.os.Looper.getMainLooper());

    private CameraDevice device;
    private CameraCaptureSession session;
    private MediaRecorder recorder;
    private Surface previewSurface;
    private Surface recorderSurface;
    private volatile boolean recording;
    private volatile boolean preparing;
    private volatile boolean closed;
    private File outputFile;
    private Listener listener;
    private volatile int generation;
    private volatile boolean stopping;
    private CameraParameters requestedCameraParameters;
    private Size requestedVideoSize;
    private Range<Integer> requestedFpsRange;
    private boolean highSpeedRecording;
    private boolean requestedNoiseSuppression;
    private boolean requestedAudioEnabled = true;
    private int requestedAudioDeviceId = -1;
    private String requestedProjectName = "Cinema Pro";
    private final Runnable audioLevelPoll = new Runnable() {
        @Override public void run() {
            if (!recording || closed || recorder == null) return;
            try {
                int amplitude = Math.max(0, recorder.getMaxAmplitude());
                float normalized = amplitude <= 0 ? 0f
                        : Math.min(1f, (float) (Math.log10(amplitude + 1d) / 4.52d));
                Listener target = listener;
                if (target != null) main.post(() -> {
                    if (recording && !closed) target.onAudioLevel(normalized);
                });
            } catch (RuntimeException ignored) {
            }
            if (recording && !closed) worker.postDelayed(this, 90L);
        }
    };

    Camera2VideoRecorder(Context context) {
        appContext = context.getApplicationContext();
        manager = (CameraManager) appContext.getSystemService(Context.CAMERA_SERVICE);
        audioManager = (AudioManager) appContext.getSystemService(Context.AUDIO_SERVICE);
        thread.start();
        worker = new Handler(thread.getLooper());
    }

    boolean isRecording() {
        return recording;
    }

    boolean isBusy() {
        return recording || preparing || stopping;
    }

    void start(CameraController.LensCandidate lens, TextureView view,
               Size requestedSize, Range<Integer> fpsRange, boolean highSpeed,
               CameraParameters cameraParameters, boolean noiseSuppression,
               boolean audioEnabled, int audioDeviceId, String projectName, Listener listener) {
        if (closed || stopping || recording || preparing) return;
        preparing = true;
        this.listener = listener;
        requestedVideoSize = requestedSize;
        requestedFpsRange = fpsRange;
        requestedCameraParameters = cameraParameters;
        requestedNoiseSuppression = noiseSuppression;
        requestedAudioEnabled = audioEnabled;
        requestedAudioDeviceId = audioDeviceId;
        requestedProjectName = safeFolderName(projectName);
        highSpeedRecording = highSpeed && !lens.physical
                && Build.VERSION.SDK_INT >= Build.VERSION_CODES.M;
        if (highSpeed && !highSpeedRecording) {
            preparing = false;
            postError("High-speed recording is unavailable for this camera route");
            return;
        }
        final int request = ++generation;
        worker.post(() -> prepareAndOpen(lens, view, request));
    }

    private void prepareAndOpen(CameraController.LensCandidate lens,
                                TextureView view, int request) {
        if (closed || request != generation) return;
        SurfaceTexture texture = view.getSurfaceTexture();
        if (texture == null) {
            fail("Preview surface is not ready");
            return;
        }

        try {
            CameraCharacteristics c = manager.getCameraCharacteristics(lens.parentId);
            android.hardware.camera2.params.StreamConfigurationMap map =
                    c.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
            Size[] recordingSizes = map == null ? null
                    : highSpeedRecording && Build.VERSION.SDK_INT >= Build.VERSION_CODES.M
                    ? map.getHighSpeedVideoSizes()
                    : map.getOutputSizes(MediaRecorder.class);
            int frameRate = requestedFpsRange == null ? 30 : requestedFpsRange.getUpper();
            Size size = chooseVideoSize(recordingSizes, requestedVideoSize,
                    highSpeedRecording, frameRate);
            if (size == null) {
                fail("Camera does not expose a MediaRecorder output size");
                return;
            }

            File movies = appContext.getExternalFilesDir(Environment.DIRECTORY_MOVIES);
            if (movies == null) movies = new File(appContext.getFilesDir(), "Movies");
            File folder = new File(new File(movies, "CinemaPro"), requestedProjectName);
            if (!folder.exists() && !folder.mkdirs()) {
                fail("Cannot create the Cinema Pro clip folder");
                return;
            }
            outputFile = new File(folder, "CinemaPro-" + System.currentTimeMillis() + ".mp4");

            Integer sensorOrientationValue =
                    c.get(CameraCharacteristics.SENSOR_ORIENTATION);
            int sensorOrientation = sensorOrientationValue == null ? 0 : sensorOrientationValue;
            Integer facing = c.get(CameraCharacteristics.LENS_FACING);
            boolean frontFacing = facing != null
                    && facing == CameraCharacteristics.LENS_FACING_FRONT;
            WindowManager windowManager = (WindowManager)
                    appContext.getSystemService(Context.WINDOW_SERVICE);
            int displayRotation = windowManager == null
                    ? Surface.ROTATION_0 : windowManager.getDefaultDisplay().getRotation();
            int orientationHint = CameraOrientation.calculate(sensorOrientation,
                    CameraOrientation.displayRotationDegrees(displayRotation), frontFacing);

            texture.setDefaultBufferSize(size.getWidth(), size.getHeight());
            previewSurface = new Surface(texture);
            AudioDeviceInfo preferredInput = requestedAudioEnabled
                    ? findPreferredInput(requestedAudioDeviceId) : null;
            recorder = createRecorder(size, outputFile,
                    requestedFpsRange == null ? 30 : requestedFpsRange.getUpper(),
                    orientationHint, preferredInput, requestedNoiseSuppression,
                    requestedAudioEnabled);
            recorderSurface = recorder.getSurface();

            manager.openCamera(lens.parentId, new CameraDevice.StateCallback() {
                @Override public void onOpened(CameraDevice opened) {
                    if (closed || request != generation) {
                        opened.close();
                        return;
                    }
                    device = opened;
                    configureRecordingSession(opened, lens, request);
                }
                @Override public void onDisconnected(CameraDevice camera) {
                    camera.close();
                    if (device == camera) device = null;
                    if (closed || request != generation) return;
                    fail("Camera disconnected during recording setup");
                }
                @Override public void onError(CameraDevice camera, int error) {
                    camera.close();
                    if (device == camera) device = null;
                    if (closed || request != generation) return;
                    fail("Camera open error " + error);
                }
            }, worker);
        } catch (CameraAccessException | SecurityException | IllegalArgumentException
                 | IllegalStateException | IOException e) {
            fail("Cannot prepare video recording: " + e.getMessage());
        }
    }

    private AudioDeviceInfo findPreferredInput(int deviceId) {
        if (deviceId < 0) return null;
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P || audioManager == null) {
            postAudioProcessingWarning("Custom microphone routing requires Android 9 or newer; using the system default.");
            return null;
        }
        for (AudioDeviceInfo device : audioManager.getDevices(AudioManager.GET_DEVICES_INPUTS)) {
            if (device.getId() == deviceId) return device;
        }
        postAudioProcessingWarning("The selected microphone is no longer connected; using the system default.");
        return null;
    }

    private MediaRecorder createRecorder(Size size, File file, int frameRate,
                                         int orientationHint, AudioDeviceInfo preferredInput,
                                         boolean voiceProcessedInput, boolean audioEnabled)
            throws IOException {
        MediaRecorder value = Build.VERSION.SDK_INT >= Build.VERSION_CODES.S
                ? new MediaRecorder(appContext) : new MediaRecorder();
        if (audioEnabled) {
            value.setAudioSource(voiceProcessedInput
                    ? MediaRecorder.AudioSource.VOICE_COMMUNICATION
                    : MediaRecorder.AudioSource.CAMCORDER);
            if (preferredInput != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.P
                    && !value.setPreferredDevice(preferredInput)) {
                postAudioProcessingWarning("The selected microphone could not be applied; using the system default.");
            }
        }
        value.setVideoSource(MediaRecorder.VideoSource.SURFACE);
        value.setOutputFormat(MediaRecorder.OutputFormat.MPEG_4);
        value.setOutputFile(file.getAbsolutePath());
        frameRate = Math.max(1, frameRate);
        value.setVideoEncodingBitRate(VideoEncoderCapabilities.recommendedAvcBitrate(
                size, frameRate));
        value.setVideoFrameRate(frameRate);
        value.setVideoSize(size.getWidth(), size.getHeight());
        value.setVideoEncoder(MediaRecorder.VideoEncoder.H264);
        if (audioEnabled) {
            value.setAudioEncoder(MediaRecorder.AudioEncoder.AAC);
            value.setAudioEncodingBitRate(192_000);
            value.setAudioSamplingRate(48_000);
        }
        value.setOrientationHint(orientationHint);
        value.setOnErrorListener((failedRecorder, what, extra) -> worker.post(() -> {
            if (closed || stopping || failedRecorder != recorder) return;
            fail("MediaRecorder error " + what + " (extra " + extra + ")");
        }));
        value.setOnInfoListener((infoRecorder, what, extra) -> {
            if (what == MediaRecorder.MEDIA_RECORDER_INFO_MAX_DURATION_REACHED
                    || what == MediaRecorder.MEDIA_RECORDER_INFO_MAX_FILESIZE_REACHED) {
                worker.post(() -> {
                    if (closed || infoRecorder != recorder || stopping) return;
                    stop();
                });
            }
        });
        value.prepare();
        return value;
    }

    private void configureRecordingSession(CameraDevice camera,
            CameraController.LensCandidate lens, int request) {
        CameraCaptureSession.StateCallback callback = new CameraCaptureSession.StateCallback() {
            @Override public void onConfigured(CameraCaptureSession configured) {
                if (closed || request != generation) {
                    configured.close();
                    return;
                }
                session = configured;
                try {
                    CaptureRequest.Builder builder =
                            camera.createCaptureRequest(CameraDevice.TEMPLATE_RECORD);
                    builder.addTarget(previewSurface);
                    builder.addTarget(recorderSurface);
                    if (highSpeedRecording) {
                        // Constrained high-speed sessions only accept a restricted request set.
                        builder.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);
                        builder.set(CaptureRequest.CONTROL_AF_MODE,
                                CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO);
                        if (requestedFpsRange != null) {
                            builder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, requestedFpsRange);
                        }
                    } else if (requestedCameraParameters != null) {
                        requestedCameraParameters.applyTo(builder);
                    } else {
                        builder.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);
                        builder.set(CaptureRequest.CONTROL_AF_MODE,
                                CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO);
                        if (requestedFpsRange != null) {
                            builder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, requestedFpsRange);
                        }
                    }
                    if (highSpeedRecording
                            && configured instanceof CameraConstrainedHighSpeedCaptureSession) {
                        CameraConstrainedHighSpeedCaptureSession hfr =
                                (CameraConstrainedHighSpeedCaptureSession) configured;
                        hfr.setRepeatingBurst(hfr.createHighSpeedRequestList(builder.build()),
                                null, worker);
                    } else {
                        configured.setRepeatingRequest(builder.build(), null, worker);
                    }
                    recorder.start();
                    preparing = false;
                    recording = true;
                    worker.removeCallbacks(audioLevelPoll);
                    if (requestedAudioEnabled) worker.post(audioLevelPoll);
                    postStarted(outputFile);
                } catch (Exception e) {
                    fail("Could not start video stream: " + e.getMessage());
                }
            }

            @Override public void onConfigureFailed(CameraCaptureSession failed) {
                failed.close();
                if (closed || request != generation) return;
                fail("Camera HAL rejected the recording session");
            }
        };

        try {
            if (highSpeedRecording) {
                camera.createConstrainedHighSpeedCaptureSession(
                        Arrays.asList(previewSurface, recorderSurface), callback, worker);
            } else if (lens.physical && Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                OutputConfiguration preview = new OutputConfiguration(previewSurface);
                preview.setPhysicalCameraId(lens.id);
                OutputConfiguration video = new OutputConfiguration(recorderSurface);
                video.setPhysicalCameraId(lens.id);
                Executor executor = command -> worker.post(command);
                camera.createCaptureSession(new SessionConfiguration(
                        SessionConfiguration.SESSION_REGULAR,
                        Arrays.asList(preview, video), executor, callback));
            } else {
                camera.createCaptureSession(Arrays.asList(previewSurface, recorderSurface),
                        callback, worker);
            }
        } catch (CameraAccessException | IllegalArgumentException | IllegalStateException e) {
            fail("Could not configure recording session: " + e.getMessage());
        }
    }

    void stop() {
        if (closed || stopping) return;
        stopping = true;
        worker.post(() -> {
            worker.removeCallbacks(audioLevelPoll);
            boolean wasRecording = recording;
            boolean hadWork = preparing || recording || session != null
                    || device != null || recorder != null;
            if (!hadWork) {
                stopping = false;
                return;
            }

            generation++;
            File finishedFile = outputFile;
            String finishedProject = requestedProjectName;
            boolean saved = false;
            String failure = null;
            try {
                if (session != null) {
                    try { session.stopRepeating(); } catch (Exception ignored) {}
                    try { session.abortCaptures(); } catch (Exception ignored) {}
                }
                if (wasRecording) {
                    if (recorder == null) {
                        failure = "Recording stopped without an active encoder";
                    } else {
                        recorder.stop();
                        saved = finishedFile != null && finishedFile.isFile()
                                && finishedFile.length() > 0;
                        if (!saved) failure = "The recording did not produce a valid video file";
                    }
                } else {
                    failure = "Recording setup was cancelled";
                }
            } catch (RuntimeException e) {
                failure = "Recording was too short or the encoder failed: " + e.getMessage();
            } finally {
                recording = false;
                preparing = false;
                cleanup(!saved);
                stopping = false;
            }

            if (saved) {
                try {
                    publishVideoToGallery(finishedFile, finishedProject);
                } catch (IOException | RuntimeException e) {
                    android.util.Log.w("CinemaProRecorder",
                            "Video saved in the project folder but gallery indexing failed", e);
                }
                postStopped(finishedFile);
            } else {
                postError(failure == null ? "Recording could not be saved" : failure);
            }
        });
    }

    private void publishVideoToGallery(File source, String projectName) throws IOException {
        if (source == null || !source.isFile() || source.length() == 0) {
            throw new IOException("Recording file is not available for gallery publishing");
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            MediaScannerConnection.scanFile(appContext, new String[]{source.getAbsolutePath()},
                    new String[]{"video/mp4"}, null);
            return;
        }

        ContentValues values = new ContentValues();
        values.put(MediaStore.Video.Media.DISPLAY_NAME, source.getName());
        values.put(MediaStore.Video.Media.MIME_TYPE, "video/mp4");
        values.put(MediaStore.Video.Media.RELATIVE_PATH,
                Environment.DIRECTORY_MOVIES + "/CinemaPro/" + safeFolderName(projectName));
        values.put(MediaStore.Video.Media.IS_PENDING, 1);

        Uri item = appContext.getContentResolver().insert(
                MediaStore.Video.Media.EXTERNAL_CONTENT_URI, values);
        if (item == null) throw new IOException("MediaStore refused the video");

        try (InputStream input = new FileInputStream(source);
             OutputStream output = appContext.getContentResolver().openOutputStream(item)) {
            if (output == null) throw new IOException("Could not open gallery video stream");
            byte[] buffer = new byte[64 * 1024];
            int read;
            while ((read = input.read(buffer)) != -1) output.write(buffer, 0, read);
            output.flush();
            ContentValues publish = new ContentValues();
            publish.put(MediaStore.Video.Media.IS_PENDING, 0);
            appContext.getContentResolver().update(item, publish, null, null);
        } catch (IOException | RuntimeException e) {
            appContext.getContentResolver().delete(item, null, null);
            throw e;
        }
    }

    private static Size chooseVideoSize(Size[] sizes, Size preferred,
                                         boolean requirePreferred, int frameRate) {
        if (sizes == null || sizes.length == 0) return null;
        if (preferred != null) {
            for (Size size : sizes) {
                if (size.equals(preferred)
                        && VideoEncoderCapabilities.supportsSizeAndRate(size, frameRate)) {
                    return size;
                }
            }
            if (requirePreferred) return null;
        }
        return Arrays.stream(sizes)
                .filter(s -> s.getWidth() >= 640 && s.getHeight() >= 360)
                .filter(s -> (double) s.getWidth() / s.getHeight() > 1.70
                        && (double) s.getWidth() / s.getHeight() < 1.80)
                .filter(s -> VideoEncoderCapabilities.supportsSizeAndRate(s, frameRate))
                .min(Comparator.comparingLong(s -> Math.abs(
                        (long) s.getWidth() * s.getHeight() - 1920L * 1080L)))
                .orElseGet(() -> Arrays.stream(sizes)
                        .filter(s -> VideoEncoderCapabilities.supportsSizeAndRate(s, frameRate))
                        .max(Comparator.comparingLong(
                                s -> (long) s.getWidth() * s.getHeight())).orElse(null));
    }

    private static String safeFolderName(String value) {
        if (value == null || value.trim().isEmpty()) return "Cinema_Pro";
        String safe = value.trim().replaceAll("[^A-Za-z0-9._-]+", "_")
                .replaceAll("^\\.+", "");
        return safe.isEmpty() ? "Cinema_Pro" : safe;
    }

    private void fail(String message) {
        recording = false;
        preparing = false;
        worker.removeCallbacks(audioLevelPoll);
        cleanup(true);
        stopping = false;
        postError(message);
    }

    private void cleanup(boolean deleteIncomplete) {
        if (session != null) {
            try { session.stopRepeating(); } catch (Exception ignored) {}
            session.close();
            session = null;
        }
        if (device != null) {
            device.close();
            device = null;
        }
        if (recorder != null) {
            try { recorder.reset(); } catch (Exception ignored) {}
            try { recorder.release(); } catch (Exception ignored) {}
            recorder = null;
        }
        if (recorderSurface != null) {
            recorderSurface.release();
            recorderSurface = null;
        }
        if (previewSurface != null) {
            previewSurface.release();
            previewSurface = null;
        }
        if (deleteIncomplete && outputFile != null) outputFile.delete();
        outputFile = null;
        requestedCameraParameters = null;
        requestedAudioEnabled = false;
    }

    private void postStarted(File file) {
        Listener target = listener;
        main.post(() -> { if (!closed && target != null) target.onStarted(file); });
    }

    private void postStopped(File file) {
        Listener target = listener;
        main.post(() -> { if (!closed && target != null) target.onStopped(file); });
    }

    private void postAudioProcessingWarning(String message) {
        Listener target = listener;
        main.post(() -> { if (!closed && target != null) target.onAudioProcessingWarning(message); });
    }

    private void postError(String message) {
        Listener target = listener;
        main.post(() -> { if (!closed && target != null) target.onError(message); });
    }

    @Override public void close() {
        closed = true;
        stopping = true;
        worker.post(() -> {
            worker.removeCallbacks(audioLevelPoll);
            File finishedFile = outputFile;
            boolean saved = false;
            if (recording && recorder != null) {
                try {
                    recorder.stop();
                    saved = finishedFile != null && finishedFile.isFile()
                            && finishedFile.length() > 0;
                } catch (Exception ignored) {
                }
            }
            recording = false;
            preparing = false;
            generation++;
            cleanup(!saved);
        });
        thread.quitSafely();
    }
}
