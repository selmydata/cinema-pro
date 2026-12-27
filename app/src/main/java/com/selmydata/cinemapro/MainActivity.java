package com.selmydata.cinemapro;

import android.Manifest;
import android.app.Activity;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.SurfaceTexture;
import android.os.Bundle;
import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TableLayout;
import android.widget.TableRow;
import android.widget.TextView;
import android.widget.Toast;

import com.sonymobile.cinemapro.view.widget.SettingsButton;

import java.util.ArrayList;
import java.util.List;

public final class MainActivity extends Activity {
    private static final String TAG = "CinemaProCamera2";
    private static final int CAMERA_PERMISSION = 41;
    private static final int[] SETTING_LAYOUTS = {
            R.layout.view_settings_look,
            R.layout.view_settings_capture_fps,
            R.layout.view_settings_lens,
            R.layout.view_settings_iris,
            R.layout.view_settings_wb,
            R.layout.view_settings_iso,
            R.layout.view_settings_focus,
            R.layout.view_settings_shutter
    };

    private TextureView preview;
    private TextView status;
    private TextView selectedText;
    private TextView probeSummary;
    private TextView overlayStatus;
    private LinearLayout lensBar;
    private View lensOverlay;
    private SettingsButton lensTile;
    private Camera2LensDiscovery discovery;
    private Camera2PreviewController previewController;
    private Camera2LensDiscovery.LensCandidate selected;
    private final List<Camera2LensDiscovery.LensCandidate> discovered = new ArrayList<>();
    private boolean started;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_LAYOUT_STABLE);

        // Use Sony's recovered activity and fragment layouts as the real UI
        // hierarchy. Only the Sony service/state-machine Activity is replaced.
        setContentView(R.layout.activity_cinema_pro_main);
        LayoutInflater inflater = LayoutInflater.from(this);

        FrameLayout previewFrame = findViewById(R.id.preview_frame);
        FrameLayout recordControlFrame = findViewById(R.id.record_control_frame);
        FrameLayout controlFrame = findViewById(R.id.control_frame);

        View viewFinder = inflater.inflate(R.layout.fragment_view_finder, previewFrame, false);
        previewFrame.addView(viewFinder);
        View control = inflater.inflate(R.layout.fragment_control, controlFrame, false);
        controlFrame.addView(control);
        View recordControl = inflater.inflate(R.layout.fragment_record_control, recordControlFrame, false);
        recordControlFrame.addView(recordControl);

        FrameLayout surfaceContainer = viewFinder.findViewById(R.id.surface_container);
        preview = new TextureView(this);
        preview.setId(R.id.camera_preview);
        surfaceContainer.addView(preview, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        FrameLayout viewFinderOverlay = viewFinder.findViewById(R.id.view_finder_overlay);
        status = new TextView(this);
        status.setText("CAMERA2 INITIALIZING");
        status.setTextColor(Color.WHITE);
        status.setTextSize(10f);
        status.setTypeface(android.graphics.Typeface.create("sans-serif-medium", 0));
        status.setPadding(dp(8), dp(5), dp(8), dp(5));
        status.setBackgroundColor(0x88000000);
        FrameLayout.LayoutParams statusParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.TOP | Gravity.START);
        statusParams.setMargins(dp(8), dp(8), 0, 0);
        viewFinderOverlay.addView(status, statusParams);

        selectedText = new TextView(this);
        selectedText.setText("LENS —");
        selectedText.setTextColor(Color.WHITE);
        selectedText.setTextSize(10f);
        selectedText.setPadding(dp(8), dp(5), dp(8), dp(5));
        selectedText.setBackgroundColor(0x88000000);
        FrameLayout.LayoutParams selectedParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.BOTTOM | Gravity.START);
        selectedParams.setMargins(dp(8), 0, 0, dp(8));
        viewFinderOverlay.addView(selectedText, selectedParams);

        lensOverlay = createLensOverlay();
        FrameLayout.LayoutParams overlayParams = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(94), Gravity.CENTER);
        viewFinderOverlay.addView(lensOverlay, overlayParams);
        lensOverlay.setVisibility(View.GONE);

        addOriginalSettingTiles(control);
        lensTile = control.findViewById(R.id.lens_view);
        lensTile.setOnClickListener(v -> toggleLensOverlay());

        SettingsButton resolution = control.findViewById(R.id.resolution_view);
        SettingsButton fps = control.findViewById(R.id.fps_view);
        View[] otherSettings = {
                control.findViewById(R.id.look_view),
                control.findViewById(R.id.iris_view),
                control.findViewById(R.id.wb_view),
                control.findViewById(R.id.iso_view),
                control.findViewById(R.id.focus_view),
                control.findViewById(R.id.shutter_view),
                resolution, fps
        };
        for (View tile : otherSettings) {
            tile.setOnClickListener(v -> Toast.makeText(this,
                    "This setting is not connected to Camera2 yet", Toast.LENGTH_SHORT).show());
        }

        ImageView recordButton = recordControl.findViewById(R.id.button_video_rec);
        recordButton.setOnClickListener(v -> Toast.makeText(this,
                "Recording pipeline is not connected yet", Toast.LENGTH_SHORT).show());
        View menu = control.findViewById(R.id.global_menu);
        if (menu != null) menu.setOnClickListener(v -> Toast.makeText(this,
                "Project and system menu is not connected yet", Toast.LENGTH_SHORT).show());
        View grab = control.findViewById(R.id.grab);
        if (grab != null) grab.setOnClickListener(v -> Toast.makeText(this,
                "Screen grab is not connected yet", Toast.LENGTH_SHORT).show());

        TextView projectName = control.findViewById(R.id.project_name);
        if (projectName != null) projectName.setText("Cinema Pro");
        TextView clipValue = control.findViewById(R.id.clip_value);
        if (clipValue != null) clipValue.setText("01");

        probeSummary = new TextView(this);
        probeSummary.setTextColor(0xFFCCCCCC);
        probeSummary.setTextSize(9f);
        probeSummary.setText("CAMERA SCAN");
        View bottomInfo = control.findViewById(R.id.bottom);
        if (bottomInfo instanceof HorizontalScrollView) {
            // Keep Sony's original information strip untouched; probe state
            // remains in the viewfinder status label.
        }

        previewController = new Camera2PreviewController(this);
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

    private void addOriginalSettingTiles(View control) {
        TableLayout table = control.findViewById(R.id.clip_setting);
        if (table == null) throw new IllegalStateException("Sony clip settings table missing");

        int tileHeight = getResources().getDimensionPixelSize(
                R.dimen.cinema_pro_setting_frame_clip_setting_height_density_no_larger_than_420);
        int divider = getResources().getDimensionPixelSize(R.dimen.cinema_pro_setting_frame_divider_width);
        TableRow row = null;
        for (int i = 0; i < SETTING_LAYOUTS.length; i++) {
            if (i % 2 == 0) row = new TableRow(this);
            View tile = LayoutInflater.from(this).inflate(SETTING_LAYOUTS[i], table, false);
            TableRow.LayoutParams params = new TableRow.LayoutParams(0, tileHeight);
            params.weight = 1f;
            params.topMargin = divider;
            if (i % 2 != 0) params.setMarginStart(divider);
            tile.setLayoutParams(params);
            row.addView(tile);
            if (i % 2 == 1 || i == SETTING_LAYOUTS.length - 1) {
                table.addView(row, new TableLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            }
        }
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
        lensBar.setOrientation(LinearLayout.HORIZONTAL);
        scroll.addView(lensBar, new HorizontalScrollView.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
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
                status.setText("TESTING STREAM ID " + id);
            }
            @Override public void onProbeResult(String id, String message,
                                                Camera2LensDiscovery.LensCandidate candidate) {
                Log.i(TAG, "id=" + id + " accepted=" + (candidate != null) + " " + message);
                if (candidate != null) {
                    discovered.add(candidate);
                    addLens(candidate);
                }
            }
            @Override public void onFinished(List<Camera2LensDiscovery.LensCandidate> lenses) {
                status.setText(lenses.size() + " STREAM-VALIDATED CAMERA ROUTES");
                overlayStatus.setText(lenses.size() + " VALIDATED CAMERAS · TAP TO SELECT");
                if (lenses.isEmpty()) {
                    selectedText.setText("NO VALIDATED CAMERA");
                    lensTile.setValue("Unavailable");
                } else {
                    selectLens(lenses.get(0));
                }
            }
        });
        discovery.start();
    }

    private void addLens(Camera2LensDiscovery.LensCandidate lens) {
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
            if (discovered.isEmpty()) {
                overlayStatus.setText("NO STREAM-VALIDATED CAMERA ROUTES YET");
            }
        }
    }

    private void selectLens(Camera2LensDiscovery.LensCandidate lens) {
        selected = lens;
        selectedText.setText("ID " + lens.id + " · " + lens.width + "×" + lens.height
                + " · " + lens.routeLabel());
        lensTile.setValue("ID " + lens.id);
        lensOverlay.setVisibility(View.GONE);
        startSelectedPreview();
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

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    @Override public void onRequestPermissionsResult(
            int requestCode, String[] permissions, int[] results) {
        super.onRequestPermissionsResult(requestCode, permissions, results);
        if (requestCode == CAMERA_PERMISSION && results.length > 0
                && results[0] == PackageManager.PERMISSION_GRANTED) {
            startDiscovery();
        } else if (requestCode == CAMERA_PERMISSION) {
            status.setText("CAMERA PERMISSION REQUIRED");
        }
    }

    @Override protected void onDestroy() {
        if (discovery != null) discovery.close();
        if (previewController != null) previewController.close();
        super.onDestroy();
    }
}
