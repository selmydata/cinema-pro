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
import android.graphics.Color;
import android.graphics.SurfaceTexture;
import android.hardware.camera2.CaptureRequest;
import android.os.Bundle;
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
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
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
import com.sonymobile.cinemapro.view.widget.TouchAutoFocusView;
import com.sonymobile.cinemapro.view.widget.ZoomView;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Locale;

public final class MainActivity extends Activity {
    private static final String TAG = "CinemaProCamera2";
    private static final int CAMERA_PERMISSION = 41;
    private static final int RECORD_PERMISSION = 42;
    private static final String PREFS = "cinema_pro_project";
    private static final String PREF_PROJECT_NAME = "project_name";

    private TextureView preview;
    private TextView status;
    private TextView selectedText;
    private TextView overlayStatus;
    private TextView projectNameView;
    private TextView clipValueView;
    private LinearLayout lensBar;
    private View lensOverlay;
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

    private Camera2LensDiscovery discovery;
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
    private Camera2LensDiscovery.LensCandidate selected;
    private Camera2Capabilities capabilities;
    private final List<Camera2LensDiscovery.LensCandidate> discovered = new ArrayList<>();
    private final List<Integer> selectedSettingLayoutIds = new ArrayList<>();

    private int manualIso = 400;
    private long manualExposureNs = 16_666_667L;
    private int selectedAwbMode = CaptureRequest.CONTROL_AWB_MODE_AUTO;
    private int selectedAfMode = CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO;
    private Integer selectedExposureCompensation = 0;
    private Float selectedAperture;
    private Float selectedManualFocus;
    private Range<Integer> selectedFpsRange;
    private Camera2Capabilities.HighSpeedOption selectedHighSpeedOption;
    private Size selectedPreviewSize;
    private boolean started;
    private boolean recording;
    private boolean recordingStarting;
    private boolean tilesReady;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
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

        FrameLayout surfaceContainer = viewFinder.findViewById(R.id.surface_container);
        preview = new TextureView(this);
        surfaceContainer.addView(preview, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        FrameLayout viewFinderOverlay = viewFinder.findViewById(R.id.view_finder_overlay);
        status = addOverlayText(viewFinderOverlay, "CAMERA2 INITIALIZING",
                Gravity.TOP | Gravity.START, dp(8), dp(8));
        selectedText = addOverlayText(viewFinderOverlay, "LENS —",
                Gravity.BOTTOM | Gravity.START, dp(8), dp(8));
        TouchAutoFocusView touchFocus = viewFinder.findViewById(R.id.touch_auto_focus_view);
        if (touchFocus != null) {
            touchFocus.setCallback(rect -> {
                if (rect == null) {
                    previewController.clearFocus();
                } else {
                    previewController.focusAt(rect.exactCenterX(), rect.exactCenterY(),
                            touchFocus.getWidth(), touchFocus.getHeight());
                }
            });
            preview.addOnLayoutChangeListener((v, left, top, right, bottom,
                                               oldLeft, oldTop, oldRight, oldBottom) ->
                    touchFocus.setPreviewSize(right - left, bottom - top));
        }
        finderOverlayViews = new ViewFinderOverlayViews(
                viewFinder.findViewById(R.id.frame_line_view),
                viewFinder.findViewById(R.id.grid_line_view),
                viewFinder.findViewById(R.id.histogram_view),
                viewFinder.findViewById(R.id.zoom_slider_view));
        if (finderOverlayViews.histogram instanceof HistogramView) {
            ((HistogramView) finderOverlayViews.histogram).setPreviewSource(preview);
        }
        View displayButton = controlRoot.findViewById(R.id.disp);
        if (displayButton != null) {
            displayButton.setOnClickListener(v -> toggleCompositionGrid());
        }

        lensOverlay = createLensOverlay();
        FrameLayout.LayoutParams overlayParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(94), Gravity.CENTER);
        viewFinderOverlay.addView(lensOverlay, overlayParams);
        lensOverlay.setVisibility(View.GONE);

        projectNameView = controlRoot.findViewById(R.id.project_name);
        clipValueView = controlRoot.findViewById(R.id.clip_value);
        audioLevelWidget = controlRoot.findViewById(R.id.audio_level_widget);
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
        if (clipBillboardView != null) clipBillboardView.refreshClips();
        if (hdrValueText != null) hdrValueText.setText("SDR");
        if (projectNameView != null) {
            projectNameView.setText(getProjectName());
            projectNameView.setOnClickListener(v -> editProjectName());
        }
        if (clipValueView != null) clipValueView.setText("01");

        bindProjectTiles();
        recordButton = recordControl.findViewById(R.id.button_video_rec);
        recordButton.setOnClickListener(v -> onRecordButtonPressed());
        View menu = controlRoot.findViewById(R.id.global_menu);
        if (menu != null) menu.setOnClickListener(v -> showProjectMenu());
        View grab = controlRoot.findViewById(R.id.grab);
        if (grab != null) grab.setOnClickListener(v -> captureViewfinderStill());

        previewController = new Camera2PreviewController(this);
        videoRecorder = new Camera2VideoRecorder(this);
        preview.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() {
            @Override public void onSurfaceTextureAvailable(SurfaceTexture texture, int w, int h) {
                startSelectedPreview();
            }
            @Override public void onSurfaceTextureSizeChanged(SurfaceTexture texture, int w, int h) {}
            @Override public boolean onSurfaceTextureDestroyed(SurfaceTexture texture) { return true; }
            @Override public void onSurfaceTextureUpdated(SurfaceTexture texture) {}
        });

        if (checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) {
            startDiscovery();
        } else {
            requestPermissions(new String[]{Manifest.permission.CAMERA}, CAMERA_PERMISSION);
        }
    }

    private TextView addOverlayText(FrameLayout parent, String value, int gravity,
                                    int marginStart, int marginBottom) {
        TextView text = new TextView(this);
        text.setText(value);
        text.setTextColor(Color.WHITE);
        text.setTextSize(10f);
        text.setTypeface(android.graphics.Typeface.create("sans-serif-medium", 0));
        text.setPadding(dp(8), dp(5), dp(8), dp(5));
        text.setBackgroundColor(0x88000000);
        FrameLayout.LayoutParams params = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, gravity);
        if ((gravity & Gravity.TOP) == Gravity.TOP) {
            params.setMargins(marginStart, marginBottom, 0, 0);
        } else {
            params.setMargins(marginStart, 0, 0, marginBottom);
        }
        parent.addView(text, params);
        return text;
    }

    private View createLensOverlay() {
        LinearLayout panel = new LinearLayout(this);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setGravity(Gravity.CENTER_VERTICAL);
        panel.setPadding(dp(12), dp(7), dp(12), dp(7));
        panel.setBackgroundColor(0xEE222222);

        TextView title = new TextView(this);
        title.setText("LENS");
        title.setTextColor(Color.WHITE);
        title.setTextSize(11f);
        title.setTypeface(android.graphics.Typeface.create("sans-serif-medium", 0));
        panel.addView(title, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        HorizontalScrollView scroll = new HorizontalScrollView(this);
        scroll.setHorizontalScrollBarEnabled(false);
        lensBar = new LinearLayout(this);
        lensBar.setGravity(Gravity.CENTER_VERTICAL);
        lensBar.setOrientation(LinearLayout.HORIZONTAL);
        scroll.addView(lensBar, new HorizontalScrollView.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.MATCH_PARENT));
        panel.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(52)));

        overlayStatus = new TextView(this);
        overlayStatus.setText("STREAM-VALIDATED CAMERAS");
        overlayStatus.setTextColor(0xFFAAAAAA);
        overlayStatus.setTextSize(9f);
        panel.addView(overlayStatus, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        return panel;
    }

    private void startDiscovery() {
        if (started) return;
        started = true;
        status.setText("PROBING CAMERA IDs 0, 2–15");
        overlayStatus.setText("SCANNING LOGICAL AND PHYSICAL CAMERA ROUTES");
        discovery = new Camera2LensDiscovery(this, new Camera2LensDiscovery.Listener() {
            @Override public void onProbeStarted(String id) {
                status.setText("TESTING CAMERA ID " + id);
            }

            @Override public void onProbeResult(String id, String message,
                                                Camera2LensDiscovery.LensCandidate candidate) {
                Log.i(TAG, "id=" + id + " accepted=" + (candidate != null) + " " + message);
                if (candidate != null) {
                    discovered.add(candidate);
                    addLensCandidate(candidate);
                }
            }

            @Override public void onFinished(List<Camera2LensDiscovery.LensCandidate> lenses) {
                status.setText(lenses.size() + " STREAM-VALIDATED CAMERA ROUTES");
                overlayStatus.setText(lenses.size() + " VALIDATED CAMERAS · TAP TO SELECT");
                if (lenses.isEmpty()) {
                    selectedText.setText("NO VALIDATED CAMERA");
                    overlayStatus.setText("NO CAMERA RETURNED A FIRST FRAME");
                    populateSettingTiles(null);
                } else {
                    selectLens(lenses.get(0));
                }
            }
        });
        discovery.start();
    }

    private void addLensCandidate(Camera2LensDiscovery.LensCandidate lens) {
        TextView item = new TextView(this);
        item.setGravity(Gravity.CENTER);
        item.setMinWidth(dp(76));
        item.setMinHeight(dp(44));
        item.setPadding(dp(10), 0, dp(10), 0);
        item.setText("ID " + lens.id + (lens.physical ? "\nPHYSICAL" : "\nCAMERA"));
        item.setTextColor(Color.WHITE);
        item.setTextSize(10f);
        item.setTypeface(android.graphics.Typeface.create("sans-serif-medium", 0));
        item.setBackgroundResource(R.drawable.button_background_color);
        item.setClickable(true);
        item.setFocusable(true);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, dp(44));
        params.setMargins(dp(3), 0, dp(3), 0);
        lensBar.addView(item, params);
        item.setOnClickListener(v -> selectLens(lens));
    }

    private void toggleLensOverlay() {
        if (lensOverlay.getVisibility() == View.VISIBLE) {
            lensOverlay.setVisibility(View.GONE);
        } else {
            lensOverlay.setVisibility(View.VISIBLE);
            overlayStatus.setText(discovered.isEmpty()
                    ? "NO STREAM-VALIDATED CAMERA ROUTES YET"
                    : discovered.size() + " STREAM-VALIDATED CAMERA ROUTES");
        }
    }

    private void selectLens(Camera2LensDiscovery.LensCandidate lens) {
        if (recording) {
            toast("Stop recording before switching cameras");
            return;
        }
        selected = lens;
        selectedText.setText("ID " + lens.id + " · " + lens.width + "×" + lens.height
                + " · " + lens.routeLabel());
        lensOverlay.setVisibility(View.GONE);
        try {
            capabilities = Camera2Capabilities.inspect(this, lens);
            resetPerLensSettings();
            configureZoomControl();
            populateSettingTiles(capabilities);
            updateProjectTileValues();
            if (formatValueText != null) {
                formatValueText.setText(selectedPreviewSize == null
                        ? "—" : formatResolution(selectedPreviewSize));
            }
            status.setText("CAMERA ID " + lens.id + " · FIRST FRAME VALIDATED");
            startSelectedPreview();
        } catch (Exception e) {
            Log.e(TAG, "Could not inspect selected camera " + lens.id, e);
            capabilities = null;
            populateSettingTiles(null);
            status.setText("CAMERA ID " + lens.id + " · CAPABILITY READ FAILED");
        }
    }

    private void configureZoomControl() {
        if (finderOverlayViews == null || !(finderOverlayViews.zoom instanceof ZoomView)
                || capabilities == null) return;
        ZoomView zoom = (ZoomView) finderOverlayViews.zoom;
        float min = Math.max(1f, capabilities.minZoomRatio);
        float max = Math.max(min, capabilities.maxZoomRatio);
        zoom.setRange(min, max);
        zoom.setZoomRatio(1f);
        boolean usable = max > min + 0.01f;
        zoom.setVisibility(usable ? View.VISIBLE : View.GONE);
        zoom.setOnZoomChangedListener(ratio -> previewController.setZoomRatio(ratio));
    }

    private void resetPerLensSettings() {
        manualIso = capabilities != null && capabilities.sensitivityRange != null
                ? clamp(400, capabilities.sensitivityRange.getLower(),
                        capabilities.sensitivityRange.getUpper()) : 400;
        manualExposureNs = capabilities != null && capabilities.exposureTimeRange != null
                ? clampLong(16_666_667L, capabilities.exposureTimeRange.getLower(),
                        capabilities.exposureTimeRange.getUpper()) : 16_666_667L;
        selectedAwbMode = CaptureRequest.CONTROL_AWB_MODE_AUTO;
        selectedAfMode = capabilities != null
                && capabilities.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO)
                ? CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO
                : CaptureRequest.CONTROL_AF_MODE_AUTO;
        selectedExposureCompensation = 0;
        selectedAperture = null;
        selectedManualFocus = null;
        selectedFpsRange = chooseDefaultFpsRange(capabilities);
        selectedHighSpeedOption = null;
        selectedPreviewSize = chooseDefaultPreviewSize(capabilities);
        if (previewController != null) {
            previewController.resetForLens(selectedAwbMode, selectedAfMode,
                    selectedFpsRange, selectedPreviewSize);
        }
    }

    private void populateSettingTiles(Camera2Capabilities caps) {
        TableLayout table = controlRoot.findViewById(R.id.clip_setting);
        if (table == null) return;
        // The first row is Sony's original clip-count row. Only rebuild the setting rows.
        while (table.getChildCount() > 1) table.removeViewAt(table.getChildCount() - 1);

        selectedSettingLayoutIds.clear();
        selectedSettingLayoutIds.add(R.layout.view_settings_look);
        selectedSettingLayoutIds.add(R.layout.view_settings_capture_fps);
        selectedSettingLayoutIds.add(R.layout.view_settings_lens);
        if (caps != null && caps.supportsAperture()) {
            selectedSettingLayoutIds.add(R.layout.view_settings_iris);
            selectedSettingLayoutIds.add(R.layout.view_settings_wb);
            selectedSettingLayoutIds.add(R.layout.view_settings_iso);
            selectedSettingLayoutIds.add(R.layout.view_settings_focus);
            selectedSettingLayoutIds.add(R.layout.view_settings_shutter);
        } else {
            // Matches ControlFrameFragment.getSettingButtonList() when iris is unsupported.
            selectedSettingLayoutIds.add(R.layout.view_settings_iso);
            selectedSettingLayoutIds.add(R.layout.view_settings_wb);
            selectedSettingLayoutIds.add(R.layout.view_settings_shutter);
            selectedSettingLayoutIds.add(R.layout.view_settings_focus);
            if (selectedSettingLayoutIds.size() % 2 != 0) {
                selectedSettingLayoutIds.add(R.layout.view_settings_space);
            }
        }

        int tileHeight = getResources().getDimensionPixelSize(
                R.dimen.cinema_pro_setting_frame_clip_setting_height_density_no_larger_than_420);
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
        lensTile = controlRoot.findViewById(R.id.lens_view);
        irisTile = controlRoot.findViewById(R.id.iris_view);
        wbTile = controlRoot.findViewById(R.id.wb_view);
        isoTile = controlRoot.findViewById(R.id.iso_view);
        focusTile = controlRoot.findViewById(R.id.focus_view);
        shutterTile = controlRoot.findViewById(R.id.shutter_view);
        resolutionTile = controlRoot.findViewById(R.id.resolution_view);
        fpsTile = controlRoot.findViewById(R.id.fps_view);

        lensTile.setValue(selected == null ? "—" : "ID " + selected.id);
        lensTile.setOnClickListener(v -> toggleLensOverlay());

        boolean hasLookModes = caps != null && caps.tonemapModes.length > 0;
        lookTile.setValue(hasLookModes ? "STANDARD" : "—");
        lookTile.setEnabled(hasLookModes);
        lookTile.setOnClickListener(v -> showLookPicker());

        boolean hasHighFps = caps != null && !caps.highSpeedOptions.isEmpty();
        captureFpsTile.setVisibility(hasHighFps ? View.VISIBLE : View.GONE);
        captureFpsTile.setValue(selectedHighSpeedOption == null ? "—"
                : selectedHighSpeedOption.fpsRange.getUpper() + " FPS");
        captureFpsTile.setOnClickListener(v -> showFpsPicker(true));

        if (irisTile != null) {
            irisTile.setValue(caps != null && caps.supportsAperture() ? "AUTO" : "—");
            irisTile.setEnabled(caps != null && caps.supportsAperture());
            irisTile.setOnClickListener(v -> showIrisPicker());
        }

        wbTile.setValue("AUTO");
        wbTile.setEnabled(caps != null);
        wbTile.setOnClickListener(v -> showWhiteBalancePicker());

        boolean manualExposure = caps != null && caps.supportsManualExposure();
        isoTile.setValue(manualExposure ? "AUTO" : "Unavailable");
        isoTile.setEnabled(manualExposure);
        isoTile.setOnClickListener(v -> showIsoPicker());

        boolean focusUsable = caps != null && (caps.supportsManualFocus()
                || caps.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_AUTO)
                || caps.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO));
        focusTile.setValue(focusUsable ? "AUTO" : "Unavailable");
        focusTile.setEnabled(focusUsable);
        focusTile.setOnClickListener(v -> showFocusPicker());

        shutterTile.setValue(manualExposure ? "AUTO" : "Unavailable");
        shutterTile.setEnabled(manualExposure);
        shutterTile.setOnClickListener(v -> showShutterPicker());

        resolutionTile.setOnClickListener(v -> showResolutionPicker());
        fpsTile.setOnClickListener(v -> showFpsPicker(false));
        tilesReady = true;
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
            fpsTile.setValue(formatFpsRange(selectedFpsRange));
        }
        if (captureFpsTile != null && capabilities != null) {
            boolean supported = !capabilities.highSpeedOptions.isEmpty();
            captureFpsTile.setVisibility(supported ? View.VISIBLE : View.GONE);
            captureFpsTile.setValue(selectedHighSpeedOption == null ? "—"
                    : selectedHighSpeedOption.fpsRange.getUpper() + " FPS");
        }
        if (lensTile != null && selected != null) lensTile.setValue("ID " + selected.id);
    }

    private void showResolutionPicker() {
        if (capabilities == null) return;
        List<Size> sizes = capabilities.usefulPreviewSizes();
        if (sizes.isEmpty()) return;
        List<String> labels = new ArrayList<>();
        int current = 0;
        for (int i = 0; i < sizes.size(); i++) {
            Size size = sizes.get(i);
            labels.add(formatResolution(size));
            if (selectedPreviewSize != null && size.equals(selectedPreviewSize)) current = i;
        }
        SonySettingDialog.show(this, "RESOLUTION", labels, current, index -> {
            selectedHighSpeedOption = null;
            selectedPreviewSize = sizes.get(index);
            previewController.setPreviewSize(selectedPreviewSize);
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
                selectedHighSpeedOption = options.get(index);
                selectedPreviewSize = selectedHighSpeedOption.size;
                selectedFpsRange = selectedHighSpeedOption.fpsRange;
                previewController.setHighSpeedMode(selectedPreviewSize, selectedFpsRange);
                updateProjectTileValues();
            });
            return;
        }

        List<Range<Integer>> ranges = capabilities.normalFpsRanges();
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
            selectedHighSpeedOption = null;
            selectedFpsRange = ranges.get(index);
            previewController.setTargetFpsRange(selectedFpsRange);
            updateProjectTileValues();
        });
    }

    private void showWhiteBalancePicker() {
        if (capabilities == null) return;
        int[] supported = capabilities.awbModes;
        List<Integer> modes = new ArrayList<>();
        List<String> labels = new ArrayList<>();
        addAwbOption(modes, labels, supported, CaptureRequest.CONTROL_AWB_MODE_AUTO, "AUTO");
        addAwbOption(modes, labels, supported, CaptureRequest.CONTROL_AWB_MODE_INCANDESCENT, "INCANDESCENT");
        addAwbOption(modes, labels, supported, CaptureRequest.CONTROL_AWB_MODE_FLUORESCENT, "FLUORESCENT");
        addAwbOption(modes, labels, supported, CaptureRequest.CONTROL_AWB_MODE_WARM_FLUORESCENT, "WARM FLUORESCENT");
        addAwbOption(modes, labels, supported, CaptureRequest.CONTROL_AWB_MODE_DAYLIGHT, "DAYLIGHT");
        addAwbOption(modes, labels, supported, CaptureRequest.CONTROL_AWB_MODE_CLOUDY_DAYLIGHT, "CLOUDY");
        addAwbOption(modes, labels, supported, CaptureRequest.CONTROL_AWB_MODE_TWILIGHT, "TWILIGHT");
        addAwbOption(modes, labels, supported, CaptureRequest.CONTROL_AWB_MODE_SHADE, "SHADE");
        if (labels.isEmpty()) {
            toast("This camera does not expose white-balance modes");
            return;
        }
        int current = Math.max(0, modes.indexOf(selectedAwbMode));
        SonySettingDialog.show(this, "WHITE BALANCE", labels, current, index -> {
            selectedAwbMode = modes.get(index);
            previewController.setWhiteBalanceMode(selectedAwbMode);
            wbTile.setValue(labels.get(index));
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
        if (capabilities == null || !capabilities.supportsManualExposure()) return;
        Range<Integer> range = capabilities.sensitivityRange;
        List<Integer> values = new ArrayList<>();
        List<String> labels = new ArrayList<>();
        values.add(-1);
        labels.add("AUTO");
        int[] standards = {50, 64, 80, 100, 125, 160, 200, 250, 320, 400,
                500, 640, 800, 1000, 1250, 1600, 2000, 2500, 3200, 4000, 5000, 6400};
        for (int value : standards) {
            if (value >= range.getLower() && value <= range.getUpper()) {
                values.add(value);
                labels.add("ISO " + value);
            }
        }
        int current = manualIsoIndex(values);
        SonySettingDialog.show(this, "ISO", labels, current, index -> {
            if (values.get(index) == -1) {
                previewController.setAutoExposure();
                isoTile.setValue("AUTO");
                shutterTile.setValue("AUTO");
            } else {
                manualIso = values.get(index);
                previewController.setManualExposure(manualIso, manualExposureNs);
                isoTile.setValue("ISO " + manualIso);
                shutterTile.setValue(formatExposure(manualExposureNs));
            }
        });
    }

    private void showShutterPicker() {
        if (capabilities == null || !capabilities.supportsManualExposure()) return;
        Range<Long> range = capabilities.exposureTimeRange;
        long[] standards = {125_000L, 250_000L, 500_000L, 1_000_000L,
                2_000_000L, 4_000_000L, 8_000_000L, 16_666_667L,
                20_000_000L, 33_333_333L, 41_666_667L, 66_666_667L,
                100_000_000L, 250_000_000L, 500_000_000L, 1_000_000_000L};
        List<Long> values = new ArrayList<>();
        List<String> labels = new ArrayList<>();
        values.add(-1L);
        labels.add("AUTO");
        for (long value : standards) {
            if (value >= range.getLower() && value <= range.getUpper()) {
                values.add(value);
                labels.add(formatExposure(value));
            }
        }
        int current = values.indexOf(manualExposureNs);
        if (current < 0) current = 0;
        SonySettingDialog.show(this, "SHUTTER", labels, current, index -> {
            if (values.get(index) == -1L) {
                previewController.setAutoExposure();
                shutterTile.setValue("AUTO");
                isoTile.setValue("AUTO");
            } else {
                manualExposureNs = values.get(index);
                previewController.setManualExposure(manualIso, manualExposureNs);
                shutterTile.setValue(formatExposure(manualExposureNs));
                isoTile.setValue("ISO " + manualIso);
            }
        });
    }

    private void showFocusPicker() {
        if (capabilities == null) return;
        List<String> labels = new ArrayList<>();
        List<Float> distances = new ArrayList<>();
        List<Integer> modes = new ArrayList<>();
        if (capabilities.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO)) {
            labels.add("CONTINUOUS AUTO");
            distances.add(null);
            modes.add(CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO);
        }
        if (capabilities.supportsAfMode(CaptureRequest.CONTROL_AF_MODE_AUTO)) {
            labels.add("SINGLE AUTO");
            distances.add(null);
            modes.add(CaptureRequest.CONTROL_AF_MODE_AUTO);
        }
        if (capabilities.supportsManualFocus()) {
            float max = capabilities.minimumFocusDistance;
            float[] diopters = {0f, 0.5f, 1f, 2f, 4f, 8f, 12f, 16f};
            String[] names = {"INFINITY", "2 m", "1 m", "50 cm", "25 cm",
                    "12.5 cm", "8 cm", "6 cm"};
            for (int i = 0; i < diopters.length; i++) {
                if (diopters[i] <= max) {
                    labels.add(names[i]);
                    distances.add(diopters[i]);
                    modes.add(CaptureRequest.CONTROL_AF_MODE_OFF);
                }
            }
        }
        if (labels.isEmpty()) {
            toast("Focus control is not exposed by this camera");
            return;
        }
        int current = Math.max(0, modes.indexOf(selectedAfMode));
        SonySettingDialog.show(this, "FOCUS", labels, current, index -> {
            Integer mode = modes.get(index);
            Float distance = distances.get(index);
            selectedAfMode = mode;
            selectedManualFocus = distance;
            if (mode == CaptureRequest.CONTROL_AF_MODE_OFF && distance != null) {
                previewController.setManualFocus(distance);
            } else {
                previewController.setAutoFocusMode(mode);
            }
            focusTile.setValue(labels.get(index));
        });
    }

    private void showIrisPicker() {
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
        SonySettingDialog.show(this, "LOOK", labels, 0, index -> {
            previewController.setTonemapMode(modes.get(index));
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

    private void bindProjectTiles() {
        SettingsButton resolution = controlRoot.findViewById(R.id.resolution_view);
        SettingsButton fps = controlRoot.findViewById(R.id.fps_view);
        if (resolution != null) resolution.setOnClickListener(v -> showResolutionPicker());
        if (fps != null) fps.setOnClickListener(v -> showFpsPicker(false));
    }

    private Range<Integer> chooseDefaultFpsRange(Camera2Capabilities caps) {
        if (caps == null || caps.fpsRanges.length == 0) return null;
        for (Range<Integer> range : caps.fpsRanges) {
            if (range.getLower() <= 30 && range.getUpper() >= 30) return range;
        }
        return caps.fpsRanges[0];
    }

    private Size chooseDefaultPreviewSize(Camera2Capabilities caps) {
        if (caps == null) return null;
        List<Size> sizes = caps.usefulPreviewSizes();
        if (sizes.isEmpty()) return null;
        for (Size size : sizes) {
            if (size.getWidth() == 1920 && size.getHeight() == 1080) return size;
        }
        return sizes.get(sizes.size() - 1);
    }

    private int manualIsoIndex(List<Integer> values) {
        int index = values.indexOf(manualIso);
        return index < 0 ? 0 : index;
    }

    private void selectLensOverlayCamera(Camera2LensDiscovery.LensCandidate lens) {
        selectLens(lens);
    }

    private void showProjectMenu() {
        List<String> options = Arrays.asList("PROJECT NAME", "RE-SCAN CAMERAS",
                "RESET CAMERA SETTINGS", "TOGGLE HISTOGRAM", "TOGGLE FRAME GUIDE");
        SonySettingDialog.show(this, "PROJECT", options, 0, index -> {
            if (index == 0) editProjectName();
            else if (index == 1) restartDiscovery();
            else if (index == 2) resetCurrentCameraSettings();
            else if (index == 3) toggleHistogram();
            else toggleFrameGuide();
        });
    }

    private void toggleHistogram() {
        if (finderOverlayViews == null || finderOverlayViews.histogram == null) return;
        finderOverlayViews.histogram.setVisibility(
                finderOverlayViews.histogram.getVisibility() == View.VISIBLE
                        ? View.INVISIBLE : View.VISIBLE);
    }

    private void toggleFrameGuide() {
        if (finderOverlayViews == null || finderOverlayViews.frame == null) return;
        finderOverlayViews.frame.setVisibility(
                finderOverlayViews.frame.getVisibility() == View.VISIBLE
                        ? View.INVISIBLE : View.VISIBLE);
    }

    private void editProjectName() {
        EditText input = new EditText(this);
        input.setSingleLine(true);
        input.setText(getProjectName());
        input.setSelection(input.getText().length());
        new AlertDialog.Builder(this)
                .setTitle("PROJECT NAME")
                .setView(input)
                .setNegativeButton(R.string.cinema_rec_2nd_button_cancel_txt, null)
                .setPositiveButton(R.string.cinema_rec_2nd_button_set_txt, (dialog, which) -> {
                    String name = input.getText().toString().trim();
                    if (!name.isEmpty()) {
                        getSharedPreferences(PREFS, MODE_PRIVATE).edit()
                                .putString(PREF_PROJECT_NAME, name).apply();
                        if (projectNameView != null) projectNameView.setText(name);
                    }
                }).show();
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
        manualExposureNs = capabilities.exposureTimeRange == null ? 16_666_667L
                : clampLong(16_666_667L, capabilities.exposureTimeRange.getLower(),
                        capabilities.exposureTimeRange.getUpper());
        selectedHighSpeedOption = null;
        selectedFpsRange = chooseDefaultFpsRange(capabilities);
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
        if (discovery != null) discovery.close();
        started = false;
        discovered.clear();
        lensBar.removeAllViews();
        if (lensOverlay != null) lensOverlay.setVisibility(View.GONE);
        selected = null;
        capabilities = null;
        startDiscovery();
    }

    private void captureViewfinderStill() {
        if (preview == null || !preview.isAvailable()) {
            toast("Preview is not ready");
            return;
        }
        Bitmap bitmap = preview.getBitmap();
        if (bitmap == null) {
            toast("Could not capture the current preview frame");
            return;
        }
        File pictures = getExternalFilesDir(Environment.DIRECTORY_PICTURES);
        File folder = new File(pictures, "CinemaPro");
        if (!folder.exists() && !folder.mkdirs()) {
            bitmap.recycle();
            toast("Could not create the capture folder");
            return;
        }
        File file = new File(folder, "CinemaPro-" + System.currentTimeMillis() + ".jpg");
        try (FileOutputStream output = new FileOutputStream(file)) {
            bitmap.compress(Bitmap.CompressFormat.JPEG, 95, output);
            toast("Still saved: " + file.getName());
        } catch (IOException e) {
            Log.e(TAG, "Still capture failed", e);
            toast("Still capture failed: " + e.getMessage());
        } finally {
            bitmap.recycle();
        }
    }

    private void onRecordButtonPressed() {
        if (recording) {
            videoRecorder.stop();
            return;
        }
        if (recordingStarting) {
            toast("Camera is preparing the recording session");
            return;
        }
        if (selected == null || preview == null || !preview.isAvailable()) {
            toast("Select a validated camera before recording");
            return;
        }
        if (checkSelfPermission(Manifest.permission.RECORD_AUDIO)
                != PackageManager.PERMISSION_GRANTED) {
            requestPermissions(new String[]{Manifest.permission.RECORD_AUDIO}, RECORD_PERMISSION);
            return;
        }
        startVideoRecording();
    }

    private void startVideoRecording() {
        if (selected == null || videoRecorder == null || recordingStarting || recording) return;
        recordingStarting = true;
        status.setText("PREPARING RECORDING · CAMERA ID " + selected.id);
        Size recordingSize = selectedPreviewSize;
        Range<Integer> recordingFps = selectedFpsRange;
        recordingFrameRate = recordingFps == null ? 30 : recordingFps.getUpper();
        boolean highSpeed = selectedHighSpeedOption != null;
        previewController.stopPreview(() -> videoRecorder.start(selected, preview,
                recordingSize, recordingFps, highSpeed,
                new Camera2VideoRecorder.Listener() {
            @Override public void onStarted(File output) {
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
                status.setText("RECORDING · " + output.getName());
            }

            @Override public void onStopped(File output) {
                recordingStarting = false;
                recording = false;
                uiHandler.removeCallbacks(timecodeRunnable);
                if (audioLevelWidget != null) audioLevelWidget.clearAudioLevel();
                recordButton.setImageResource(R.drawable.cine_rec_start_rec_button);
                status.setText("CLIP SAVED · " + output.getName());
                if (clipBillboardView != null) clipBillboardView.refreshClips();
                if (memoryView != null) memoryView.updateAvailableSpace();
                if (clipValueView != null) clipValueView.setText("02");
                startSelectedPreview();
            }

            @Override public void onAudioLevel(float normalized) {
                if (audioLevelWidget != null) audioLevelWidget.setAudioLevel(normalized);
            }
            @Override public void onError(String message) {
                recordingStarting = false;
                recording = false;
                uiHandler.removeCallbacks(timecodeRunnable);
                if (audioLevelWidget != null) audioLevelWidget.clearAudioLevel();
                recordButton.setImageResource(R.drawable.cine_rec_start_rec_button);
                status.setText("RECORDING ERROR");
                Log.e(TAG, message);
                toast(message);
                startSelectedPreview();
            }
        }));
    }

    private void toggleCompositionGrid() {
        if (finderOverlayViews == null || finderOverlayViews.grid == null) return;
        boolean show = finderOverlayViews.grid.getVisibility() != View.VISIBLE;
        finderOverlayViews.grid.setVisibility(show ? View.VISIBLE : View.INVISIBLE);
        if (finderOverlayViews.frame != null) {
            finderOverlayViews.frame.setVisibility(View.VISIBLE);
        }
        toast(show ? "GRID ON" : "GRID OFF");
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
        if (selected == null || preview == null || !preview.isAvailable()) return;
        previewController.start(selected, preview, new Camera2PreviewController.Listener() {
            @Override public void onStarted() {
                status.setText("PREVIEW ACTIVE · CAMERA ID " + selected.id);
            }
            @Override public void onError(String message) {
                Log.e(TAG, message);
                status.setText("PREVIEW ERROR · " + message);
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
            status.setText("CAMERA PERMISSION REQUIRED");
        } else if (requestCode == RECORD_PERMISSION && results.length > 0
                && results[0] == PackageManager.PERMISSION_GRANTED) {
            startVideoRecording();
        } else if (requestCode == RECORD_PERMISSION) {
            toast("Microphone permission is required for video recording");
        }
    }

    @Override protected void onResume() {
        super.onResume();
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
    }

    @Override protected void onPause() {
        uiHandler.removeCallbacks(timecodeRunnable);
        if (batteryReceiverRegistered) {
            try { unregisterReceiver(batteryReceiver); } catch (IllegalArgumentException ignored) {}
            batteryReceiverRegistered = false;
        }
        super.onPause();
    }

    @Override protected void onDestroy() {
        if (discovery != null) discovery.close();
        if (videoRecorder != null) videoRecorder.close();
        if (previewController != null) previewController.close();
        super.onDestroy();
    }
}
