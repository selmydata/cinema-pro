package com.selmydata.cinemapro;

import android.Manifest;
import android.app.Activity;
import android.content.pm.PackageManager;
import android.graphics.Color;
import android.graphics.SurfaceTexture;
import android.os.Bundle;
import android.util.Log;
import android.view.TextureView;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.sonymobile.cinemapro.view.widget.SettingsButton;

import java.util.ArrayList;
import java.util.List;

public final class MainActivity extends Activity {
    private static final String TAG = "CinemaProCamera2";
    private static final int CAMERA_PERMISSION = 41;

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

        setContentView(R.layout.cinema_pro_screen);
        preview = findViewById(R.id.camera_preview);
        status = findViewById(R.id.status_text);
        selectedText = findViewById(R.id.selected_lens_text);
        probeSummary = findViewById(R.id.probe_summary);
        overlayStatus = findViewById(R.id.lens_overlay_status);
        lensBar = findViewById(R.id.lens_container);
        lensOverlay = findViewById(R.id.lens_selection_overlay);
        lensTile = findViewById(R.id.lens_view);
        previewController = new Camera2PreviewController(this);

        preview.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() {
            @Override public void onSurfaceTextureAvailable(SurfaceTexture texture, int w, int h) {
                startSelectedPreview();
            }
            @Override public void onSurfaceTextureSizeChanged(SurfaceTexture texture, int w, int h) {}
            @Override public boolean onSurfaceTextureDestroyed(SurfaceTexture texture) { return true; }
            @Override public void onSurfaceTextureUpdated(SurfaceTexture texture) {}
        });

        lensTile.setOnClickListener(v -> toggleLensOverlay());
        findViewById(R.id.record_button).setOnClickListener(v ->
                Toast.makeText(this, "Recording pipeline is not connected yet", Toast.LENGTH_SHORT).show());
        findViewById(R.id.global_menu).setOnClickListener(v ->
                Toast.makeText(this, "Project and system menu is not connected yet", Toast.LENGTH_SHORT).show());

        View[] unimplementedTiles = {
                findViewById(R.id.look_view), findViewById(R.id.iris_view),
                findViewById(R.id.wb_view), findViewById(R.id.iso_view),
                findViewById(R.id.focus_view), findViewById(R.id.shutter_view),
                findViewById(R.id.resolution_view), findViewById(R.id.fps_view)
        };
        for (View tile : unimplementedTiles) {
            tile.setOnClickListener(v ->
                    Toast.makeText(this, "This setting is not connected to Camera2 yet", Toast.LENGTH_SHORT).show());
        }

        if (checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) {
            startDiscovery();
        } else {
            requestPermissions(new String[]{Manifest.permission.CAMERA}, CAMERA_PERMISSION);
        }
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
                    probeSummary.setText(discovered.size() + " VALIDATED");
                }
            }
            @Override public void onFinished(List<Camera2LensDiscovery.LensCandidate> lenses) {
                status.setText(lenses.size() + " STREAM-VALIDATED CAMERA ROUTES");
                overlayStatus.setText(lenses.size() + " STREAM-VALIDATED CAMERAS · TAP TO SELECT");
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
        item.setGravity(android.view.Gravity.CENTER);
        item.setMinWidth(dp(78));
        item.setMinHeight(dp(48));
        item.setPadding(dp(12), 0, dp(12), 0);
        item.setText("ID " + lens.id + (lens.physical ? "\nPHYSICAL" : "\nCAMERA"));
        item.setTextColor(Color.WHITE);
        item.setTextSize(10f);
        item.setTypeface(android.graphics.Typeface.create("sans-serif-medium", 0));
        item.setBackgroundResource(R.drawable.button_background_color);
        item.setClickable(true);
        item.setFocusable(true);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, dp(48));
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
