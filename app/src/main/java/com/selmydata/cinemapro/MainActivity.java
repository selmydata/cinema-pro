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
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.util.List;

public final class MainActivity extends Activity {
    private static final String TAG = "CinemaProCamera2";
    private static final int CAMERA_PERMISSION = 41;

    private TextureView preview;
    private TextView status;
    private TextView selectedText;
    private LinearLayout lensBar;
    private Camera2LensDiscovery discovery;
    private Camera2PreviewController previewController;
    private Camera2LensDiscovery.LensCandidate selected;
    private boolean started;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                        | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_LAYOUT_STABLE);
        setContentView(R.layout.activity_main);
        preview = findViewById(R.id.camera_preview);
        status = findViewById(R.id.status_text);
        selectedText = findViewById(R.id.selected_lens_text);
        lensBar = findViewById(R.id.lens_container);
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

    private void startDiscovery() {
        if (started) return;
        started = true;
        status.setText("PROBING CAMERA ID 2–15");
        discovery = new Camera2LensDiscovery(this, new Camera2LensDiscovery.Listener() {
            @Override public void onProbeStarted(String id) {
                status.setText("TESTING STREAM ID " + id);
            }
            @Override public void onProbeResult(String id, String message,
                                                Camera2LensDiscovery.LensCandidate candidate) {
                Log.i(TAG, "id=" + id + " accepted=" + (candidate != null) + " " + message);
                if (candidate != null) addLens(candidate);
                else if (!"—".equals(id)) selectedText.setText("ID " + id + " · " + message);
            }
            @Override public void onFinished(List<Camera2LensDiscovery.LensCandidate> lenses) {
                status.setText(lenses.size() + " / 14 STREAM PROBES PASSED");
                if (lenses.isEmpty()) {
                    selectedText.setText("No ID from 2–15 delivered a validation frame.");
                } else {
                    selectLens(lenses.get(0));
                }
            }
        });
        discovery.start();
    }

    private void addLens(Camera2LensDiscovery.LensCandidate lens) {
        Button button = new Button(this);
        button.setAllCaps(false);
        button.setText("ID " + lens.id + (lens.physical ? " · PHYSICAL" : ""));
        button.setTextColor(Color.WHITE);
        button.setTextSize(11f);
        button.setMinWidth(dp(76));
        button.setOnClickListener(v -> selectLens(lens));
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-2, dp(42));
        params.setMargins(dp(4), 0, dp(4), 0);
        lensBar.addView(button, params);
    }

    private void selectLens(Camera2LensDiscovery.LensCandidate lens) {
        selected = lens;
        selectedText.setText("ID " + lens.id + " · " + lens.width + "×" + lens.height
                + " frame · " + lens.routeLabel());
        startSelectedPreview();
    }

    private void startSelectedPreview() {
        if (selected == null || preview == null || !preview.isAvailable()) return;
        previewController.start(selected, preview, new Camera2PreviewController.Listener() {
            @Override public void onStarted() {
                status.setText("CAMERA2 PREVIEW ACTIVE · ID " + selected.id);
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
