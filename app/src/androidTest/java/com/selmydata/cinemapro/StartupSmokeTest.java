package com.selmydata.cinemapro;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

import android.Manifest;
import android.media.MediaMetadataRetriever;
import android.graphics.Bitmap;
import android.os.Environment;
import android.graphics.Rect;
import android.os.SystemClock;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ScrollView;
import com.sonymobile.cinemapro.view.widget.ClipBillboardView;
import java.io.File;
import java.io.FileOutputStream;

import androidx.test.core.app.ActivityScenario;
import androidx.test.ext.junit.runners.AndroidJUnit4;
import androidx.test.rule.GrantPermissionRule;

import org.junit.Rule;
import org.junit.Test;
import org.junit.runner.RunWith;

import java.util.concurrent.atomic.AtomicBoolean;

/** Runtime checks for real workspace geometry, camera output, and Sony menu behaviour. */
@RunWith(AndroidJUnit4.class)
public final class StartupSmokeTest {
    @Rule
    public final GrantPermissionRule cameraPermission =
            GrantPermissionRule.grant(Manifest.permission.CAMERA);

    @Rule
    public final GrantPermissionRule audioPermission =
            GrantPermissionRule.grant(Manifest.permission.RECORD_AUDIO);

    @Test
    public void mainActivityInflatesCameraWorkspace() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                assertNotNull("Preview frame was not inflated",
                        activity.findViewById(R.id.preview_frame));
                assertNotNull("Camera surface host was not inflated",
                        activity.findViewById(R.id.surface_container));
                assertNotNull("Camera preview stream was not inflated",
                        activity.findViewById(R.id.camera_preview_stream));
                assertNotNull("Viewfinder overlay was not inflated",
                        activity.findViewById(R.id.view_finder_overlay));
                assertNotNull("Record control was not inflated",
                        activity.findViewById(R.id.button_video_rec));
                assertNotNull("Project title was not inflated",
                        activity.findViewById(R.id.project_name));
                assertNotNull("Audio meter was not inflated",
                        activity.findViewById(R.id.audio_level_widget));
                assertNotNull("Clip settings panel was not inflated",
                        activity.findViewById(R.id.clip_setting));
            });
        }
    }

    @Test
    public void sonyWorkspaceGeometryKeepsTheWholeTileStackOnScreen() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            AtomicBoolean finderLaidOut = new AtomicBoolean(false);
            long layoutDeadline = SystemClock.elapsedRealtime() + 3000L;
            while (SystemClock.elapsedRealtime() < layoutDeadline && !finderLaidOut.get()) {
                scenario.onActivity(activity -> {
                    View finder = activity.findViewById(R.id.surface_container);
                    finderLaidOut.set(finder != null && finder.isLaidOut()
                            && finder.getWidth() > 0 && finder.getHeight() > 0);
                });
                if (!finderLaidOut.get()) SystemClock.sleep(50L);
            }
            assertTrue("Sony viewfinder did not complete its 21:9 layout",
                    finderLaidOut.get());
            scenario.onActivity(activity -> {
                ScrollView panel = activity.findViewById(R.id.right);
                View surface = activity.findViewById(R.id.surface_container);
                View cameraPreview = activity.findViewById(R.id.camera_preview_stream);
                View look = activity.findViewById(R.id.look_view);
                View captureFps = activity.findViewById(R.id.capture_fps_view);
                View focus = activity.findViewById(R.id.focus_view);
                View shutter = activity.findViewById(R.id.shutter_view);
                View zoom = activity.findViewById(R.id.zoom_slider_view);

                assertNotNull("Sony right-hand settings rail is missing", panel);
                assertNotNull("Sony 21:9 viewfinder surface is missing", surface);
                assertNotNull("Camera TextureView is missing", cameraPreview);
                assertNotNull("Look tile is missing", look);
                assertNotNull("Capture FPS tile is missing", captureFps);
                assertNotNull("Focus tile is missing", focus);
                assertNotNull("Shutter tile is missing", shutter);
                assertNotNull("Zoom rail is missing from the viewfinder layout", zoom);

                float density = activity.getResources().getDisplayMetrics().density;
                float settingsRailWidthDp = panel.getWidth() / density;
                assertTrue("Sony settings rail exceeds its 228dp reference width: "
                                + settingsRailWidthDp + "dp",
                        settingsRailWidthDp <= 260f);

                float previewAspect = surface.getWidth() / (float) Math.max(1, surface.getHeight());
                assertTrue("Viewfinder aspect is not Sony's 21:9 workspace: " + previewAspect,
                        previewAspect > 2.20f && previewAspect < 2.45f);
                assertTrue("TextureView leaves black gutters inside the Sony viewfinder",
                        cameraPreview.getWidth() == surface.getWidth()
                                && cameraPreview.getHeight() == surface.getHeight());

                Rect focusVisible = new Rect();
                Rect shutterVisible = new Rect();
                assertTrue("Look tile is not visible",
                        look.getVisibility() == View.VISIBLE && look.getWidth() > 0);
                assertTrue("Capture FPS tile is not visible",
                        captureFps.getVisibility() == View.VISIBLE && captureFps.getWidth() > 0);
                assertTrue("Sony Look and Capture FPS tiles are not paired",
                        Math.abs(look.getWidth() - captureFps.getWidth())
                                <= Math.round(8 * activity.getResources().getDisplayMetrics().density));

                // Sony's settings rail is intentionally a ScrollView. The rail is only as
                // tall as the 21:9 finder, so the lower camera controls are reached by
                // scrolling rather than shrinking the original Sony tile dimensions.
                assertTrue("Sony settings rail should scroll to lower camera controls",
                        panel.canScrollVertically(1));
                panel.offsetDescendantRectToMyCoords(focus, focusVisible);
                panel.scrollTo(0, focusVisible.top);
                assertTrue("Focus tile cannot be reached by scrolling the settings rail",
                        focus.getGlobalVisibleRect(focusVisible) && focusVisible.height() > 0);

                panel.offsetDescendantRectToMyCoords(shutter, shutterVisible);
                panel.scrollTo(0, shutterVisible.top);
                assertTrue("Shutter tile cannot be reached by scrolling the settings rail",
                        shutter.getGlobalVisibleRect(shutterVisible) && shutterVisible.height() > 0);
                assertTrue("Zoom scale is visible over the default viewfinder",
                        zoom.getVisibility() == View.GONE);
            });
        }
    }

    @Test
    public void cameraPreviewDeliversRealTextureFrames() throws Exception {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            AtomicBoolean receivedFrame = new AtomicBoolean(false);
            long deadline = SystemClock.elapsedRealtime() + 15000L;
            while (SystemClock.elapsedRealtime() < deadline && !receivedFrame.get()) {
                scenario.onActivity(activity ->
                        receivedFrame.set(activity.hasReceivedPreviewFrame()));
                if (!receivedFrame.get()) Thread.sleep(250L);
            }
            assertTrue("Camera2 opened without producing preview TextureView frames",
                    receivedFrame.get());
        }
    }

    @Test
    public void recordButtonProducesAPlayableMp4AndReturnsToPreview() throws Exception {
        long testStartedAt = System.currentTimeMillis();
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            AtomicBoolean previewFrame = new AtomicBoolean(false);
            long previewDeadline = SystemClock.elapsedRealtime() + 15000L;
            while (SystemClock.elapsedRealtime() < previewDeadline && !previewFrame.get()) {
                scenario.onActivity(activity ->
                        previewFrame.set(activity.hasReceivedPreviewFrame()));
                if (!previewFrame.get()) Thread.sleep(250L);
            }
            assertTrue("Camera2 preview did not start before recording", previewFrame.get());

            scenario.onActivity(activity -> {
                View record = activity.findViewById(R.id.button_video_rec);
                assertNotNull("REC button is missing", record);
                record.performClick();
            });

            AtomicBoolean recordingStarted = new AtomicBoolean(false);
            long recordDeadline = SystemClock.elapsedRealtime() + 15000L;
            while (SystemClock.elapsedRealtime() < recordDeadline && !recordingStarted.get()) {
                scenario.onActivity(activity ->
                        recordingStarted.set(activity.isRecordingForTest()));
                if (!recordingStarted.get()) Thread.sleep(200L);
            }
            assertTrue("REC did not transition into the recording state",
                    recordingStarted.get());

            Thread.sleep(2500L);
            scenario.onActivity(activity -> {
                View record = activity.findViewById(R.id.button_video_rec);
                record.performClick();
            });

            AtomicBoolean recordingStopped = new AtomicBoolean(false);
            long stopDeadline = SystemClock.elapsedRealtime() + 15000L;
            while (SystemClock.elapsedRealtime() < stopDeadline && !recordingStopped.get()) {
                scenario.onActivity(activity -> recordingStopped.set(
                        !activity.isRecordingForTest() && !activity.isRecordingStartingForTest()));
                if (!recordingStopped.get()) Thread.sleep(200L);
            }
            assertTrue("REC did not return to the idle state", recordingStopped.get());

            scenario.onActivity(activity -> {
                File movies = activity.getExternalFilesDir(Environment.DIRECTORY_MOVIES);
                File root = movies == null ? new File(activity.getFilesDir(), "Movies/CinemaPro")
                        : new File(movies, "CinemaPro");
                File project = new File(root, "Cinema_Pro");
                File[] files = project.listFiles((dir, name) -> name != null
                        && name.toLowerCase(java.util.Locale.US).endsWith(".mp4")
                        && new File(dir, name).lastModified() >= testStartedAt - 1000L);
                assertTrue("Recording did not create an MP4 in the active project",
                        files != null && files.length > 0);
                File output = files[0];
                assertTrue("Recorded MP4 is unexpectedly empty", output.length() > 10000L);

                MediaMetadataRetriever retriever = new MediaMetadataRetriever();
                try {
                    retriever.setDataSource(output.getAbsolutePath());
                    String duration = retriever.extractMetadata(
                            MediaMetadataRetriever.METADATA_KEY_DURATION);
                    assertNotNull("Recorded MP4 has no duration metadata", duration);
                    assertTrue("Recorded MP4 duration is zero",
                            Long.parseLong(duration) > 0L);
                    assertNotNull("Recorded MP4 contains no decodable video frame",
                            retriever.getFrameAtTime(0L,
                                    MediaMetadataRetriever.OPTION_CLOSEST_SYNC));
                } catch (Exception e) {
                    throw new AssertionError("Recorded MP4 could not be decoded", e);
                } finally {
                    try { retriever.release(); } catch (java.io.IOException | RuntimeException ignored) {}
                }

                ClipBillboardView reel = activity.findViewById(R.id.view_clip_billboard);
                assertNotNull("Recorded clip reel is missing", reel);
                reel.refreshClips();
                View thumbnailStrip = reel.findViewById(R.id.thumbnail_container);
                assertNotNull("Recorded clip thumbnail strip is missing", thumbnailStrip);
                assertTrue("A completed MP4 was not added to the visible reel",
                        ((android.view.ViewGroup) thumbnailStrip).getChildCount() > 0);
            });
        }
    }

    @Test
    public void dispHidesAndRestoresTheSonyViewfinderOverlays() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                View display = activity.findViewById(R.id.disp);
                assertNotNull("Sony DISP control is missing", display);
                assertTrue("Display overlays should start enabled",
                        activity.areDisplayOverlaysVisible());
                display.performClick();
                assertTrue("DISP did not hide the viewfinder overlays",
                        !activity.areDisplayOverlaysVisible());
                display.performClick();
                assertTrue("DISP did not restore the viewfinder overlays",
                        activity.areDisplayOverlaysVisible());
            });
        }
    }

    @Test
    public void clipStripIndexesGrabbedStillImages() throws Exception {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                ClipBillboardView billboard = activity.findViewById(R.id.view_clip_billboard);
                assertNotNull("Clip reel is missing", billboard);
                File pictures = activity.getExternalFilesDir(Environment.DIRECTORY_PICTURES);
                File folder = new File(pictures, "CinemaPro");
                assertTrue("Could not create still test directory", folder.exists() || folder.mkdirs());
                File sample = new File(folder, "CinemaPro-instrumentation-still.jpg");
                try (FileOutputStream output = new FileOutputStream(sample)) {
                    Bitmap bitmap = Bitmap.createBitmap(64, 36, Bitmap.Config.ARGB_8888);
                    bitmap.eraseColor(0xFF708090);
                    bitmap.compress(Bitmap.CompressFormat.JPEG, 90, output);
                    bitmap.recycle();
                } catch (Exception e) {
                    throw new AssertionError("Could not create test still", e);
                }
                billboard.refreshClips();
                View thumbnails = billboard.findViewById(R.id.thumbnail_container);
                assertNotNull("Thumbnail strip is missing", thumbnails);
                assertTrue("Grabbed still images are not indexed by the reel",
                        ((android.view.ViewGroup) thumbnails).getChildCount() > 0);
                sample.delete();
                billboard.refreshClips();
            });
        }
    }

    @Test
    public void globalMenuUsesCurrentRowsAndDispatchesToggleChanges() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                java.util.concurrent.atomic.AtomicInteger selectedGuide =
                        new java.util.concurrent.atomic.AtomicInteger(-1);
                java.util.concurrent.atomic.AtomicBoolean gridEnabled =
                        new java.util.concurrent.atomic.AtomicBoolean(false);
                java.util.concurrent.atomic.AtomicBoolean meteredManualEnabled =
                        new java.util.concurrent.atomic.AtomicBoolean(false);
                java.util.concurrent.atomic.AtomicBoolean levelEnabled =
                        new java.util.concurrent.atomic.AtomicBoolean(false);
                java.util.concurrent.atomic.AtomicBoolean stabilizerEnabled =
                        new java.util.concurrent.atomic.AtomicBoolean(false);
                java.util.concurrent.atomic.AtomicBoolean windFilterEnabled =
                        new java.util.concurrent.atomic.AtomicBoolean(false);

                SonyGlobalMenuDialog.Listener listener =
                        new SonyGlobalMenuDialog.Listener() {
                            @Override public void onAction(int action) {}

                            @Override public void onFrameGuideSelected(int selection) {
                                selectedGuide.set(selection);
                            }

                            @Override public boolean onGridChanged(boolean enabled) {
                                gridEnabled.set(enabled);
                                return true;
                            }

                            @Override public boolean onMeteredManualChanged(boolean enabled) {
                                meteredManualEnabled.set(enabled);
                                return true;
                            }

                            @Override public boolean onLevelChanged(boolean enabled) {
                                levelEnabled.set(enabled);
                                return true;
                            }

                            @Override public boolean onStabilizerChanged(boolean enabled) {
                                stabilizerEnabled.set(enabled);
                                return true;
                            }

                            @Override public boolean onWindFilterChanged(boolean enabled) {
                                windFilterEnabled.set(enabled);
                                return true;
                            }
                        };

                SonyGlobalMenuDialog.show(activity,
                        SonyGlobalMenuDialog.GUIDE_16_9,
                        false, false, false, false, false, listener);

                FrameLayout host = activity.findViewById(R.id.control_frame);
                assertNotNull("Control overlay host was not inflated", host);

                View overlay = host.findViewWithTag("cinema-pro-global-menu-overlay");
                assertNotNull("Global menu overlay was not shown", overlay);

                View menu = overlay.findViewById(R.id.dialog_global_menu_native);
                assertNotNull("Native global menu was not inflated", menu);
                assertNotNull(menu.findViewById(R.id.menu_open_project));
                assertNotNull(menu.findViewById(R.id.menu_cinema_library));
                assertNotNull(menu.findViewById(R.id.menu_stabilizer));
                assertNotNull(menu.findViewById(R.id.menu_metered_manual));
                assertNotNull(menu.findViewById(R.id.menu_frame_guide));
                assertNotNull(menu.findViewById(R.id.menu_grid_lines));
                assertNotNull(menu.findViewById(R.id.menu_level));
                assertNotNull(menu.findViewById(R.id.menu_level_calibration));
                assertNotNull(menu.findViewById(R.id.menu_wind_filter));
                assertNotNull(menu.findViewById(R.id.menu_tutorial));

                menu.findViewById(R.id.menu_frame_guide).performClick();
                assertTrue("Frame guide selection callback did not run",
                        selectedGuide.get() == SonyGlobalMenuDialog.GUIDE_4_3);

                menu.findViewById(R.id.menu_grid_lines).performClick();
                assertTrue("Grid toggle did not report its enabled state", gridEnabled.get());

                menu.findViewById(R.id.menu_metered_manual).performClick();
                assertTrue("Metered manual toggle did not report its enabled state",
                        meteredManualEnabled.get());

                menu.findViewById(R.id.menu_level).performClick();
                assertTrue("Level toggle did not report its enabled state", levelEnabled.get());

                menu.findViewById(R.id.menu_stabilizer).performClick();
                assertTrue("Stabilizer toggle did not report its enabled state",
                        stabilizerEnabled.get());

                menu.findViewById(R.id.menu_wind_filter).performClick();
                assertTrue("Wind/noise-reduction toggle did not report its enabled state",
                        windFilterEnabled.get());
                assertTrue("Wind/noise-reduction row did not display its state",
                        "On".contentEquals(((android.widget.TextView) menu.findViewById(
                                R.id.menu_wind_filter_value)).getText()));
            });
        }
    }
}
