package com.selmydata.cinemapro;

import android.content.Context;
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
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.media.audiofx.AudioEffect;
import android.media.audiofx.NoiseSuppressor;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Size;
import android.util.Range;
import android.view.Surface;
import android.view.TextureView;

import java.io.File;
import java.io.IOException;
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
    private NoiseSuppressor noiseSuppressor;
    private Surface previewSurface;
    private Surface recorderSurface;
    private volatile boolean recording;
    private volatile boolean preparing;
    private volatile boolean closed;
    private File outputFile;
    private Listener listener;
    private int generation;
    private Size requestedVideoSize;
    private Range<Integer> requestedFpsRange;
    private boolean highSpeedRecording;
    private boolean requestedNoiseSuppression;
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
        return recording || preparing;
    }

    void start(CameraController.LensCandidate lens, TextureView view,
               Size requestedSize, Range<Integer> fpsRange, boolean highSpeed,
               boolean noiseSuppression, int audioDeviceId, String projectName, Listener listener) {
        if (closed || recording || preparing) return;
        preparing = true;
        this.listener = listener;
        requestedVideoSize = requestedSize;
        requestedFpsRange = fpsRange;
        requestedNoiseSuppression = noiseSuppression;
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
            postError("Preview surface is not ready");
            return;
        }

        try {
            CameraCharacteristics c = manager.getCameraCharacteristics(lens.parentId);
            android.hardware.camera2.params.StreamConfigurationMap map =
                    c.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
            Size size = chooseVideoSize(map == null ? null
                    : map.getOutputSizes(MediaRecorder.class), requestedVideoSize,
                    highSpeedRecording);
            if (size == null) {
                postError("Camera does not expose a MediaRecorder output size");
                return;
            }

            File movies = appContext.getExternalFilesDir(Environment.DIRECTORY_MOVIES);
            if (movies == null) movies = new File(appContext.getFilesDir(), "Movies");
            File folder = new File(new File(movies, "CinemaPro"), requestedProjectName);
            if (!folder.exists() && !folder.mkdirs()) {
                postError("Cannot create the Cinema Pro clip folder");
                return;
            }
            outputFile = new File(folder, "CinemaPro-" + System.currentTimeMillis() + ".mp4");

            texture.setDefaultBufferSize(size.getWidth(), size.getHeight());
            previewSurface = new Surface(texture);
            AudioDeviceInfo preferredInput = findPreferredInput(requestedAudioDeviceId);
            recorder = createRecorder(size, outputFile,
                    requestedFpsRange == null ? 30 : requestedFpsRange.getUpper(), preferredInput);
            if (requestedNoiseSuppression) configureNoiseSuppression(recorder);
            recorderSurface = recorder.getSurface();

            manager.openCamera(lens.parentId, new CameraDevice.StateCallback() {
                @Override public void onOpened(CameraDevice opened) {
                    if (closed || request != generation) {
                        opened.close();
                        cleanup(false);
                        return;
                    }
                    device = opened;
                    configureRecordingSession(opened, lens, request);
                }
                @Override public void onDisconnected(CameraDevice camera) {
                    camera.close();
                    if (device == camera) device = null;
                    fail("Camera disconnected during recording setup");
                }
                @Override public void onError(CameraDevice camera, int error) {
                    camera.close();
                    if (device == camera) device = null;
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
                                         AudioDeviceInfo preferredInput) throws IOException {
        MediaRecorder value = Build.VERSION.SDK_INT >= Build.VERSION_CODES.S
                ? new MediaRecorder(appContext) : new MediaRecorder();
        value.setAudioSource(MediaRecorder.AudioSource.MIC);
        if (preferredInput != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.P
                && !value.setPreferredDevice(preferredInput)) {
            postAudioProcessingWarning("The selected microphone could not be applied; using the system default.");
        }
        value.setVideoSource(MediaRecorder.VideoSource.SURFACE);
        value.setOutputFormat(MediaRecorder.OutputFormat.MPEG_4);
        value.setOutputFile(file.getAbsolutePath());
        frameRate = Math.max(1, frameRate);
        long suggestedBitrate = (long) size.getWidth() * size.getHeight()
                * frameRate * 2L;
        value.setVideoEncodingBitRate((int) Math.min(100_000_000L,
                Math.max(4_000_000L, suggestedBitrate)));
        value.setVideoFrameRate(frameRate);
        value.setVideoSize(size.getWidth(), size.getHeight());
        value.setVideoEncoder(MediaRecorder.VideoEncoder.H264);
        value.setAudioEncoder(MediaRecorder.AudioEncoder.AAC);
        value.setAudioEncodingBitRate(192_000);
        value.setAudioSamplingRate(48_000);
        value.setOrientationHint(0);
        value.prepare();
        return value;
    }

    private void configureNoiseSuppression(MediaRecorder value) {
        Listener target = listener;
        if (!NoiseSuppressor.isAvailable()) {
            postAudioProcessingWarning("Noise reduction is unavailable on this device; recording without it.");
            return;
        }
        try {
            noiseSuppressor = NoiseSuppressor.create(value.getAudioSessionId());
            if (noiseSuppressor == null
                    || noiseSuppressor.setEnabled(true) != AudioEffect.SUCCESS) {
                if (noiseSuppressor != null) {
                    try { noiseSuppressor.release(); } catch (RuntimeException ignored) {}
                    noiseSuppressor = null;
                }
                postAudioProcessingWarning("The audio device rejected noise reduction; recording without it.");
            }
        } catch (RuntimeException e) {
            if (noiseSuppressor != null) {
                try { noiseSuppressor.release(); } catch (RuntimeException ignored) {}
                noiseSuppressor = null;
            }
            postAudioProcessingWarning("Could not enable noise reduction: " + e.getMessage());
        }
    }

    private void configureRecordingSession(CameraDevice camera,
            CameraController.LensCandidate lens, int request) {
        CameraCaptureSession.StateCallback callback = new CameraCaptureSession.StateCallback() {
            @Override public void onConfigured(CameraCaptureSession configured) {
                if (closed || request != generation) {
                    configured.close();
                    cleanup(false);
                    return;
                }
                session = configured;
                try {
                    CaptureRequest.Builder builder =
                            camera.createCaptureRequest(CameraDevice.TEMPLATE_RECORD);
                    builder.addTarget(previewSurface);
                    builder.addTarget(recorderSurface);
                    builder.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);
                    builder.set(CaptureRequest.CONTROL_AF_MODE,
                            CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO);
                    if (requestedFpsRange != null) {
                        builder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, requestedFpsRange);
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
                    worker.post(audioLevelPoll);
                    postStarted(outputFile);
                } catch (Exception e) {
                    fail("Could not start video stream: " + e.getMessage());
                }
            }

            @Override public void onConfigureFailed(CameraCaptureSession failed) {
                failed.close();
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
        if (!recording && session == null) return;
        worker.post(() -> {
            worker.removeCallbacks(audioLevelPoll);
            File finishedFile = outputFile;
            boolean saved = false;
            try {
                if (session != null) {
                    try { session.stopRepeating(); } catch (Exception ignored) {}
                    try { session.abortCaptures(); } catch (Exception ignored) {}
                }
                if (recorder != null && recording) {
                    recorder.stop();
                    saved = finishedFile != null && finishedFile.exists()
                            && finishedFile.length() > 0;
                }
            } catch (RuntimeException e) {
                if (finishedFile != null) finishedFile.delete();
                postError("Recording was too short or the encoder failed: " + e.getMessage());
            } finally {
                recording = false;
                preparing = false;
                cleanup(false);
            }
            if (saved) postStopped(finishedFile);
        });
    }

    private static Size chooseVideoSize(Size[] sizes, Size preferred, boolean requirePreferred) {
        if (sizes == null || sizes.length == 0) return null;
        if (preferred != null) {
            for (Size size : sizes) if (size.equals(preferred)) return size;
            if (requirePreferred) return null;
        }
        return Arrays.stream(sizes)
                .filter(s -> s.getWidth() >= 640 && s.getHeight() >= 360)
                .filter(s -> (double) s.getWidth() / s.getHeight() > 1.70
                        && (double) s.getWidth() / s.getHeight() < 1.80)
                .min(Comparator.comparingLong(s -> Math.abs(
                        (long) s.getWidth() * s.getHeight() - 1920L * 1080L)))
                .orElseGet(() -> Arrays.stream(sizes).max(Comparator.comparingLong(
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
        cleanup(false);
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
        if (noiseSuppressor != null) {
            try { noiseSuppressor.setEnabled(false); } catch (RuntimeException ignored) {}
            try { noiseSuppressor.release(); } catch (RuntimeException ignored) {}
            noiseSuppressor = null;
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
        generation++;
        worker.post(() -> {
            worker.removeCallbacks(audioLevelPoll);
            if (recording && recorder != null) {
                try { recorder.stop(); } catch (Exception ignored) {}
            }
            recording = false;
            preparing = false;
            cleanup(false);
        });
        thread.quitSafely();
    }
}
