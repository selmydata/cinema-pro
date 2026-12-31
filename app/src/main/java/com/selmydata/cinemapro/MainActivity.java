package com.selmydata.cinemapro;

import android.Manifest;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.ContentValues;
import android.content.IntentFilter;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.drawable.GradientDrawable;
import android.media.MediaScannerConnection;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.net.Uri;
import android.graphics.Rect;
import android.graphics.Matrix;
import android.graphics.Color;
import android.graphics.SurfaceTexture;
import android.hardware.camera2.CaptureRequest;
import android.os.Bundle;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;
import android.util.Range;
import android.util.Size;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.TextureView;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.GridLayout;
import android.widget.HorizontalScrollView;
import android.widget.ScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TableLayout;
import android.widget.TableRow;
import android.widget.TextView;
import android.widget.Toast;

import com.sonymobile.cinemapro.view.widget.SettingsButton;
import com.sonymobile.cinemapro.view.widget.AudioLevelWidget;
import com.sonymobile.cinemapro.view.widget.BatteryTextView;
import com.sonymobile.cinemapro.view.widget.ClipBillboardView;
import com.sonymobile.cinemapro.view.widget.HistogramView;
import com.sonymobile.cinemapro.view.widget.MemoryView;
import com.sonymobile.cinemapro.view.widget.FrameLineView;
import com.sonymobile.cinemapro.view.widget.GridLineView;
import com.sonymobile.cinemapro.view.widget.TouchAutoFocusView;
import com.sonymobile.cinemapro.view.widget.ZoomView;
import com.sonymobile.cinemapro.view.widget.SpiritLevelView;
import com.sonymobile.cinemapro.view.widget.MeteredManualView;
import androidx.constraintlayout.widget.ConstraintLayout;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public final class MainActivity extends Activity {
    private static final String TAG = "CinemaProCamera2";
    private static final int CAMERA_PERMISSION = 41;
    private static final int RECORD_PERMISSION = 42;
    private static final String PREFS = "cinema_pro_project";
    private static final String PREF_PROJECT_NAME = "project_name";
    private static final String PREF_PROJECTS = "projects";
    private static final String PROJECT_BROWSER_TAG = "sony-cinema-pro-project-browser";
    private static final String VIDEO_CODEC_LABEL = "H.264";

    private TextureView preview;
    private float pinchZoomRatio = 1f;
    private boolean pinchGestureActive;
    private volatile boolean previewFrameReceived;
    private FrameLayout surfaceContainer;
    private View viewFinderOverlay;
    private TouchAutoFocusView touchFocusView;
    private MeteredManualView meteredManualView;
    private View spiritLevelView;
    private int selectedFrameGuideIndex = SonyGlobalMenuDialog.GUIDE_OFF;
    private static final float[] FRAME_GUIDE_RATIOS = {
            2.39f, 2f, 16f / 9f, 4f / 3f, 0f
    };
    private TextView projectNameView;
    private TextView clipValueView;
    private View controlRoot;
    private ViewFinderOverlayViews finderOverlayViews;
    private SettingsButton lensTile;
    private SettingsButton lookTile;
    private SettingsButton captureFpsTile;
    private SettingsButton irisTile;
    private SettingsButton wbTile;
    private SettingsButton isoTile;
    private SettingsButton focusTile;
    private SettingsButton shutterTile;
    private SettingsButton resolutionTile;
    private SettingsButton fpsTile;

    private CameraController cameraController;
    private Camera2PreviewController previewController;
    private Camera2VideoRecorder videoRecorder;
    private ImageView recordButton;
    private AudioLevelWidget audioLevelWidget;
    private BatteryTextView batteryTextView;
    private MemoryView memoryView;
    private ClipBillboardView clipBillboardView;
    private TextView recordTimeText;
    private TextView hdrValueText;
    private TextView formatValueText;
    private final Handler uiHandler = new Handler(Looper.getMainLooper());
    private final ExecutorService mediaIo = Executors.newSingleThreadExecutor(runnable -> {
        Thread thread = new Thread(runnable, "CinemaPro-MediaIO");
        thread.setDaemon(true);
        return thread;
    });
    private long recordingStartElapsed;
    private int recordingFrameRate = 30;
    private boolean batteryReceiverRegistered;
    private final BroadcastReceiver batteryReceiver = new BroadcastReceiver() {
        @Override public void onReceive(android.content.Context context, Intent intent) {
            if (batteryTextView != null) batteryTextView.updateFromStickyIntent(intent);
        }
    };
    private final Runnable timecodeRunnable = new Runnable() {
        @Override public void run() {
            if (!recording || recordTimeText == null) return;
            long elapsed = Math.max(0L, SystemClock.elapsedRealtime() - recordingStartElapsed);
            long fps = Math.max(1, recordingFrameRate);
            long totalFrames = elapsed * fps / 1000L;
            long hours = totalFrames / (fps * 3600L);
            long minutes = (totalFrames / (fps * 60L)) % 60L;
            long seconds = (totalFrames / fps) % 60L;
            long frames = totalFrames % fps;
            recordTimeText.setText(String.format(Locale.US, "%02d:%02d:%02d:%02d",
                    hours, minutes, seconds, frames));
            uiHandler.postDelayed(this, 33L);
        }
    };
    private CameraController.LensCandidate selected;
    private Camera2Capabilities capabilities;
    private LensStateSnapshot pendingLensRollback;
    private boolean lensSelectionPending;
    private long lensSelectionGeneration;
    private final List<CameraController.LensCandidate> discovered = new ArrayList<>();
    private final List<Integer> selectedSettingLayoutIds = new ArrayList<>();

    private int manualIso = 400;
    private long manualExposureNs = 16_666_667L;
    private boolean manualExposureActive;
    private double autoExposureProduct;
    private boolean customWhiteBalance;
    private boolean whiteBalanceLocked;
    private int whiteBalanceKelvin = 5600;
    private int whiteBalanceTint;
    private int selectedAwbMode = CaptureRequest.CONTROL_AWB_MODE_AUTO;
    private int selectedTonemapMode = CaptureRequest.TONEMAP_MODE_FAST;
    private int selectedAfMode = CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO;
    private Integer selectedExposureCompensation = 0;
    private Float selectedAperture;
    private Float selectedManualFocus;
    private Range<Integer> selectedFpsRange;
    private Camera2Capabilities.HighSpeedOption selectedHighSpeedOption;
    private LensStateSnapshot highSpeedRestoreState;
    private Size selectedPreviewSize;
    private Size actualPreviewStreamSize;
    private int actualPreviewSensorOrientation;
    private boolean actualPreviewFrontFacing;
    private boolean started;
    private boolean recording;
    private boolean recordingStarting;
    private long recordingStartGeneration;
    private boolean recordingPresentationActive;
    private boolean activityResumed;
    private boolean tilesReady;
    private boolean meteredManualEnabled;
    private boolean levelEnabled = true;
    private boolean stabilizerEnabled;
    private boolean gridEnabled;
    private boolean displayOverlaysVisible = true;
    private boolean windFilterEnabled;
    private int selectedAudioInputDeviceId = -1;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_LAYOUT_STABLE);

        // Sony's recovered activity and fragment layouts are the actual view tree.
        // The original proprietary Activity/state machine is replaced at its camera boundary.
        setContentView(R.layout.activity_cinema_pro_main);
        LayoutInflater inflater = LayoutInflater.from(this);
        FrameLayout previewFrame = findViewById(R.id.preview_frame);
        FrameLayout recordControlFrame = findViewById(R.id.record_control_frame);
        FrameLayout controlFrame = findViewById(R.id.control_frame);

        View viewFinder = inflater.inflate(R.layout.fragment_view_finder, previewFrame, false);
        previewFrame.addView(viewFinder);
        controlRoot = inflater.inflate(R.layout.fragment_control, controlFrame, false);
        controlFrame.addView(controlRoot);
        View recordControl = inflater.inflate(R.layout.fragment_record_control,
                recordControlFrame, false);
        recordControlFrame.addView(recordControl);

        surfaceContainer = viewFinder.findViewById(R.id.surface_container);
        preview = new TextureView(this);
        preview.setId(R.id.camera_preview_stream);
        surfaceContainer.addView(preview, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT,
                Gravity.CENTER));

        touchFocusView = viewFinder.findViewById(R.id.touch_auto_focus_view);
        if (touchFocusView != null) {
            touchFocusView.setCallback(rect -> {
                if (previewController == null) return;
                if (rect == null) {
                    previewController.clearFocus();
                } else {
                    int displayRotationDegrees = PreviewFraming.surfaceRotationToDegrees(
                            getWindowManager().getDefaultDisplay().getRotation());
                    int relativeRotationDegrees = PreviewFraming.relativeRotationDegrees(
                            actualPreviewSensorOrientation, displayRotationDegrees,
                            actualPreviewFrontFacing);
                    previewController.focusAt(rect.exactCenterX(), rect.exactCenterY(),
                            touchFocusView.getWidth(), touchFocusView.getHeight(),
                            relativeRotationDegrees);
                }
            });
        }
        viewFinderOverlay = viewFinder.findViewById(R.id.view_finder_overlay);
        meteredManualView = viewFinder.findViewById(R.id.metered_manual_view);
        if (meteredManualView != null) {
            meteredManualView.setMax(100);
            meteredManualView.setProgress(50);
            meteredManualView.setEnabled(false);
            meteredManualView.setVisibility(View.GONE);
        }
        finderOverlayViews = new ViewFinderOverlayViews(
                viewFinder.findViewById(R.id.frame_line_view),
                viewFinder.findViewById(R.id.grid_line_view),
                viewFinder.findViewById(R.id.histogram_view),
                viewFinder.findViewById(R.id.zoom_slider_view));
        surfaceContainer.addOnLayoutChangeListener((v, left, top, right, bottom,
                                                    oldLeft, oldTop, oldRight, oldBottom) ->
                updatePreviewViewport());
        surfaceContainer.post(this::updatePreviewViewport);
        if (finderOverlayViews.histogram instanceof HistogramView) {
            ((HistogramView) finderOverlayViews.histogram).setPreviewSource(preview);
        }
        View displayButton = controlRoot.findViewById(R.id.disp);
        if (displayButton != null) {
            displayButton.setOnClickListener(v -> toggleDisplayOverlays());
        }

        selectedFrameGuideIndex = getSharedPreferences(PREFS, MODE_PRIVATE)
                .getInt("frame_guide_index", SonyGlobalMenuDialog.GUIDE_16_9);
        meteredManualEnabled = getSharedPreferences(PREFS, MODE_PRIVATE)
                .getBoolean("metered_manual", false);
        levelEnabled = getSharedPreferences(PREFS, MODE_PRIVATE)
                .getBoolean("level_enabled", true);
        stabilizerEnabled = getSharedPreferences(PREFS, MODE_PRIVATE)
                .getBoolean("stabilizer_enabled", false);
        applyFrameGuideSelection(selectedFrameGuideIndex);
        gridEnabled = getSharedPreferences(PREFS, MODE_PRIVATE)
                .getBoolean("grid_enabled", false);
        windFilterEnabled = getSharedPreferences(PREFS, MODE_PRIVATE)
                .getBoolean("wind_filter_enabled", false);
        selectedAudioInputDeviceId = getSharedPreferences(PREFS, MODE_PRIVATE)
                .getInt("audio_input_device_id", -1);
        if (finderOverlayViews != null && finderOverlayViews.grid != null) {
            finderOverlayViews.grid.setVisibility(gridEnabled ? View.VISIBLE : View.INVISIBLE);
        }
        spiritLevelView = controlRoot.findViewById(R.id.spirit_level);
        if (spiritLevelView != null) spiritLevelView.setVisibility(levelEnabled ? View.VISIBLE : View.GONE);
        if (meteredManualView != null) {
            meteredManualView.setVisibility(meteredManualEnabled && displayOverlaysVisible
                    ? View.VISIBLE : View.GONE);
        }
        projectNameView = controlRoot.findViewById(R.id.project_name);
        clipValueView = controlRoot.findViewById(R.id.clip_value);
        audioLevelWidget = controlRoot.findViewById(R.id.audio_level_widget);
        if (audioLevelWidget != null) audioLevelWidget.setOnClickListener(v -> showAudioSettings());
        batteryTextView = controlRoot.findViewById(R.id.batt_value);
        memoryView = controlRoot.findViewById(R.id.memory_value);
        clipBillboardView = controlRoot.findViewById(R.id.view_clip_billboard);
        recordTimeText = controlRoot.findViewById(R.id.state_record_time);
        hdrValueText = controlRoot.findViewById(R.id.hdr_value);
        formatValueText = controlRoot.findViewById(R.id.format_value);
        if (batteryTextView != null) {
            batteryTextView.updateFromStickyIntent(registerReceiver(null,
                    new IntentFilter(Intent.ACTION_BATTERY_CHANGED)));
        }
        if (memoryView != null) memoryView.updateAvailableSpace();
        if (clipBillboardView != null) {
            clipBillboardView.setProjectName(getProjectName());
            clipBillboardView.refreshClips();
        }
        if (hdrValueText != null) hdrValueText.setText("SDR");
        if (formatValueText != null) formatValueText.setText(VIDEO_CODEC_LABEL);
        if (projectNameView != null) {
            projectNameView.setText(getProjectName());
            projectNameView.setOnClickListener(v -> editProjectName());
        }
        updateClipCounter();

        bindProjectTiles();
        recordButton = recordControl.findViewById(R.id.button_video_rec);
        recordButton.setOnClickListener(v -> onRecordButtonPressed());
        View menu = controlRoot.findViewById(R.id.global_menu);
        if (menu != null) menu.setOnClickListener(v -> showProjectMenu());
        View grab = controlRoot.findViewById(R.id.grab);
        if (grab != null) grab.setOnClickListener(v -> captureViewfinderStill());

        previewController = new Camera2PreviewController(this);
        previewController.setExposureListener(this::updateMeteredManualMeter);
        configurePinchZoomInput();
        videoRecorder = new Camera2VideoRecorder(this);
        preview.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() {
            @Override public void onSurfaceTextureAvailable(SurfaceTexture texture, int w, int h) {
                updatePreviewViewport();
                startSelectedPreview();
            }
            @Override public void onSurfaceTextureSizeChanged(SurfaceTexture texture, int w, int h) {
                updatePreviewViewport();
            }
            @Override public boolean onSurfaceTextureDestroyed(SurfaceTexture texture) {
                if (videoRecorder != null && videoRecorder.isBusy()) videoRecorder.stop();
                if (previewController != null) previewController.stopPreview();
                return true;
            }
            @Override public void onSurfaceTextureUpdated(SurfaceTexture texture) {
                previewFrameReceived = true;
            }
        });

        if (checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) {
            startDiscovery();
        } else {
            requestPermissions(new String[]{Manifest.permission.CAMERA}, CAMERA_PERMISSION);
        }
    }

    private void startDiscovery() {
        if (started) return;
        started = true;
        cameraController = new CameraController(this);
        discovered.clear();

        for (String id : cameraController.getAvailableLensIds()) {
            try {
                discovered.add(cameraController.describeLens(id));
            } catch (Exception e) {
                Log.w(TAG, "Camera ID " + id + " exposed no usable video metadata", e);
            }
        }

        if (discovered.isEmpty()) {
            selected = null;
            capabilities = null;
            populateSettingTiles(null);
            return;
        }
        selectLens(discovered.get(0));
    }

    private void showLensPicker() {
        if (discovered.isEmpty()) return;
        List<String> labels = new ArrayList<>();
        int current = 0;
        for (int i = 0; i < discovered.size(); i++) {
            CameraController.LensCandidate candidate = discovered.get(i);
            String label = candidate.displayLabel();
            int duplicates = 0;
            for (CameraController.LensCandidate other : discovered) {
                if (label.equals(other.displayLabel())) duplicates++;
            }
            labels.add(duplicates > 1 ? label + " (ID " + candidate.id + ")" : label);
            if (selected != null && selected.id.equals(candidate.id)) current = i;
        }
        SonySettingDialog.show(this, "LENS", labels, current,
                index -> selectLens(discovered.get(index)));
    }

    private void showLensDetails() {
        if (selected == null) return;
        CameraController.LensCandidate lens = selected;
        String focal = lens.focalLengthMm > 0f
                ? String.format(Locale.US, "%.2f mm", lens.focalLengthMm) : "Not reported";
        String equivalent = lens.equivalentFocalLengthMm > 0
                ? lens.equivalentFocalLengthMm + " mm equivalent" : "Not available";
        String sensor = lens.sensorWidthMm > 0f && lens.sensorHeightMm > 0f
                ? String.format(Locale.US, "%.2f × %.2f mm",
                        lens.sensorWidthMm, lens.sensorHeightMm) : "Not reported";
        String focus = lens.minimumFocusDistance > 0f
                ? String.format(Locale.US, "%.2f diopters", lens.minimumFocusDistance)
                : "Fixed / not reported";
        StringBuilder details = new StringBuilder()
                .append("Camera ID: ").append(lens.id)
                .append("\nFacing: ").append(lens.facingLabel())
                .append("\nLens: ").append(focal)
                .append("\n35 mm equivalent: ").append(equivalent)
                .append("\nSensor: ").append(sensor)
                .append("\nHardware level: ").append(lens.hardwareLevelLabel())
                .append("\nMinimum focus distance: ").append(focus)
                .append(String.format(Locale.US, "\nMaximum digital zoom: %.2f×",
                        lens.maxDigitalZoom))
                .append("\nRepresentative video stream: ")
                .append(lens.width).append(" × ").append(lens.height);
        if (capabilities != null) {
            if (capabilities.sensitivityRange != null) {
                details.append("\nISO range: ").append(capabilities.sensitivityRange);
            }
            if (capabilities.exposureTimeRange != null) {
                details.append("\nExposure range: ")
                        .append(capabilities.exposureTimeRange.getLower() / 1_000_000L)
                        .append("–")
                        .append(capabilities.exposureTimeRange.getUpper() / 1_000_000L)
                        .append(" ms");
            }
            details.append("\nManual sensor: ")
                    .append(capabilities.manualSensor ? "Yes" : "No")
                    .append("\nVideo stabilization: ")
                    .append(capabilities.videoStabilization ? "Yes" : "No");
        }
        new AlertDialog.Builder(this)
                .setTitle(lens.displayLabel() + " · Camera2")
                .setMessage(details.toString())
                .setPositiveButton("OK", null)
                .show();
    }

    boolean hasReceivedPreviewFrame() {
        return previewFrameReceived;
    }

    boolean areDisplayOverlaysVisible() {
        return displayOverlaysVisible;
    }

    boolean isRecordingForTest() {
        return recording;
    }

    boolean isRecordingStartingForTest() {
        return recordingStarting;
    }

    private void selectLens(CameraController.LensCandidate lens) {
        if (recording || recordingStarting
                || (videoRecorder != null && videoRecorder.isBusy())) {
            toast("Stop recording before switching cameras");
            return;
        }
        if (selectedHighSpeedOption != null) {
            toast("Switch back to Project FPS before changing lenses");
            return;
        }
        if (lensSelectionPending) {
            toast("Camera selection is still in progress");
            return;
        }
        LensStateSnapshot previous = selected == null ? null : snapshotLensState();
        pendingLensRollback = previous;
        lensSelectionPending = true;
        long request = ++lensSelectionGeneration;
        selected = lens;

        try {
            capabilities = Camera2Capabilities.inspect(this, lens);
            resetPerLensSettings();
            configureZoomControl();
            populateSettingTiles(capabilities);
            updateProjectTileValues();
            if (formatValueText != null) formatValueText.setText(VIDEO_CODEC_LABEL);
            startSelectedPreview();
        } catch (Exception e) {
            Log.e(TAG, "Could not inspect selected camera " + lens.id, e);
            rollbackLensSelection(request, "Could not inspect selected camera: " + e.getMessage());
        }
    }

    private LensStateSnapshot snapshotLensState() {
        return new LensStateSnapshot(selected, capabilities,
                previewController == null ? null : previewController.snapshotParameters(),
                manualIso, manualExposureNs, manualExposureActive, autoExposureProduct,
                customWhiteBalance, whiteBalanceLocked, whiteBalanceKelvin, whiteBalanceTint,
                selectedAwbMode, selectedTonemapMode, selectedAfMode,
                selectedExposureCompensation, selectedAperture, selectedManualFocus,
                selectedFpsRange, selectedHighSpeedOption, selectedPreviewSize,
                stabilizerEnabled, pinchZoomRatio);
    }

    private void rollbackLensSelection(long request, String reason) {
        if (request != lensSelectionGeneration) return;
        LensStateSnapshot previous = pendingLensRollback;
        pendingLensRollback = null;
        lensSelectionPending = false;
        lensSelectionGeneration++;
        if (previous == null) {
            toast(reason);
            return;
        }
        restoreLensState(previous);
        toast(reason + "; restored " + previous.lens.displayLabel());
        startSelectedPreview();
    }

    private void restoreLensState(LensStateSnapshot state) {
        restoreLensState(state, state.previewSize, state.fpsRange, false);
    }

    private void restoreLensState(LensStateSnapshot state, Size previewSizeOverride,
                                  Range<Integer> fpsRangeOverride, boolean restartPreview) {
        selected = state.lens;
        capabilities = state.capabilities;
        manualIso = state.manualIso;
        manualExposureNs = state.manualExposureNs;
        manualExposureActive = state.manualExposureActive;
        autoExposureProduct = state.autoExposureProduct;
        customWhiteBalance = state.customWhiteBalance;
        whiteBalanceLocked = state.whiteBalanceLocked;
        whiteBalanceKelvin = state.whiteBalanceKelvin;
        whiteBalanceTint = state.whiteBalanceTint;
        selectedAwbMode = state.awbMode;
        selectedTonemapMode = state.tonemapMode;
        selectedAfMode = state.afMode;
        selectedExposureCompensation = state.exposureCompensation;
        selectedAperture = state.aperture;
        selectedManualFocus = state.manualFocus;
        selectedFpsRange = fpsRangeOverride == null ? state.fpsRange : fpsRangeOverride;
        selectedHighSpeedOption = state.highSpeedOption;
        selectedPreviewSize = previewSizeOverride == null ? state.previewSize : previewSizeOverride;
        stabilizerEnabled = state.stabilizerEnabled;
        pinchZoomRatio = state.zoomRatio;

        if (previewController != null && state.cameraParameters != null) {
            previewController.restoreParameters(state.cameraParameters, selectedPreviewSize,
                    selectedHighSpeedOption == null ? null : selectedHighSpeedOption.size,
                    selectedFpsRange, restartPreview);
        }
        adaptActiveManualExposureForFrameRate(selectedFpsRange);
        configureZoomControl();
        pinchZoomRatio = state.zoomRatio;
        if (finderOverlayViews != null && finderOverlayViews.zoom instanceof ZoomView) {
            ((ZoomView) finderOverlayViews.zoom).setZoomRatio(pinchZoomRatio);
        }
        populateSettingTiles(capabilities);
        updateProjectTileValues();
        if (lookTile != null) lookTile.setValue(tonemapLabel(selectedTonemapMode));
        if (wbTile != null) wbTile.setValue(whiteBalanceTileValue());
        if (isoTile != null) isoTile.setValue(manualExposureActive
                ? "ISO " + manualIso : "AUTO");
        if (shutterTile != null) shutterTile.setValue(manualExposureActive
                ? formatExposure(manualExposureNs) : "AUTO");
        if (irisTile != null) irisTile.setValue(selectedAperture == null ? "AUTO"
                : String.format(Locale.US, "F/%.1f", selectedAperture));
        if (focusTile != null) focusTile.setValue(selectedManualFocus == null ? "AUTO"
                : selectedManualFocus <= 0.01f ? "∞"
                : String.format(Locale.US, "%.1f m", 1f / selectedManualFocus));
        if (formatValueText != null) formatValueText.setText(VIDEO_CODEC_LABEL);
    }

    private String whiteBalanceTileValue() {
        if (customWhiteBalance) return String.format(Locale.US, "%dK", whiteBalanceKelvin);
        if (selectedAwbMode == CaptureRequest.CONTROL_AWB_MODE_INCANDESCENT) return "TUNGSTEN";
        if (selectedAwbMode == CaptureRequest.CONTROL_AWB_MODE_FLUORESCENT) return "FLUORESCENT";
        return "AUTO";
    }

    private static String tonemapLabel(int mode) {
        if (mode == CaptureRequest.TONEMAP_MODE_PRESET_CURVE) return "STANDARD";
        if (mode == CaptureRequest.TONEMAP_MODE_HIGH_QUALITY) return "HIGH QUALITY";
        if (mode == CaptureRequest.TONEMAP_MODE_CONTRAST_CURVE) return "CONTRAST";
        return "FAST";
    }

    private final class LensStateSnapshot {
        final CameraController.LensCandidate lens;
        final Camera2Capabilities capabilities;
        final CameraParameters cameraParameters;
        final int manualIso;
        final long manualExposureNs;
        final boolean manualExposureActive;
        final double autoExposureProduct;
        final boolean customWhiteBalance;
        final boolean whiteBalanceLocked;
        final int whiteBalanceKelvin;
        final int whiteBalanceTint;
        final int awbMode;
        final int tonemapMode;
        final int afMode;
        final Integer exposureCompensation;
        final Float aperture;
        final Float manualFocus;
        final Range<Integer> fpsRange;
        final Camera2Capabilities.HighSpeedOption highSpeedOption;
        final Size previewSize;
        final boolean stabilizerEnabled;
        final float zoomRatio;

        LensStateSnapshot(CameraController.LensCandidate lens,
                Camera2Capabilities capabilities, CameraParameters cameraParameters,
                int manualIso, long manualExposureNs, boolean manualExposureActive,
                double autoExposureProduct, boolean customWhiteBalance, boolean whiteBalanceLocked,
                int whiteBalanceKelvin, int whiteBalanceTint, int awbMode, int tonemapMode,
                int afMode, Integer exposureCompensation, Float aperture, Float manualFocus,
                Range<Integer> fpsRange, Camera2Capabilities.HighSpeedOption highSpeedOption,
                Size previewSize, boolean stabilizerEnabled, float zoomRatio) {
            this.lens = lens;
            this.capabilities = capabilities;
            this.cameraParameters = cameraParameters;
            this.manualIso = manualIso;
            this.manualExposureNs = manualExposureNs;
            this.manualExposureActive = manualExposureActive;
            this.autoExposureProduct = autoExposureProduct;
            this.customWhiteBalance = customWhiteBalance;
            this.whiteBalanceLocked = whiteBalanceLocked;
            this.whiteBalanceKelvin = whiteBalanceKelvin;
            this.whiteBalanceTint = whiteBalanceTint;
            this.awbMode = awbMode;
            this.tonemapMode = tonemapMode;
            this.afMode = afMode;
            this.exposureCompensation = exposureCompensation;
            this.aperture = aperture;
            this.manualFocus = manualFocus;
            this.fpsRange = fpsRange;
            this.highSpeedOption = highSpeedOption;
            this.previewSize = previewSize;
            this.stabilizerEnabled = stabilizerEnabled;
            this.zoomRatio = zoomRatio;
        }
    }

    private void configureZoomControl() {
        if (finderOverlayViews == null || !(finderOverlayViews.zoom instanceof ZoomView)
                || capabilities == null) return;
        ZoomView zoom = (ZoomView) finderOverlayViews.zoom;
        float min = Build.VERSION.SDK_INT >= Build.VERSION_CODES.R
                ? Math.max(0.1f, capabilities.minZoomRatio)
                : Math.max(1f, capabilities.minZoomRatio);
        float max = Math.max(min, capabilities.maxZoomRatio);
        zoom.setRange(min, max);
        zoom.setZoomRatio(1f);
        pinchZoomRatio = 1f;
        // Sony's default viewfinder is clean. Zoom remains available through
        // a two-finger pinch instead of permanently covering the live image.
        zoom.setVisibility(View.GONE);
        zoom.setOnZoomChangedListener(ratio -> previewController.setZoomRatio(ratio));
    }

    private void configurePinchZoomInput() {
        if (touchFocusView == null) return;
        ScaleGestureDetector detector = new ScaleGestureDetector(this,
                new ScaleGestureDetector.SimpleOnScaleGestureListener() {
                    @Override public boolean onScaleBegin(ScaleGestureDetector gesture) {
                        return capabilities != null && (capabilities.maxZoomRatio > 1.01f
                                || (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R
                                && capabilities.minZoomRatio < 0.99f));
                    }

                    @Override public boolean onScale(ScaleGestureDetector gesture) {
                        if (capabilities == null || previewController == null) return false;
                        float minimum = Build.VERSION.SDK_INT >= Build.VERSION_CODES.R
                                ? Math.max(0.1f, capabilities.minZoomRatio)
                                : Math.max(1f, capabilities.minZoomRatio);
                        float maximum = Math.max(minimum, capabilities.maxZoomRatio);
                        pinchZoomRatio = Math.max(minimum, Math.min(maximum,
                                pinchZoomRatio * gesture.getScaleFactor()));
                        if (finderOverlayViews != null
                                && finderOverlayViews.zoom instanceof ZoomView) {
                            ((ZoomView) finderOverlayViews.zoom).setZoomRatio(pinchZoomRatio);
                        }
                        previewController.setZoomRatio(pinchZoomRatio);
                        return true;
                    }
                });
        touchFocusView.setOnTouchListener((view, event) -> {
            int action = event.getActionMasked();
            if (event.getPointerCount() > 1) pinchGestureActive = true;
            if (pinchGestureActive) {
                detector.onTouchEvent(event);
                if (action == android.view.MotionEvent.ACTION_UP
                        || action == android.view.MotionEvent.ACTION_CANCEL) {
                    pinchGestureActive = false;
                }
                return true;
            }
            return false;
        });
    }

    private void resetPerLensSettings() {
        manualIso = capabilities != null && capabilities.sensitivityRange != null
                ? clamp(400, capabilities.sensitivityRange.getLower(),
                        capabilities.sensitivityRange.getUpper()) : 400;
        manualExposureNs = capabilities != null && capabilities.exposureTimeRange != null
                ? clampLong(16_666_667L, capabilities.exposureTimeRange.getLower(),
                        capabilities.exposureTimeRange.getUpper()) : 16_666_667L;
        selectedAwbMode = CaptureRequest.CONTROL_AWB_MODE_AUTO;
        customWhiteBalance = false;
        whiteBalanceLocked = false;
        whiteBalanceKelvin = 5600;
        whiteBalanceTint = 0;
        manualExposureActive = false;
        autoExposureProduct = 0d;
        selectedAfMode = capabilities != null
                && capabilities.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO)
                ? CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO
                : CaptureRequest.CONTROL_AF_MODE_AUTO;
        selectedExposureCompensation = 0;
        selectedTonemapMode = capabilities != null
                && capabilities.supportsTonemapMode(CaptureRequest.TONEMAP_MODE_PRESET_CURVE)
                ? CaptureRequest.TONEMAP_MODE_PRESET_CURVE
                : capabilities != null
                        && capabilities.supportsTonemapMode(CaptureRequest.TONEMAP_MODE_FAST)
                        ? CaptureRequest.TONEMAP_MODE_FAST
                        : capabilities != null && capabilities.tonemapModes.length > 0
                                ? capabilities.tonemapModes[0] : CaptureRequest.TONEMAP_MODE_FAST;
        selectedAperture = null;
        selectedManualFocus = null;
        selectedHighSpeedOption = null;
        highSpeedRestoreState = null;
        selectedPreviewSize = chooseDefaultPreviewSize(capabilities);
        selectedFpsRange = chooseDefaultFpsRange(capabilities, selectedPreviewSize);
        if (previewController != null) {
            previewController.resetForLens(selectedAwbMode, selectedAfMode,
                    selectedFpsRange, selectedPreviewSize);
            previewController.setTonemapMode(selectedTonemapMode);
            if (stabilizerEnabled && capabilities != null && capabilities.videoStabilization) {
                previewController.setVideoStabilization(true);
            } else if (stabilizerEnabled) {
                stabilizerEnabled = false;
                getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                        .putBoolean("stabilizer_enabled", false).apply();
            }
        }
    }

    private void populateSettingTiles(Camera2Capabilities caps) {
        TableLayout table = controlRoot.findViewById(R.id.clip_setting);
        if (table == null) return;
        // Look and Capture FPS occupy the paired Sony row above this table.
        // This table contains the lens and remaining paired clip controls.
        table.removeAllViews();

        selectedSettingLayoutIds.clear();
        selectedSettingLayoutIds.add(R.layout.view_settings_lens);
        if (caps != null && caps.supportsAperture()) {
            selectedSettingLayoutIds.add(R.layout.view_settings_iris);
            selectedSettingLayoutIds.add(R.layout.view_settings_wb);
            selectedSettingLayoutIds.add(R.layout.view_settings_iso);
            selectedSettingLayoutIds.add(R.layout.view_settings_focus);
            selectedSettingLayoutIds.add(R.layout.view_settings_shutter);
        } else {
            selectedSettingLayoutIds.add(R.layout.view_settings_iso);
            selectedSettingLayoutIds.add(R.layout.view_settings_wb);
            selectedSettingLayoutIds.add(R.layout.view_settings_shutter);
            selectedSettingLayoutIds.add(R.layout.view_settings_focus);
            selectedSettingLayoutIds.add(R.layout.view_settings_space);
        }

        int tileHeightRes = getResources().getDisplayMetrics().densityDpi > 420
                ? R.dimen.cinema_pro_setting_frame_clip_setting_height_density_larger_than_420
                : R.dimen.cinema_pro_setting_frame_clip_setting_height_density_no_larger_than_420;
        int tileHeight = getResources().getDimensionPixelSize(tileHeightRes);
        int divider = getResources().getDimensionPixelSize(
                R.dimen.cinema_pro_setting_frame_divider_width);
        TableRow row = null;
        for (int i = 0; i < selectedSettingLayoutIds.size(); i++) {
            if (i % 2 == 0) row = new TableRow(this);
            View tile = LayoutInflater.from(this).inflate(
                    selectedSettingLayoutIds.get(i), table, false);
            TableRow.LayoutParams params = new TableRow.LayoutParams(0, tileHeight);
            params.weight = 1f;
            params.topMargin = divider;
            if (i % 2 != 0) params.setMarginStart(divider);
            tile.setLayoutParams(params);
            row.addView(tile);
            if (i % 2 == 1 || i == selectedSettingLayoutIds.size() - 1) {
                table.addView(row, new TableLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
        }

        lookTile = controlRoot.findViewById(R.id.look_view);
        captureFpsTile = controlRoot.findViewById(R.id.capture_fps_view);
        ViewGroup.LayoutParams lookParams = lookTile.getLayoutParams();
        if (lookParams != null) {
            lookParams.height = tileHeight;
            lookTile.setLayoutParams(lookParams);
        }
        if (captureFpsTile != null) {
            ViewGroup.LayoutParams captureParams = captureFpsTile.getLayoutParams();
            if (captureParams != null) {
                captureParams.height = tileHeight;
                captureFpsTile.setLayoutParams(captureParams);
            }
            captureFpsTile.setVisibility(View.VISIBLE);
            captureFpsTile.setOnClickListener(v -> showFpsPicker(true));
        }
        lensTile = controlRoot.findViewById(R.id.lens_view);
        irisTile = controlRoot.findViewById(R.id.iris_view);
        wbTile = controlRoot.findViewById(R.id.wb_view);
        isoTile = controlRoot.findViewById(R.id.iso_view);
        focusTile = controlRoot.findViewById(R.id.focus_view);
        shutterTile = controlRoot.findViewById(R.id.shutter_view);
        resolutionTile = controlRoot.findViewById(R.id.resolution_view);
        fpsTile = controlRoot.findViewById(R.id.fps_view);

        lensTile.setValue(selected == null ? "—" : selected.displayLabel());
        lensTile.setOnClickListener(v -> showLensPicker());
        lensTile.setOnLongClickListener(v -> {
            showLensDetails();
            return true;
        });

        boolean hasLookModes = caps != null && caps.tonemapModes.length > 0;
        lookTile.setValue(hasLookModes ? tonemapLabel(selectedTonemapMode) : "N/A");
        lookTile.setEnabled(caps != null);
        lookTile.setOnClickListener(v -> showLookPicker());

        if (captureFpsTile != null) {
            captureFpsTile.setVisibility(View.VISIBLE);
            captureFpsTile.setEnabled(caps != null);
            captureFpsTile.setValue(selectedHighSpeedOption != null
                    ? selectedHighSpeedOption.fpsRange.getUpper() + " FPS"
                    : selectedFpsRange == null ? "N/A"
                    : selectedFpsRange.getUpper() + " FPS");
        }

        if (irisTile != null) {
            irisTile.setValue(caps != null && caps.supportsAperture() ? "AUTO" : "—");
            irisTile.setEnabled(caps != null && caps.supportsAperture());
            irisTile.setOnClickListener(v -> showIrisPicker());
        }

        wbTile.setValue("AUTO");
        wbTile.setEnabled(caps != null);
        wbTile.setOnClickListener(v -> showWhiteBalancePicker());

        boolean manualExposure = caps != null && caps.supportsManualExposure();
        isoTile.setValue(manualExposure ? "AUTO" : "—");
        isoTile.setEnabled(manualExposure);
        isoTile.setOnClickListener(v -> showIsoPicker());

        boolean focusUsable = caps != null && (caps.supportsManualFocus()
                || caps.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_AUTO)
                || caps.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO));
        focusTile.setValue(focusUsable ? "AUTO" : "—");
        focusTile.setEnabled(focusUsable);
        focusTile.setOnClickListener(v -> showFocusPicker());

        shutterTile.setValue(manualExposure ? "AUTO" : "—");
        shutterTile.setEnabled(manualExposure);
        shutterTile.setOnClickListener(v -> showShutterPicker());

        resolutionTile.setOnClickListener(v -> showResolutionPicker());
        fpsTile.setOnClickListener(v -> showFpsPicker(false));
        fpsTile.setOnLongClickListener(v -> {
            if (capabilities == null || capabilities.highSpeedOptions.isEmpty()) return false;
            showFpsPicker(true);
            return true;
        });
        updateCaptureControlAvailability();
        tilesReady = true;
        scrollSettingsPanelToTop();
    }

    private void updateCaptureControlAvailability() {
        boolean highSpeed = selectedHighSpeedOption != null;
        boolean canLook = capabilities != null && capabilities.tonemapModes.length > 0;
        boolean canExposure = capabilities != null && capabilities.supportsManualExposure();
        boolean canFocus = capabilities != null && (capabilities.supportsManualFocus()
                || capabilities.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_AUTO)
                || capabilities.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO));
        if (lookTile != null) lookTile.setEnabled(canLook && !highSpeed);
        if (wbTile != null) wbTile.setEnabled(capabilities != null && !highSpeed);
        if (isoTile != null) isoTile.setEnabled(canExposure && !highSpeed);
        if (shutterTile != null) shutterTile.setEnabled(canExposure && !highSpeed);
        if (focusTile != null) focusTile.setEnabled(canFocus && !highSpeed);
        if (irisTile != null) irisTile.setEnabled(capabilities != null
                && capabilities.supportsAperture() && !highSpeed);
    }

    private boolean rejectManualControlDuringHighSpeed() {
        if (selectedHighSpeedOption == null) return false;
        toast("High-speed capture uses automatic exposure, focus, white balance and look controls");
        return true;
    }

    private void prepareHighSpeedControls() {
        manualExposureActive = false;
        selectedExposureCompensation = 0;
        customWhiteBalance = false;
        whiteBalanceLocked = false;
        selectedAwbMode = CaptureRequest.CONTROL_AWB_MODE_AUTO;
        selectedAfMode = capabilities != null
                && capabilities.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO)
                ? CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO
                : CaptureRequest.CONTROL_AF_MODE_AUTO;
        selectedManualFocus = null;
        selectedAperture = null;
        selectedTonemapMode = capabilities != null
                && capabilities.supportsTonemapMode(CaptureRequest.TONEMAP_MODE_FAST)
                ? CaptureRequest.TONEMAP_MODE_FAST
                : capabilities != null && capabilities.tonemapModes.length > 0
                        ? capabilities.tonemapModes[0] : CaptureRequest.TONEMAP_MODE_FAST;
        if (previewController != null) {
            previewController.setAutoExposure();
            previewController.setAwbLock(false);
            previewController.setWhiteBalanceMode(selectedAwbMode);
            previewController.setAutoFocusMode(selectedAfMode);
            previewController.clearAperture();
            previewController.setTonemapMode(selectedTonemapMode);
        }
        if (isoTile != null) isoTile.setValue("AUTO");
        if (shutterTile != null) shutterTile.setValue("AUTO");
        if (wbTile != null) wbTile.setValue("AUTO");
        if (focusTile != null) focusTile.setValue("AUTO");
        if (irisTile != null) irisTile.setValue(
                capabilities != null && capabilities.supportsAperture() ? "AUTO" : "—");
        if (lookTile != null) lookTile.setValue(tonemapLabel(selectedTonemapMode));
    }

    private void restoreAfterHighSpeedFailure(String message) {
        LensStateSnapshot previous = highSpeedRestoreState;
        highSpeedRestoreState = null;
        if (previous == null) {
            toast(message);
            return;
        }
        restoreLensState(previous);
        updateCaptureControlAvailability();
        toast("High-speed mode unavailable; previous camera settings restored");
        startSelectedPreview();
    }

    private void scrollSettingsPanelToTop() {
        if (controlRoot == null) return;
        ScrollView settingsPanel = controlRoot.findViewById(R.id.right);
        if (settingsPanel == null) return;
        settingsPanel.post(() -> settingsPanel.scrollTo(0, 0));
    }

    private void bindProjectTiles() {
        SettingsButton resolution = controlRoot == null ? null
                : controlRoot.findViewById(R.id.resolution_view);
        SettingsButton fps = controlRoot == null ? null
                : controlRoot.findViewById(R.id.fps_view);
        if (resolution != null) resolution.setOnClickListener(v -> showResolutionPicker());
        if (fps != null) fps.setOnClickListener(v -> showFpsPicker(false));
    }

    private void updateProjectTileValues() {
        if (resolutionTile != null && selectedPreviewSize != null) {
            resolutionTile.setValue(formatResolution(selectedPreviewSize));
        }
        if (fpsTile != null && selectedFpsRange != null) {
            // The Cinema Pro Project FPS tile reports the selected target rate,
            // not the camera HAL's wider auto-exposure support range.
            fpsTile.setValue(selectedFpsRange.getUpper() + " FPS");
        }
        if (captureFpsTile != null) {
            captureFpsTile.setVisibility(View.VISIBLE);
            captureFpsTile.setValue(selectedHighSpeedOption != null
                    ? selectedHighSpeedOption.fpsRange.getUpper() + " FPS"
                    : selectedFpsRange == null ? "N/A"
                    : selectedFpsRange.getUpper() + " FPS");
        }
        if (lensTile != null && selected != null) {
            lensTile.setValue(selected.displayLabel());
        }
        updatePreviewViewport();
    }

    private void showResolutionPicker() {
        if (capabilities == null) return;
        List<Size> sizes = capabilities.usefulVideoSizes();
        if (sizes.isEmpty()) return;
        List<String> labels = new ArrayList<>();
        int current = 0;
        for (int i = 0; i < sizes.size(); i++) {
            Size size = sizes.get(i);
            labels.add(formatResolution(size));
            if (selectedPreviewSize != null && size.equals(selectedPreviewSize)) current = i;
        }
        SonySettingDialog.show(this, "RESOLUTION", labels, current, index -> {
            Size requested = sizes.get(index);
            if (highSpeedRestoreState != null) {
                LensStateSnapshot saved = highSpeedRestoreState;
                highSpeedRestoreState = null;
                restoreLensState(saved, requested, saved.fpsRange, true);
            } else {
                List<Range<Integer>> supportedRanges =
                        capabilities.supportedFpsRangesFor(requested);
                if (supportedRanges.isEmpty()) {
                    toast("No recorder-supported project FPS range for this resolution");
                    return;
                }
                selectedHighSpeedOption = null;
                selectedPreviewSize = requested;
                if (!supportedRanges.contains(selectedFpsRange)) {
                    selectedFpsRange = chooseDefaultFpsRange(capabilities, selectedPreviewSize);
                    previewController.setTargetFpsRange(selectedFpsRange);
                    adaptActiveManualExposureForFrameRate(selectedFpsRange);
                }
                previewController.setPreviewSize(selectedPreviewSize);
            }
            updateCaptureControlAvailability();
            updateProjectTileValues();
        });
    }

    private void showFpsPicker(boolean highSpeed) {
        if (capabilities == null) return;
        if (highSpeed) {
            List<Camera2Capabilities.HighSpeedOption> options = capabilities.highSpeedOptions;
            if (options.isEmpty()) {
                toast("No constrained high-speed stream is advertised by this camera");
                return;
            }
            List<String> labels = new ArrayList<>();
            int current = Math.max(0, options.indexOf(selectedHighSpeedOption));
            for (Camera2Capabilities.HighSpeedOption option : options) {
                labels.add(formatResolution(option.size) + " · " + formatFpsRange(option.fpsRange));
            }
            SonySettingDialog.show(this, "CAPTURE FPS", labels, current, index -> {
                if (highSpeedRestoreState == null) {
                    highSpeedRestoreState = snapshotLensState();
                    prepareHighSpeedControls();
                }
                selectedHighSpeedOption = options.get(index);
                selectedPreviewSize = selectedHighSpeedOption.size;
                selectedFpsRange = selectedHighSpeedOption.fpsRange;
                previewController.setHighSpeedMode(selectedPreviewSize, selectedFpsRange);
                updateCaptureControlAvailability();
                updateProjectTileValues();
            });
            return;
        }

        List<Range<Integer>> ranges =
                capabilities.supportedFpsRangesFor(selectedPreviewSize);
        if (ranges.isEmpty()) {
            toast("No normal project frame-rate ranges are exposed by this camera");
            return;
        }
        List<String> labels = new ArrayList<>();
        int current = 0;
        for (int i = 0; i < ranges.size(); i++) {
            Range<Integer> range = ranges.get(i);
            labels.add(formatFpsRange(range));
            if (range.equals(selectedFpsRange)) current = i;
        }
        SonySettingDialog.show(this, "PROJECT FPS", labels, current, index -> {
            Range<Integer> selectedRange = ranges.get(index);
            if (highSpeedRestoreState != null) {
                LensStateSnapshot saved = highSpeedRestoreState;
                highSpeedRestoreState = null;
                restoreLensState(saved, saved.previewSize, selectedRange, true);
            } else {
                selectedHighSpeedOption = null;
                selectedFpsRange = selectedRange;
                previewController.setTargetFpsRange(selectedFpsRange);
                adaptActiveManualExposureForFrameRate(selectedFpsRange);
            }
            updateCaptureControlAvailability();
            updateProjectTileValues();
        });
    }

    private void showWhiteBalancePicker() {
        if (capabilities == null || rejectManualControlDuringHighSpeed()) return;
        int current;
        if (customWhiteBalance) {
            current = 0;
        } else if (selectedAwbMode == CaptureRequest.CONTROL_AWB_MODE_INCANDESCENT) {
            current = 2;
        } else if (selectedAwbMode == CaptureRequest.CONTROL_AWB_MODE_FLUORESCENT) {
            current = 3;
        } else {
            current = 1;
        }
        SonyWhiteBalanceDialog.show(this, current, whiteBalanceKelvin, whiteBalanceTint,
                capabilities.manualPostProcessing,
                contains(capabilities.awbModes, CaptureRequest.CONTROL_AWB_MODE_AUTO),
                contains(capabilities.awbModes, CaptureRequest.CONTROL_AWB_MODE_INCANDESCENT),
                contains(capabilities.awbModes, CaptureRequest.CONTROL_AWB_MODE_FLUORESCENT),
                capabilities.awbLockAvailable
                        && selectedAwbMode == CaptureRequest.CONTROL_AWB_MODE_AUTO
                        && selectedHighSpeedOption == null,
                whiteBalanceLocked, new SonyWhiteBalanceDialog.Listener() {
                    @Override public void onModeSelected(int index) {
                        customWhiteBalance = index == 0;
                        if (index == 0) {
                            if (!capabilities.manualPostProcessing) {
                                customWhiteBalance = false;
                                toast("Custom white balance requires manual post-processing support");
                                return;
                            }
                            whiteBalanceLocked = false;
                            previewController.setAwbLock(false);
                            previewController.setCustomWhiteBalance(whiteBalanceKelvin, whiteBalanceTint);
                            wbTile.setValue("CUSTOM");
                            return;
                        }
                        int mode = index == 2 ? CaptureRequest.CONTROL_AWB_MODE_INCANDESCENT
                                : index == 3 ? CaptureRequest.CONTROL_AWB_MODE_FLUORESCENT
                                : CaptureRequest.CONTROL_AWB_MODE_AUTO;
                        if (!contains(capabilities.awbModes, mode)) {
                            toast("This white-balance mode is not exposed by the selected camera");
                            return;
                        }
                        selectedAwbMode = mode;
                        if (mode != CaptureRequest.CONTROL_AWB_MODE_AUTO) {
                            whiteBalanceLocked = false;
                            previewController.setAwbLock(false);
                        }
                        previewController.setWhiteBalanceMode(mode);
                        wbTile.setValue(index == 2 ? "TUNGSTEN"
                                : index == 3 ? "FLUORESCENT" : "AUTO");
                    }

                    @Override public void onCustomAdjustment(int kelvin, int tint) {
                        if (!capabilities.manualPostProcessing) return;
                        whiteBalanceKelvin = kelvin;
                        whiteBalanceTint = tint;
                        customWhiteBalance = true;
                        whiteBalanceLocked = false;
                        previewController.setAwbLock(false);
                        selectedAwbMode = CaptureRequest.CONTROL_AWB_MODE_OFF;
                        previewController.setCustomWhiteBalance(kelvin, tint);
                        wbTile.setValue(String.format(Locale.US, "%dK", kelvin));
                    }

                    @Override public void onLockChanged(boolean locked) {
                        if (locked && (capabilities == null || !capabilities.awbLockAvailable
                                || customWhiteBalance
                                || selectedAwbMode != CaptureRequest.CONTROL_AWB_MODE_AUTO
                                || selectedHighSpeedOption != null)) {
                            whiteBalanceLocked = false;
                            previewController.setAwbLock(false);
                            toast("AWB lock is unavailable for this white-balance mode");
                            return;
                        }
                        whiteBalanceLocked = locked;
                        previewController.setAwbLock(locked);
                    }
                });
    }

    private void addAwbOption(List<Integer> modes, List<String> labels,
                              int[] supported, int mode, String label) {
        if (contains(supported, mode)) {
            modes.add(mode);
            labels.add(label);
        }
    }

    private void showIsoPicker() {
        if (capabilities == null || rejectManualControlDuringHighSpeed()
                || !capabilities.supportsManualExposure()) return;
        Range<Integer> range = capabilities.sensitivityRange;
        List<Integer> values = new ArrayList<>();
        List<String> labels = new ArrayList<>();
        values.add(-1);
        labels.add("Auto");
        int[] standards = {50, 64, 80, 100, 125, 160, 200, 250, 320, 400,
                500, 640, 800, 1000, 1250, 1600, 2000, 2500, 3200, 4000, 5000, 6400};
        for (int value : standards) {
            if (value >= range.getLower() && value <= range.getUpper()) {
                values.add(value);
                labels.add(String.valueOf(value));
            }
        }
        int current = manualIsoIndex(values);
        String currentLabel = values.get(current) == -1 ? "Auto" : String.valueOf(values.get(current));
        SonySettingDialog.show(this, "ISO", labels, current, currentLabel, index -> {
            if (values.get(index) == -1) {
                manualExposureActive = false;
                previewController.setAutoExposure();
                isoTile.setValue("AUTO");
                shutterTile.setValue("AUTO");
            } else {
                if (!constrainManualExposureToCurrentFrameRate()) {
                    toast("Manual exposure cannot fit within the selected project frame rate");
                    return;
                }
                manualIso = values.get(index);
                manualExposureActive = true;
                previewController.setManualExposure(manualIso, manualExposureNs);
                isoTile.setValue("ISO " + manualIso);
                shutterTile.setValue(formatExposure(manualExposureNs));
                updateMeteredManualProgress();
            }
        });
    }

    private void showShutterPicker() {
        if (capabilities == null || rejectManualControlDuringHighSpeed()
                || !capabilities.supportsManualExposure()) return;
        Range<Long> range = capabilities.exposureTimeRange;
        int fps = selectedFpsRange == null ? 30 : selectedFpsRange.getUpper();
        List<Long> supportedShutters = ExposureTiming.supportedShutterDurationsNs(
                range.getLower(), range.getUpper(), fps);
        if (manualExposureActive && manualExposureNs > 0L
                && manualExposureNs <= ExposureTiming.frameLimitNs(fps)
                && !supportedShutters.contains(manualExposureNs)) {
            supportedShutters.add(manualExposureNs);
            supportedShutters.sort(Long::compare);
        }
        List<Long> values = new ArrayList<>();
        List<String> labels = new ArrayList<>();
        values.add(-1L);
        labels.add("Auto");
        for (long value : supportedShutters) {
            values.add(value);
            labels.add(formatShutterAngle(value));
        }
        int current = values.indexOf(manualExposureNs);
        if (!manualExposureActive || current < 0) current = 0;
        String currentLabel = values.get(current) == -1L
                ? "Auto" : formatShutterAngle(values.get(current));
        SonySettingDialog.show(this, "Shutter", labels, current, currentLabel, index -> {
            if (values.get(index) == -1L) {
                manualExposureActive = false;
                previewController.setAutoExposure();
                shutterTile.setValue("AUTO");
                isoTile.setValue("AUTO");
            } else {
                manualExposureNs = values.get(index);
                manualExposureActive = true;
                previewController.setManualExposure(manualIso, manualExposureNs);
                shutterTile.setValue(formatExposure(manualExposureNs));
                isoTile.setValue("ISO " + manualIso);
                updateMeteredManualProgress();
            }
        });
    }

    private boolean constrainManualExposureToCurrentFrameRate() {
        if (capabilities == null || capabilities.exposureTimeRange == null) return false;
        Range<Long> range = capabilities.exposureTimeRange;
        int fps = selectedFpsRange == null ? 30 : selectedFpsRange.getUpper();
        long adjusted = ExposureTiming.adaptForFrameRate(manualExposureNs,
                range.getLower(), range.getUpper(), fps);
        if (adjusted <= 0L) return false;
        if (adjusted != manualExposureNs) {
            manualExposureNs = adjusted;
            if (shutterTile != null) shutterTile.setValue(formatExposure(manualExposureNs));
        }
        return true;
    }

    private void adaptActiveManualExposureForFrameRate(Range<Integer> fpsRange) {
        if (!manualExposureActive || capabilities == null
                || capabilities.exposureTimeRange == null || previewController == null) return;
        int fps = fpsRange == null ? 30 : fpsRange.getUpper();
        Range<Long> range = capabilities.exposureTimeRange;
        long adjusted = ExposureTiming.adaptForFrameRate(manualExposureNs,
                range.getLower(), range.getUpper(), fps);
        if (adjusted <= 0L) {
            manualExposureActive = false;
            previewController.setAutoExposure();
            if (isoTile != null) isoTile.setValue("AUTO");
            if (shutterTile != null) shutterTile.setValue("AUTO");
            toast("Manual shutter is unavailable at " + fps + " FPS; exposure returned to AUTO");
            return;
        }
        if (adjusted != manualExposureNs) {
            manualExposureNs = adjusted;
            previewController.setManualExposure(manualIso, manualExposureNs);
            if (shutterTile != null) shutterTile.setValue(formatExposure(manualExposureNs));
            toast("Manual shutter adjusted to fit " + fps + " FPS");
        }
    }

    private String formatShutterAngle(long exposureNs) {
        int fps = selectedFpsRange == null ? 30 : selectedFpsRange.getUpper();
        double angle = Math.max(0d, Math.min(360d,
                exposureNs * fps * 360d / 1_000_000_000d));
        return String.format(Locale.US, "%.1f (%s)", angle, formatExposure(exposureNs));
    }

    private void showFocusPicker() {
        if (rejectManualControlDuringHighSpeed()) return;
        if (capabilities == null || !capabilities.supportsManualFocus()) {
            toast("Manual focus is not exposed by this camera");
            return;
        }
        float maximum = capabilities.minimumFocusDistance;
        float current = selectedManualFocus == null ? 0f : selectedManualFocus;
        SonyFocusDialog.show(this, maximum, current, new SonyFocusDialog.Listener() {
            @Override public void onFocusChanged(float diopters) {
                selectedManualFocus = diopters;
                selectedAfMode = CaptureRequest.CONTROL_AF_MODE_OFF;
                previewController.setManualFocus(diopters);
                focusTile.setValue(diopters <= 0.01f ? "∞"
                        : String.format(Locale.US, "%.1f m", 1f / diopters));
            }

            @Override public void onAutoFocus() {
                selectedManualFocus = null;
                selectedAfMode = capabilities.supportsAfMode(
                        CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO)
                        ? CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO
                        : CaptureRequest.CONTROL_AF_MODE_AUTO;
                previewController.setAutoFocusMode(selectedAfMode);
                focusTile.setValue("AUTO");
            }
        });
    }

    private void showIrisPicker() {
        if (rejectManualControlDuringHighSpeed()) return;
        if (capabilities == null || !capabilities.supportsAperture() || irisTile == null) return;
        List<Float> values = new ArrayList<>();
        List<String> labels = new ArrayList<>();
        values.add(Float.NaN);
        labels.add("AUTO");
        float[] apertures = capabilities.apertures.clone();
        Arrays.sort(apertures);
        for (float value : apertures) {
            values.add(value);
            labels.add(String.format(Locale.US, "F/%.1f", value));
        }
        SonySettingDialog.show(this, "IRIS", labels, 0, index -> {
            if (index == 0) {
                selectedAperture = null;
                previewController.clearAperture();
                irisTile.setValue("AUTO");
            } else {
                selectedAperture = values.get(index);
                previewController.setAperture(selectedAperture);
                irisTile.setValue(labels.get(index));
            }
        });
    }

    private void showLookPicker() {
        if (rejectManualControlDuringHighSpeed()) return;
        if (capabilities == null || capabilities.tonemapModes.length == 0) {
            toast("This camera does not expose tone-map modes");
            return;
        }
        List<Integer> modes = new ArrayList<>();
        List<String> labels = new ArrayList<>();
        addTonemapOption(modes, labels, CaptureRequest.TONEMAP_MODE_PRESET_CURVE, "STANDARD");
        addTonemapOption(modes, labels, CaptureRequest.TONEMAP_MODE_HIGH_QUALITY, "HIGH QUALITY");
        addTonemapOption(modes, labels, CaptureRequest.TONEMAP_MODE_FAST, "FAST");
        addTonemapOption(modes, labels, CaptureRequest.TONEMAP_MODE_CONTRAST_CURVE, "CONTRAST");
        if (labels.isEmpty()) {
            toast("No supported tone-map profiles");
            return;
        }
        int current = Math.max(0, modes.indexOf(selectedTonemapMode));
        SonySettingDialog.show(this, "LOOK", labels, current, index -> {
            selectedTonemapMode = modes.get(index);
            previewController.setTonemapMode(selectedTonemapMode);
            lookTile.setValue(labels.get(index));
        });
    }

    private void addTonemapOption(List<Integer> modes, List<String> labels,
                                  int mode, String label) {
        if (capabilities != null && capabilities.supportsTonemapMode(mode)) {
            modes.add(mode);
            labels.add(label);
        }
    }

    private Range<Integer> chooseDefaultFpsRange(Camera2Capabilities caps, Size videoSize) {
        if (caps == null) return null;
        List<Range<Integer>> ranges = caps.supportedFpsRangesFor(videoSize);
        for (Range<Integer> range : ranges) {
            if (range.getLower() <= 30 && range.getUpper() >= 30) return range;
        }
        return ranges.isEmpty() ? null : ranges.get(ranges.size() - 1);
    }

    private Size chooseDefaultPreviewSize(Camera2Capabilities caps) {
        if (caps == null) return null;
        List<Size> sizes = caps.usefulVideoSizes();
        if (sizes.isEmpty()) return null;

        // Prefer a standard widescreen stream for the Cinema Pro viewfinder.
        // Some HALs expose only 4:3 preview outputs, so retain a deterministic
        // highest-resolution fallback and center-crop it at display time.
        Size bestWidescreen = null;
        long bestArea = -1L;
        for (Size size : sizes) {
            double ratio = size.getWidth() / (double) size.getHeight();
            if (Math.abs(ratio - 16d / 9d) > 0.035d) continue;
            long area = (long) size.getWidth() * size.getHeight();
            if (area > bestArea) {
                bestWidescreen = size;
                bestArea = area;
            }
        }
        if (bestWidescreen != null) return bestWidescreen;
        return sizes.get(sizes.size() - 1);
    }

    private int manualIsoIndex(List<Integer> values) {
        int index = values.indexOf(manualIso);
        return index < 0 ? 0 : index;
    }

    private void selectLensOverlayCamera(CameraController.LensCandidate lens) {
        selectLens(lens);
    }

    private void showProjectMenu() {
        gridEnabled = finderOverlayViews != null
                && finderOverlayViews.grid != null
                && (gridEnabled || finderOverlayViews.grid.getVisibility() == View.VISIBLE);
        SonyGlobalMenuDialog.show(this, selectedFrameGuideIndex, gridEnabled,
                meteredManualEnabled, levelEnabled, stabilizerEnabled, windFilterEnabled,
                new SonyGlobalMenuDialog.Listener() {
                    @Override public void onAction(int action) {
                        if (action == SonyGlobalMenuDialog.ACTION_OPEN_PROJECT) {
                            showProjectBrowser();
                        } else if (action == SonyGlobalMenuDialog.ACTION_CINEMA_LIBRARY) {
                            showCinemaLibrary();
                        } else if (action == SonyGlobalMenuDialog.ACTION_LEVEL_CALIBRATION) {
                            showLevelCalibration();
                        } else if (action == SonyGlobalMenuDialog.ACTION_TUTORIAL) {
                            showTutorial();
                        }
                    }

                    @Override public void onFrameGuideSelected(int selection) {
                        applyFrameGuideSelection(selection);
                    }

                    @Override public boolean onGridChanged(boolean enabled) {
                        gridEnabled = enabled;
                        if (finderOverlayViews != null && finderOverlayViews.grid != null) {
                            finderOverlayViews.grid.setVisibility(displayOverlaysVisible && enabled
                                    ? View.VISIBLE : View.INVISIBLE);
                        }
                        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                .putBoolean("grid_enabled", enabled).apply();
                        return gridEnabled == enabled;
                    }

                    @Override public boolean onMeteredManualChanged(boolean enabled) {
                        if (enabled && (selectedHighSpeedOption != null
                                || capabilities == null || !capabilities.supportsManualExposure())) {
                            meteredManualEnabled = false;
                            toast("Metered manual requires manual sensor support");
                        } else {
                            meteredManualEnabled = enabled;
                        }
                        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                .putBoolean("metered_manual", meteredManualEnabled).apply();
                        if (meteredManualView != null) {
                            meteredManualView.setVisibility(meteredManualEnabled && displayOverlaysVisible
                                    ? View.VISIBLE : View.GONE);
                            meteredManualView.setProgress(50);
                        }
                        return meteredManualEnabled == enabled;
                    }

                    @Override public boolean onLevelChanged(boolean enabled) {
                        if (enabled && (!(spiritLevelView instanceof SpiritLevelView)
                                || !((SpiritLevelView) spiritLevelView).isCalibrationAvailable())) {
                            levelEnabled = false;
                            toast("This device does not expose a rotation-vector sensor");
                            return false;
                        }
                        levelEnabled = enabled;
                        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                .putBoolean("level_enabled", enabled).apply();
                        if (spiritLevelView != null) {
                            spiritLevelView.setVisibility(enabled && !recording
                                    ? View.VISIBLE : View.GONE);
                        }
                        return levelEnabled == enabled;
                    }

                    @Override public boolean onWindFilterChanged(boolean enabled) {
                        windFilterEnabled = enabled;
                        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                .putBoolean("wind_filter_enabled", enabled).apply();
                        toast(enabled ? "Voice-processed input selected for the next recording"
                                : "Standard camcorder audio input selected");
                        return windFilterEnabled == enabled;
                    }

                    @Override public boolean onStabilizerChanged(boolean enabled) {
                        if (capabilities == null || !capabilities.videoStabilization) {
                            stabilizerEnabled = false;
                            toast("Video stabilization is not exposed by this camera");
                        } else {
                            stabilizerEnabled = enabled;
                            if (previewController != null) {
                                previewController.setVideoStabilization(enabled);
                            }
                        }
                        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                .putBoolean("stabilizer_enabled", stabilizerEnabled).apply();
                        return stabilizerEnabled == enabled;
                    }
                });
    }

    private void showLevelCalibration() {
        if (!(spiritLevelView instanceof SpiritLevelView)
                || !((SpiritLevelView) spiritLevelView).isCalibrationAvailable()) {
            toast("This device does not expose a rotation-vector sensor");
            return;
        }
        SpiritLevelView level = (SpiritLevelView) spiritLevelView;
        new AlertDialog.Builder(this)
                .setTitle("Level calibration")
                .setMessage("Place the device in the desired horizontal position, then calibrate. "
                        + "The current orientation becomes the new zero reference.")
                .setPositiveButton("Calibrate", (dialog, which) -> {
                    if (level.calibrateToCurrentOrientation()) toast("Level calibrated");
                    else toast("Level calibration is unavailable");
                })
                .setNeutralButton("Reset", (dialog, which) -> {
                    level.resetCalibration();
                    toast("Level calibration reset");
                })
                .setNegativeButton("Cancel", null)
                .show();
    }

    private void showTutorial() {
        new AlertDialog.Builder(this)
                .setTitle("Cinema Pro · Tips")
                .setMessage("PROJECT SETTINGS\nSet resolution and project frame rate before recording.\n\n"
                        + "CLIP SETTINGS\nLook changes the camera tone map; FPS sets capture rate. "
                        + "Lens selects a discovered camera. ISO and Shutter require manual sensor "
                        + "support. WB and Focus depend on the selected camera's Camera2 capabilities.\n\n"
                        + "VIEWFINDER\nTap DISP to hide or show frame lines, grid lines, and Metered Manual "
                        + "together. Tap Grab to save a still. Pinch to zoom and tap the preview to focus "
                        + "when supported.\n\nRECORDING\nTap REC to start or stop a clip. Your clips and "
                        + "grabbed stills appear in the thumbnail strip and All files.\n\n"
                        + "DEVICE SUPPORT\nUnavailable controls are disabled when the selected camera "
                        + "does not expose the required Camera2 capability.")
                .setPositiveButton("Close", null)
                .show();
    }

    private void showAudioSettings() {
        AudioManager audioManager = (AudioManager) getSystemService(AUDIO_SERVICE);
        List<AudioDeviceInfo> inputDevices = new ArrayList<>();
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P && audioManager != null) {
            for (AudioDeviceInfo device : audioManager.getDevices(AudioManager.GET_DEVICES_INPUTS)) {
                inputDevices.add(device);
            }
        }
        List<String> labels = new ArrayList<>();
        List<Integer> audioIds = new ArrayList<>();
        labels.add("System default microphone");
        audioIds.add(-1);
        for (AudioDeviceInfo device : inputDevices) {
            String product = device.getProductName() == null
                    ? "" : device.getProductName().toString().trim();
            String type = audioDeviceTypeName(device);
            labels.add(product.isEmpty() ? type : type + " · " + product);
            audioIds.add(device.getId());
        }
        int current = audioIds.indexOf(selectedAudioInputDeviceId);
        if (current < 0) current = 0;
        new AlertDialog.Builder(this)
                .setTitle("Audio settings")
                .setSingleChoiceItems(labels.toArray(new String[0]), current,
                        (dialog, which) -> {
                            selectedAudioInputDeviceId = audioIds.get(which);
                            getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                    .putInt("audio_input_device_id", selectedAudioInputDeviceId)
                                    .apply();
                            dialog.dismiss();
                            toast(selectedAudioInputDeviceId < 0
                                    ? "Using system-default microphone"
                                    : "Microphone selected for the next recording");
                        })
                .setNeutralButton(windFilterEnabled
                                ? "Voice processing: On" : "Voice processing: Off",
                        (dialog, which) -> {
                            windFilterEnabled = !windFilterEnabled;
                            getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                    .putBoolean("wind_filter_enabled", windFilterEnabled).apply();
                            toast(windFilterEnabled
                                    ? "Android voice processing selected; effect depends on the device"
                                    : "Standard camcorder audio input selected");
                        })
                .setNegativeButton("Close", null)
                .show();
    }

    private String audioDeviceTypeName(AudioDeviceInfo device) {
        switch (device.getType()) {
            case AudioDeviceInfo.TYPE_BUILTIN_MIC: return "Built-in microphone";
            case AudioDeviceInfo.TYPE_WIRED_HEADSET: return "Wired headset";
            case AudioDeviceInfo.TYPE_USB_DEVICE:
            case AudioDeviceInfo.TYPE_USB_HEADSET:
                return "USB microphone";
            case AudioDeviceInfo.TYPE_BLUETOOTH_SCO: return "Bluetooth headset";
            case AudioDeviceInfo.TYPE_TELEPHONY: return "Telephony input";
            default: return "Audio input";
        }
    }

    private void applyFrameGuideSelection(int selection) {
        selectedFrameGuideIndex = Math.max(SonyGlobalMenuDialog.GUIDE_239,
                Math.min(SonyGlobalMenuDialog.GUIDE_OFF, selection));
        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                .putInt("frame_guide_index", selectedFrameGuideIndex).apply();
        if (finderOverlayViews == null || !(finderOverlayViews.frame instanceof FrameLineView)) return;
        FrameLineView frame = (FrameLineView) finderOverlayViews.frame;
        if (selectedFrameGuideIndex == SonyGlobalMenuDialog.GUIDE_OFF || !displayOverlaysVisible) {
            frame.setVisibility(View.INVISIBLE);
        } else {
            frame.setAspectRatio(FRAME_GUIDE_RATIOS[selectedFrameGuideIndex]);
            frame.setVisibility(View.VISIBLE);
        }
    }

    static Rect calculatePreviewViewport(int width, int height, float aspectRatio) {
        if (width <= 0 || height <= 0 || aspectRatio <= 0f
                || Float.isNaN(aspectRatio) || Float.isInfinite(aspectRatio)) {
            return new Rect(0, 0, Math.max(0, width), Math.max(0, height));
        }
        int contentWidth = width;
        int contentHeight = height;
        if (width / (float) height > aspectRatio) {
            contentWidth = Math.max(1, Math.round(height * aspectRatio));
        } else {
            contentHeight = Math.max(1, Math.round(width / aspectRatio));
        }
        int left = (width - contentWidth) / 2;
        int top = (height - contentHeight) / 2;
        return new Rect(left, top, left + contentWidth, top + contentHeight);
    }

    private void updatePreviewViewport() {
        if (surfaceContainer == null || preview == null) return;
        int width = surfaceContainer.getWidth();
        int height = surfaceContainer.getHeight();
        if (width <= 0 || height <= 0) return;

        Size geometrySize = actualPreviewStreamSize != null
                ? actualPreviewStreamSize : selectedPreviewSize;
        float viewfinderAspect = width / (float) height;

        // Keep the Sony 21:9 viewport fixed. Camera2 delivers sensor-oriented
        // buffers, so correct the sensor/display rotation first, then center-crop
        // the rotated image to fill the viewport without stretching it.
        ViewGroup.LayoutParams rawPreviewParams = preview.getLayoutParams();
        if (rawPreviewParams instanceof FrameLayout.LayoutParams) {
            FrameLayout.LayoutParams params = (FrameLayout.LayoutParams) rawPreviewParams;
            if (params.width != width || params.height != height
                    || params.gravity != Gravity.CENTER) {
                params.width = width;
                params.height = height;
                params.gravity = Gravity.CENTER;
                preview.setLayoutParams(params);
            }
        }

        int displayRotationDegrees = PreviewFraming.surfaceRotationToDegrees(
                getWindowManager().getDefaultDisplay().getRotation());
        int relativeRotationDegrees = PreviewFraming.relativeRotationDegrees(
                actualPreviewSensorOrientation, displayRotationDegrees,
                actualPreviewFrontFacing);
        int streamWidth = geometrySize == null ? 16 : geometrySize.getWidth();
        int streamHeight = geometrySize == null ? 9 : geometrySize.getHeight();
        Matrix crop = PreviewFraming.createCenterCropTransform(
                width, height, streamWidth, streamHeight, relativeRotationDegrees);
        preview.setTransform(crop);

        if (touchFocusView != null) {
            ViewGroup.LayoutParams rawFocusParams = touchFocusView.getLayoutParams();
            if (rawFocusParams instanceof FrameLayout.LayoutParams) {
                FrameLayout.LayoutParams params = (FrameLayout.LayoutParams) rawFocusParams;
                if (params.width != width || params.height != height
                        || params.gravity != Gravity.CENTER) {
                    params.width = width;
                    params.height = height;
                    params.gravity = Gravity.CENTER;
                    touchFocusView.setLayoutParams(params);
                }
            }
            touchFocusView.setPreviewSize(width, height);
        }

        // Guides are relative to the visible 21:9 workspace, not the HAL's
        // intermediate 4:3 or 16:9 buffer dimensions.
        if (finderOverlayViews != null) {
            if (finderOverlayViews.frame instanceof FrameLineView) {
                ((FrameLineView) finderOverlayViews.frame)
                        .setContentAspectRatio(viewfinderAspect);
                if (selectedFrameGuideIndex != SonyGlobalMenuDialog.GUIDE_OFF) {
                    ((FrameLineView) finderOverlayViews.frame).setAspectRatio(
                            FRAME_GUIDE_RATIOS[selectedFrameGuideIndex]);
                }
            }
            if (finderOverlayViews.grid instanceof GridLineView) {
                ((GridLineView) finderOverlayViews.grid).setAspectRatio(viewfinderAspect);
            }
        }
    }

    private void editProjectName() {
        View editor = getLayoutInflater().inflate(R.layout.dialog_project_name_input, null);
        EditText input = editor.findViewById(R.id.edit);
        TextView prompt = editor.findViewById(R.id.txt_message);
        prompt.setText(R.string.cine_arch_dialog_project_name_subtitle_txt);
        input.setText(getProjectName());
        input.setSelection(input.getText().length());

        new AlertDialog.Builder(this)
                .setTitle(R.string.cine_arch_dialog_rename_project_title_txt)
                .setView(editor)
                .setNegativeButton(R.string.cinema_rec_2nd_button_cancel_txt, null)
                .setPositiveButton(R.string.cinema_rec_2nd_button_set_txt, (dialog, which) -> {
                    String name = input.getText().toString().trim();
                    if (!name.isEmpty()) {
                        String previousName = getProjectName();
                        moveProjectMediaFolders(previousName, name);
                        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                .putString(PREF_PROJECT_NAME, name).apply();
                        rememberProjectName(previousName, name);
                        if (projectNameView != null) projectNameView.setText(name);
                        if (clipBillboardView != null) clipBillboardView.setProjectName(name);
                        updateClipCounter();
                    }
                }).show();
    }

    private void rememberProjectName(String name) {
        rememberProjectName(null, name);
    }

    private void rememberProjectName(String previousName, String name) {
        if (name == null || name.trim().isEmpty()) return;
        SharedPreferences prefs = getSharedPreferences(PREFS, MODE_PRIVATE);
        Set<String> saved = new HashSet<>(prefs.getStringSet(PREF_PROJECTS, Collections.emptySet()));
        if (previousName != null && !previousName.trim().isEmpty()) {
            saved.remove(previousName.trim());
        }
        saved.add(name.trim());
        prefs.edit().putStringSet(PREF_PROJECTS, saved).apply();
    }

    private void showProjectBrowser() {
        FrameLayout host = findViewById(android.R.id.content);
        if (host == null || host.findViewWithTag(PROJECT_BROWSER_TAG) != null) return;

        FrameLayout browser = new FrameLayout(this);
        browser.setTag(PROJECT_BROWSER_TAG);
        browser.setFocusableInTouchMode(true);
        browser.setBackgroundColor(0xFF111116);
        host.addView(browser, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        browser.addView(page, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        LinearLayout header = new LinearLayout(this);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(dp(18), 0, dp(18), 0);
        header.setBackgroundColor(0xFF1C1C22);
        page.addView(header, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(58)));

        TextView back = new TextView(this);
        back.setText("‹");
        back.setTextSize(30);
        back.setTextColor(Color.WHITE);
        back.setGravity(Gravity.CENTER);
        header.addView(back, new LinearLayout.LayoutParams(dp(42), dp(52)));
        TextView title = new TextView(this);
        title.setText("Projects");
        title.setTextColor(Color.WHITE);
        title.setTextSize(18);
        title.setTypeface(android.graphics.Typeface.DEFAULT, android.graphics.Typeface.BOLD);
        header.addView(title, new LinearLayout.LayoutParams(0,
                ViewGroup.LayoutParams.MATCH_PARENT, 1f));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setVerticalScrollBarEnabled(false);
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        GridLayout grid = new GridLayout(this);
        grid.setColumnCount(2);
        grid.setUseDefaultMargins(false);
        grid.setPadding(dp(8), dp(8), dp(8), dp(8));
        scroll.addView(grid, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        addProjectCard(grid, "New project", "＋", true, () -> {
            EditText input = new EditText(this);
            input.setSingleLine(true);
            input.setHint("Project name");
            input.setText("Cinema Pro");
            new AlertDialog.Builder(this)
                    .setTitle("New project")
                    .setView(input)
                    .setNegativeButton("Cancel", null)
                    .setPositiveButton("Create", (dialog, which) -> {
                        String name = input.getText().toString().trim();
                        if (name.isEmpty()) name = "Cinema Pro";
                        rememberProjectName(name);
                        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                .putString(PREF_PROJECT_NAME, name).apply();
                        if (projectNameView != null) projectNameView.setText(name);
                        if (clipBillboardView != null) clipBillboardView.setProjectName(name);
                        updateClipCounter();
                        closeProjectBrowser(browser);
                    }).show();
        });

        Set<String> names = new HashSet<>(getSharedPreferences(PREFS, MODE_PRIVATE)
                .getStringSet(PREF_PROJECTS, Collections.emptySet()));
        names.add(getProjectName());
        List<String> orderedNames = new ArrayList<>(names);
        Collections.sort(orderedNames, String.CASE_INSENSITIVE_ORDER);
        for (String name : orderedNames) {
            addProjectCard(grid, name, "Project", false, () -> {
                getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                        .putString(PREF_PROJECT_NAME, name).apply();
                if (projectNameView != null) projectNameView.setText(name);
                if (clipBillboardView != null) clipBillboardView.setProjectName(name);
                updateClipCounter();
                closeProjectBrowser(browser);
            });
        }

        View.OnClickListener close = v -> closeProjectBrowser(browser);
        back.setOnClickListener(close);
        browser.setOnKeyListener((v, keyCode, event) -> {
            if (keyCode == android.view.KeyEvent.KEYCODE_BACK
                    && event.getAction() == android.view.KeyEvent.ACTION_UP) {
                closeProjectBrowser(browser);
                return true;
            }
            return false;
        });
        browser.requestFocus();
        getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_LAYOUT_STABLE);
    }

    private void addProjectCard(GridLayout grid, String name, String detail,
                                boolean isNew, Runnable action) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setPadding(dp(16), dp(14), dp(12), dp(12));
        GradientDrawable background = new GradientDrawable();
        background.setColor(isNew ? 0xFF303039 : 0xFF25252E);
        background.setCornerRadius(dp(2));
        card.setBackground(background);

        TextView artwork = new TextView(this);
        artwork.setGravity(Gravity.CENTER);
        artwork.setText(isNew ? "＋" : "◈");
        artwork.setTextSize(isNew ? 32 : 25);
        artwork.setTextColor(isNew ? 0xFFF6D36A : 0xFFB6B6C0);
        card.addView(artwork, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        TextView project = new TextView(this);
        project.setText(name);
        project.setTextColor(Color.WHITE);
        project.setTextSize(15);
        project.setSingleLine(true);
        project.setEllipsize(android.text.TextUtils.TruncateAt.END);
        card.addView(project, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView caption = new TextView(this);
        caption.setText(detail);
        caption.setTextColor(0xFFBDBDC6);
        caption.setTextSize(11);
        LinearLayout.LayoutParams captionParams = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        captionParams.topMargin = dp(3);
        card.addView(caption, captionParams);

        GridLayout.LayoutParams params = new GridLayout.LayoutParams(
                GridLayout.spec(GridLayout.UNDEFINED, 1f),
                GridLayout.spec(GridLayout.UNDEFINED));
        params.width = 0;
        params.height = dp(158);
        params.setMargins(dp(4), dp(4), dp(4), dp(4));
        grid.addView(card, params);
        card.setOnClickListener(v -> action.run());
    }

    private void closeProjectBrowser(View browser) {
        if (browser != null && browser.getParent() instanceof ViewGroup) {
            ((ViewGroup) browser.getParent()).removeView(browser);
        }
        getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_LAYOUT_STABLE);
    }

    private void showCinemaLibrary() {
        if (clipBillboardView != null) {
            clipBillboardView.openAllFiles();
        } else {
            toast("Cinema reel is unavailable");
        }
    }

    private void openCinemaClip(File file) {
        MediaScannerConnection.scanFile(this, new String[]{file.getAbsolutePath()},
                new String[]{"video/mp4"}, (path, uri) -> runOnUiThread(() -> {
                    if (uri == null) {
                        toast("Could not open this clip");
                        return;
                    }
                    Intent intent = new Intent(Intent.ACTION_VIEW);
                    intent.setDataAndType(uri, "video/mp4");
                    intent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                    try {
                        startActivity(intent);
                    } catch (android.content.ActivityNotFoundException e) {
                        toast("No video player is installed");
                    }
                }));
    }

    private String getProjectName() {
        return getSharedPreferences(PREFS, MODE_PRIVATE)
                .getString(PREF_PROJECT_NAME, "Cinema Pro");
    }

    private void resetCurrentCameraSettings() {
        if (capabilities == null) return;
        selectedAwbMode = CaptureRequest.CONTROL_AWB_MODE_AUTO;
        selectedAfMode = capabilities.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO)
                ? CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO
                : CaptureRequest.CONTROL_AF_MODE_AUTO;
        selectedManualFocus = null;
        selectedAperture = null;
        previewController.clearAperture();
        manualIso = capabilities.sensitivityRange == null ? 400
                : clamp(400, capabilities.sensitivityRange.getLower(),
                        capabilities.sensitivityRange.getUpper());
        manualExposureActive = false;
        customWhiteBalance = false;
        whiteBalanceKelvin = 5600;
        whiteBalanceTint = 0;
        autoExposureProduct = 0d;
        manualExposureNs = capabilities.exposureTimeRange == null ? 16_666_667L
                : clampLong(16_666_667L, capabilities.exposureTimeRange.getLower(),
                        capabilities.exposureTimeRange.getUpper());
        selectedHighSpeedOption = null;
        selectedFpsRange = chooseDefaultFpsRange(capabilities, selectedPreviewSize);
        adaptActiveManualExposureForFrameRate(selectedFpsRange);
        previewController.setWhiteBalanceMode(selectedAwbMode);
        previewController.setAutoFocusMode(selectedAfMode);
        previewController.setAutoExposure();
        previewController.setTargetFpsRange(selectedFpsRange);
        if (wbTile != null) wbTile.setValue("AUTO");
        if (isoTile != null) isoTile.setValue("AUTO");
        if (shutterTile != null) shutterTile.setValue("AUTO");
        if (focusTile != null) focusTile.setValue("AUTO");
        if (irisTile != null) irisTile.setValue("AUTO");
        updateProjectTileValues();
    }

    private void restartDiscovery() {
        if (previewController != null) previewController.stopPreview(() -> {});
        started = false;
        discovered.clear();
        selected = null;
        capabilities = null;
        startDiscovery();
    }

    private static String safeProjectFolderName(String value) {
        if (value == null || value.trim().isEmpty()) return "Cinema_Pro";
        String safe = value.trim().replaceAll("[^A-Za-z0-9._-]+", "_")
                .replaceAll("^\\.+", "");
        return safe.isEmpty() ? "Cinema_Pro" : safe;
    }

    private void moveProjectMediaFolders(String fromName, String toName) {
        String fromFolderName = safeProjectFolderName(fromName);
        String toFolderName = safeProjectFolderName(toName);
        if (fromFolderName.equals(toFolderName)) return;
        File moviesRoot = getExternalFilesDir(Environment.DIRECTORY_MOVIES);
        File picturesRoot = getExternalFilesDir(Environment.DIRECTORY_PICTURES);
        if (moviesRoot == null) moviesRoot = new File(getFilesDir(), "Movies");
        if (picturesRoot == null) picturesRoot = new File(getFilesDir(), "Pictures");
        moveProjectFolder(moviesRoot, fromFolderName, toFolderName);
        moveProjectFolder(picturesRoot, fromFolderName, toFolderName);
    }

    private void moveProjectFolder(File mediaRoot, String fromName, String toName) {
        if (mediaRoot == null) return;
        File base = new File(mediaRoot, "CinemaPro");
        File source = new File(base, fromName);
        if (!source.isDirectory()) return;
        File destination = new File(base, toName);
        if (!destination.exists() && source.renameTo(destination)) return;
        if (!destination.exists() && !destination.mkdirs()) {
            Log.w(TAG, "Could not create renamed project media folder " + destination);
            return;
        }
        File[] files = source.listFiles();
        if (files != null) {
            for (File file : files) {
                File target = new File(destination, file.getName());
                if (target.exists()) {
                    String name = file.getName();
                    int dot = name.lastIndexOf('.');
                    String stem = dot > 0 ? name.substring(0, dot) : name;
                    String extension = dot > 0 ? name.substring(dot) : "";
                    target = new File(destination, stem + "-imported-" + file.lastModified()
                            + extension);
                }
                if (!file.renameTo(target)) {
                    Log.w(TAG, "Could not move project media " + file);
                }
            }
        }
        source.delete();
    }

    private int countProjectClips() {
        File movies = getExternalFilesDir(Environment.DIRECTORY_MOVIES);
        File base = movies == null ? new File(getFilesDir(), "Movies/CinemaPro")
                : new File(movies, "CinemaPro");
        File folder = new File(base, safeProjectFolderName(getProjectName()));
        File[] clips = folder.listFiles((dir, name) -> name != null
                && name.toLowerCase(Locale.US).endsWith(".mp4"));
        int count = clips == null ? 0 : clips.length;
        if ("Cinema_Pro".equals(safeProjectFolderName(getProjectName()))) {
            File[] legacy = base.listFiles((dir, name) -> name != null
                    && name.toLowerCase(Locale.US).endsWith(".mp4"));
            if (legacy != null) count += legacy.length;
        }
        return count;
    }

    private void updateClipCounter() {
        if (clipValueView != null) {
            clipValueView.setText(String.format(Locale.US, "%02d",
                    Math.min(99, countProjectClips() + 1)));
        }
    }

    private void captureViewfinderStill() {
        if (preview == null || !preview.isAvailable()) {
            toast("Preview is not ready");
            return;
        }
        // TextureView.getBitmap() must run while the view is attached; keep only this
        // GPU readback on the UI thread. JPEG encoding, storage and gallery indexing
        // are handled by the media worker.
        Bitmap bitmap = preview.getBitmap();
        if (bitmap == null) {
            toast("Could not capture the current preview frame");
            return;
        }
        String projectFolder = safeProjectFolderName(getProjectName());
        File pictures = getExternalFilesDir(Environment.DIRECTORY_PICTURES);
        File base = pictures == null ? new File(getFilesDir(), "Pictures/CinemaPro")
                : new File(pictures, "CinemaPro");
        File folder = new File(base, projectFolder);
        File file = new File(folder, "CinemaPro-" + System.currentTimeMillis() + ".jpg");

        mediaIo.execute(() -> {
            boolean saved = false;
            try {
                if (!folder.exists() && !folder.mkdirs()) {
                    throw new IOException("Could not create the capture folder");
                }
                try (FileOutputStream output = new FileOutputStream(file)) {
                    if (!bitmap.compress(Bitmap.CompressFormat.JPEG, 95, output)) {
                        throw new IOException("JPEG encoder returned no image data");
                    }
                    output.flush();
                }
                try {
                    indexStillInGallery(file, projectFolder);
                } catch (IOException | RuntimeException galleryError) {
                    Log.w(TAG, "Still is saved in the project reel; gallery indexing failed",
                            galleryError);
                }
                saved = true;
            } catch (IOException | RuntimeException e) {
                Log.e(TAG, "Still capture failed", e);
                if (file.exists()) file.delete();
            } finally {
                bitmap.recycle();
            }

            final boolean completed = saved;
            uiHandler.post(() -> {
                if (isFinishing() || isDestroyed()) return;
                if (completed) {
                    if (clipBillboardView != null) clipBillboardView.refreshClips();
                    if (memoryView != null) memoryView.updateAvailableSpace();
                    toast("Still saved: " + file.getName());
                } else {
                    toast("Still capture failed; check available storage");
                }
            });
        });
    }

    private void indexStillInGallery(File source, String projectFolder) throws IOException {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            MediaScannerConnection.scanFile(this, new String[]{source.getAbsolutePath()},
                    new String[]{"image/jpeg"}, null);
            return;
        }

        ContentValues values = new ContentValues();
        values.put(MediaStore.Images.Media.DISPLAY_NAME, source.getName());
        values.put(MediaStore.Images.Media.MIME_TYPE, "image/jpeg");
        values.put(MediaStore.Images.Media.RELATIVE_PATH,
                Environment.DIRECTORY_PICTURES + "/CinemaPro/" + projectFolder);
        values.put(MediaStore.Images.Media.IS_PENDING, 1);

        Uri item = getContentResolver().insert(
                MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values);
        if (item == null) throw new IOException("MediaStore refused the still image");

        try (InputStream input = new FileInputStream(source);
             OutputStream output = getContentResolver().openOutputStream(item)) {
            if (output == null) throw new IOException("Could not open gallery output stream");
            byte[] buffer = new byte[16 * 1024];
            int read;
            while ((read = input.read(buffer)) != -1) output.write(buffer, 0, read);
            output.flush();
            ContentValues publish = new ContentValues();
            publish.put(MediaStore.Images.Media.IS_PENDING, 0);
            getContentResolver().update(item, publish, null, null);
        } catch (IOException | RuntimeException e) {
            getContentResolver().delete(item, null, null);
            throw e;
        }
    }

    private void onRecordButtonPressed() {
        if (recording) {
            videoRecorder.stop();
            return;
        }
        if (recordingStarting) {
            cancelRecordingStart();
            return;
        }
        if (selected == null || preview == null || !preview.isAvailable()) {
            toast("Select a camera before recording");
            return;
        }
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO)
                != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, RECORD_PERMISSION);
            return;
        }
        startVideoRecording(true);
    }

    private void cancelRecordingStart() {
        if (!recordingStarting) return;
        recordingStarting = false;
        recordingStartGeneration++;
        if (videoRecorder != null && videoRecorder.isBusy()) {
            videoRecorder.stop();
        }
        setRecordingPresentation(false);
        if (recordButton != null) {
            recordButton.setImageResource(R.drawable.cine_rec_start_rec_button);
        }
        if (audioLevelWidget != null) audioLevelWidget.clearAudioLevel();
        if (activityResumed && (videoRecorder == null || !videoRecorder.isBusy())) {
            startSelectedPreview();
        }
        toast("Recording setup cancelled");
    }

    private void startVideoRecording(boolean audioEnabled) {
        if (selected == null || videoRecorder == null || recordingStarting || recording) return;
        if (videoRecorder.isBusy()) {
            toast("Camera is still finishing the previous recording");
            return;
        }
        recordingStarting = true;
        final long request = ++recordingStartGeneration;

        Size recordingSize = selectedPreviewSize;
        Range<Integer> recordingFps = selectedFpsRange;
        recordingFrameRate = recordingFps == null ? 30 : recordingFps.getUpper();
        boolean highSpeed = selectedHighSpeedOption != null;
        CameraParameters cameraParameters = previewController.snapshotParameters();
        previewController.stopPreview(() -> {
            // Activity can be backgrounded or the user can cancel while the preview
            // session is being released. A stale callback must never start a recorder.
            if (!activityResumed || !recordingStarting
                    || request != recordingStartGeneration) {
                if (request == recordingStartGeneration) {
                    recordingStarting = false;
                    if (activityResumed && !recording) startSelectedPreview();
                }
                return;
            }
            videoRecorder.start(selected, preview, recordingSize, recordingFps, highSpeed,
                    cameraParameters, windFilterEnabled, audioEnabled,
                    selectedAudioInputDeviceId, getProjectName(),
                    new Camera2VideoRecorder.Listener() {
            @Override public void onStarted(File output) {
                if (request != recordingStartGeneration) {
                    if (activityResumed && !recording && !recordingStarting) startSelectedPreview();
                    return;
                }
                recordingStarting = false;
                recording = true;
                recordingStartElapsed = SystemClock.elapsedRealtime();
                if (audioLevelWidget != null) audioLevelWidget.clearAudioLevel();
                if (recordTimeText != null) {
                    recordTimeText.setText("00:00:00:00");
                    uiHandler.removeCallbacks(timecodeRunnable);
                    uiHandler.post(timecodeRunnable);
                }
                recordButton.setImageResource(R.drawable.cine_rec_stop_rec_button);
                setRecordingPresentation(true);

            }

            @Override public void onStopped(File output) {
                if (request != recordingStartGeneration) {
                    if (activityResumed && !recording && !recordingStarting) startSelectedPreview();
                    return;
                }
                recordingStarting = false;
                recording = false;
                uiHandler.removeCallbacks(timecodeRunnable);
                if (audioLevelWidget != null) audioLevelWidget.clearAudioLevel();
                recordButton.setImageResource(R.drawable.cine_rec_start_rec_button);
                setRecordingPresentation(false);

                if (clipBillboardView != null) clipBillboardView.refreshClips();
                if (memoryView != null) memoryView.updateAvailableSpace();
                updateClipCounter();
                startSelectedPreview();
            }

            @Override public void onAudioLevel(float normalized) {
                if (request == recordingStartGeneration && audioLevelWidget != null) {
                    audioLevelWidget.setAudioLevel(normalized);
                }
            }
            @Override public void onAudioProcessingWarning(String message) {
                if (request == recordingStartGeneration) toast(message);
            }
            @Override public void onError(String message) {
                if (request != recordingStartGeneration) {
                    if (activityResumed && !recording && !recordingStarting) startSelectedPreview();
                    return;
                }
                recordingStarting = false;
                recording = false;
                uiHandler.removeCallbacks(timecodeRunnable);
                if (audioLevelWidget != null) audioLevelWidget.clearAudioLevel();
                recordButton.setImageResource(R.drawable.cine_rec_start_rec_button);
                setRecordingPresentation(false);

                Log.e(TAG, message);
                if (activityResumed) toast(message);
                if (activityResumed) startSelectedPreview();
            }
        });
        });
    }

    private void setRecordingPresentation(boolean active) {
        if (recordingPresentationActive == active || surfaceContainer == null) return;
        recordingPresentationActive = active;

        int endMargin = getResources().getDimensionPixelSize(active
                ? R.dimen.cinema_pro_recording_frame_width
                : R.dimen.cinema_pro_setting_frame_width);
        applyPreviewEndMargin(surfaceContainer, endMargin);
        applyPreviewEndMargin(viewFinderOverlay, endMargin);

        // Keep the Sony right-hand column's width; recording blanks its content,
        // it does not collapse the column into the preview.
        setControlVisibility(R.id.right, active ? View.INVISIBLE : View.VISIBLE);
        setControlVisibility(R.id.button_layout, active ? View.INVISIBLE : View.VISIBLE);
        setControlVisibility(R.id.grab, active ? View.GONE : View.VISIBLE);
        if (clipBillboardView != null) {
            clipBillboardView.setVisibility(active ? View.GONE : View.VISIBLE);
        }
        setParentVisibility(hdrValueText, active ? View.GONE : View.VISIBLE);
        setParentVisibility(formatValueText, active ? View.GONE : View.VISIBLE);
        if (spiritLevelView != null) {
            spiritLevelView.setVisibility(!active && levelEnabled ? View.VISIBLE : View.GONE);
        }
        if (recordTimeText != null) {
            recordTimeText.setTextColor(active ? 0xFFE05A5A : Color.WHITE);
        }
        surfaceContainer.post(this::updatePreviewViewport);
    }

    private void applyPreviewEndMargin(View view, int marginEnd) {
        if (view == null) return;
        ViewGroup.LayoutParams raw = view.getLayoutParams();
        if (raw instanceof ConstraintLayout.LayoutParams) {
            ConstraintLayout.LayoutParams params = (ConstraintLayout.LayoutParams) raw;
            if (params.getMarginEnd() != marginEnd) {
                params.setMarginEnd(marginEnd);
                view.setLayoutParams(params);
            }
        }
    }

    private void setControlVisibility(int id, int visibility) {
        if (controlRoot == null) return;
        View view = controlRoot.findViewById(id);
        if (view != null) view.setVisibility(visibility);
    }

    private void setParentVisibility(View child, int visibility) {
        if (child != null && child.getParent() instanceof View) {
            ((View) child.getParent()).setVisibility(visibility);
        }
    }

    private void updateMeteredManualMeter(long exposureTimeNs, int sensitivity) {
        if (exposureTimeNs <= 0 || sensitivity <= 0) return;
        if (!manualExposureActive) {
            // Preserve the latest auto-meter baseline even while the overlay is hidden.
            autoExposureProduct = (double) exposureTimeNs * sensitivity;
            if (meteredManualEnabled && meteredManualView != null) {
                meteredManualView.setProgress(50);
            }
            return;
        }
        if (!meteredManualEnabled || meteredManualView == null) return;
        if (autoExposureProduct <= 0d) {
            meteredManualView.setProgress(50);
            return;
        }
        double ratio = ((double) exposureTimeNs * sensitivity) / autoExposureProduct;
        double stops = Math.log(Math.max(0.01d, ratio)) / Math.log(2d);
        int progress = (int) Math.round(50d + Math.max(-2d, Math.min(2d, stops)) * 25d);
        meteredManualView.setProgress(Math.max(0, Math.min(100, progress)));
    }

    private void updateMeteredManualProgress() {
        if (!meteredManualEnabled || meteredManualView == null) return;
        if (!manualExposureActive || autoExposureProduct <= 0d) {
            meteredManualView.setProgress(50);
            return;
        }
        double ratio = ((double) manualExposureNs * manualIso) / autoExposureProduct;
        double stops = Math.log(Math.max(0.01d, ratio)) / Math.log(2d);
        int progress = (int) Math.round(50d + Math.max(-2d, Math.min(2d, stops)) * 25d);
        meteredManualView.setProgress(Math.max(0, Math.min(100, progress)));
    }

    private void toggleDisplayOverlays() {
        displayOverlaysVisible = !displayOverlaysVisible;
        if (finderOverlayViews != null) {
            if (finderOverlayViews.frame != null) {
                finderOverlayViews.frame.setVisibility(displayOverlaysVisible
                        && selectedFrameGuideIndex != SonyGlobalMenuDialog.GUIDE_OFF
                        ? View.VISIBLE : View.INVISIBLE);
            }
            if (finderOverlayViews.grid != null) {
                finderOverlayViews.grid.setVisibility(displayOverlaysVisible && gridEnabled
                        ? View.VISIBLE : View.INVISIBLE);
            }
        }
        if (meteredManualView != null) {
            meteredManualView.setVisibility(displayOverlaysVisible && meteredManualEnabled
                    ? View.VISIBLE : View.GONE);
        }
        toast(displayOverlaysVisible ? "DISPLAY OVERLAYS ON" : "DISPLAY OVERLAYS OFF");
    }

    private static final class ViewFinderOverlayViews {
        final View frame;
        final View grid;
        final View histogram;
        final View zoom;
        ViewFinderOverlayViews(View frame, View grid, View histogram, View zoom) {
            this.frame = frame;
            this.grid = grid;
            this.histogram = histogram;
            this.zoom = zoom;
        }
    }

    private void startSelectedPreview() {
        if (!activityResumed || recording || recordingStarting
                || (videoRecorder != null && videoRecorder.isBusy())) return;
        final long selectionRequest = lensSelectionGeneration;
        previewFrameReceived = false;
        actualPreviewStreamSize = null;
        actualPreviewSensorOrientation = 0;
        actualPreviewFrontFacing = false;
        updatePreviewViewport();
        if (selected == null || preview == null || !preview.isAvailable()) return;
        previewController.start(selected, preview, new Camera2PreviewController.Listener() {
            @Override public void onPreviewSizeResolved(Size actualSize,
                                                         int sensorOrientation,
                                                         boolean frontFacing) {
                actualPreviewStreamSize = actualSize;
                actualPreviewSensorOrientation = sensorOrientation;
                actualPreviewFrontFacing = frontFacing;
                updatePreviewViewport();
            }

            @Override public void onStarted() {
                if (selectionRequest == lensSelectionGeneration && lensSelectionPending) {
                    lensSelectionPending = false;
                    pendingLensRollback = null;
                }
            }
            @Override public void onError(String message) {
                Log.e(TAG, message);
                if (selectionRequest != lensSelectionGeneration) return;
                if (lensSelectionPending) {
                    rollbackLensSelection(selectionRequest, message);
                } else if (selectedHighSpeedOption != null && highSpeedRestoreState != null) {
                    restoreAfterHighSpeedFailure(message);
                } else {
                    toast(message);
                }
            }
        });
    }

    private static String formatResolution(Size size) {
        int width = size.getWidth();
        int height = size.getHeight();
        if (width >= 3800) return "4K";
        if (width >= 1900) return "1080p";
        if (width >= 1200) return "720p";
        return width + "×" + height;
    }

    private static String formatFpsRange(Range<Integer> range) {
        return range.getLower().equals(range.getUpper())
                ? range.getUpper() + " FPS"
                : range.getLower() + "–" + range.getUpper() + " FPS";
    }

    private static String formatExposure(long nanos) {
        if (nanos >= 1_000_000_000L) {
            return String.format(Locale.US, "%.1f s", nanos / 1_000_000_000f);
        }
        int denominator = Math.max(1, Math.round(1_000_000_000f / nanos));
        return "1/" + denominator;
    }

    private static int clamp(int value, int min, int max) {
        return Math.max(min, Math.min(max, value));
    }

    private static long clampLong(long value, long min, long max) {
        return Math.max(min, Math.min(max, value));
    }

    private static boolean contains(int[] values, int target) {
        if (values == null) return false;
        for (int value : values) if (value == target) return true;
        return false;
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private void toast(String message) {
        Toast.makeText(this, message, Toast.LENGTH_SHORT).show();
    }

    @Override public void onRequestPermissionsResult(
            int requestCode, String[] permissions, int[] results) {
        super.onRequestPermissionsResult(requestCode, permissions, results);
        if (requestCode == CAMERA_PERMISSION && results.length > 0
                && results[0] == PackageManager.PERMISSION_GRANTED) {
            startDiscovery();
        } else if (requestCode == CAMERA_PERMISSION) {

        } else if (requestCode == RECORD_PERMISSION && results.length > 0
                && results[0] == PackageManager.PERMISSION_GRANTED) {
            startVideoRecording(true);
        } else if (requestCode == RECORD_PERMISSION) {
            toast("Microphone permission denied; recording video without audio");
            startVideoRecording(false);
        }
    }

    @Override public void onBackPressed() {
        View content = findViewById(android.R.id.content);
        View browser = content == null ? null : content.findViewWithTag(PROJECT_BROWSER_TAG);
        if (browser != null) {
            closeProjectBrowser(browser);
            return;
        }
        FrameLayout host = findViewById(R.id.control_frame);
        if (host != null) {
            View picker = host.findViewWithTag("cinema-pro-setting-overlay");
            if (picker != null) {
                host.removeView(picker);
                return;
            }
            View menu = host.findViewWithTag("cinema-pro-global-menu-overlay");
            if (menu != null) {
                host.removeView(menu);
                return;
            }
        }
        super.onBackPressed();
    }

    @Override protected void onResume() {
        super.onResume();
        activityResumed = true;
        if (spiritLevelView instanceof SpiritLevelView) {
            ((SpiritLevelView) spiritLevelView).setActive(true);
        }
        if (recording) {
            uiHandler.removeCallbacks(timecodeRunnable);
            uiHandler.post(timecodeRunnable);
        }
        if (!batteryReceiverRegistered) {
            androidx.core.content.ContextCompat.registerReceiver(this, batteryReceiver,
                    new IntentFilter(Intent.ACTION_BATTERY_CHANGED),
                    androidx.core.content.ContextCompat.RECEIVER_EXPORTED);
            batteryReceiverRegistered = true;
        }
        if (!recording && !recordingStarting
                && (videoRecorder == null || !videoRecorder.isBusy())) {
            startSelectedPreview();
        }
    }

    @Override protected void onPause() {
        activityResumed = false;
        if (spiritLevelView instanceof SpiritLevelView) {
            ((SpiritLevelView) spiritLevelView).setActive(false);
        }
        uiHandler.removeCallbacks(timecodeRunnable);
        if (batteryReceiverRegistered) {
            try { unregisterReceiver(batteryReceiver); } catch (IllegalArgumentException ignored) {}
            batteryReceiverRegistered = false;
        }
        if (recordingStarting) {
            recordingStarting = false;
            recordingStartGeneration++;
        }
        if (videoRecorder != null && videoRecorder.isBusy()) {
            videoRecorder.stop();
        }
        if (previewController != null) previewController.stopPreview();
        super.onPause();
    }

    @Override protected void onDestroy() {
        mediaIo.shutdown();
        if (clipBillboardView != null) clipBillboardView.close();
        if (videoRecorder != null) videoRecorder.close();
        if (previewController != null) previewController.close();
        super.onDestroy();
    }
}
