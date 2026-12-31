package com.selmydata.cinemapro;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

import android.Manifest;
import android.app.Instrumentation;
import android.content.ContentValues;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.os.Environment;
import android.os.SystemClock;
import android.net.Uri;
import android.provider.MediaStore;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;

import androidx.test.core.app.ActivityScenario;
import androidx.test.ext.junit.runners.AndroidJUnit4;
import androidx.test.rule.GrantPermissionRule;
import androidx.test.platform.app.InstrumentationRegistry;

import com.sonymobile.cinemapro.view.widget.ClipBillboardView;

import org.junit.Rule;
import org.junit.Test;
import org.junit.runner.RunWith;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Exercises the visible Sony-style workspace controls and saves a separate
 * full-device screenshot for each opened control and each selectable option.
 *
 * Screenshots are written under the target app's private files directory.
 * Before instrumentation exits and Android removes its test-installed packages,
 * the collector exports a tar archive to shared storage for the CI runner.
 */
@RunWith(AndroidJUnit4.class)
public final class UiInteractionScreenshotTest {
    @Rule
    public final GrantPermissionRule cameraPermission =
            GrantPermissionRule.grant(Manifest.permission.CAMERA);

    @Rule
    public final GrantPermissionRule audioPermission =
            GrantPermissionRule.grant(Manifest.permission.RECORD_AUDIO);

    @Test
    public void exerciseClickableOptionsAndCaptureEachState() throws Exception {
        Instrumentation instrumentation = InstrumentationRegistry.getInstrumentation();
        ShotCollector shots = new ShotCollector(instrumentation);
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            waitForPreview(scenario);
            shots.capture("workspace-initial");

            // Main viewfinder actions.
            clickMainControl(scenario, R.id.disp, "display-overlays-hidden", shots);
            clickMainControl(scenario, R.id.disp, "display-overlays-restored", shots);
            clickMainControl(scenario, R.id.grab, "grab-still", shots);

            // Exercise recording start and stop as separate visible states. The
            // dedicated recording test independently validates the resulting MP4.
            AtomicBoolean recordStarted = new AtomicBoolean(false);
            scenario.onActivity(activity -> {
                View record = activity.findViewById(R.id.button_video_rec);
                assertNotNull("REC control is missing", record);
                assertTrue("REC control is not clickable", record.performClick());
            });
            waitForRecording(scenario, true, 15000L);
            scenario.onActivity(activity -> recordStarted.set(activity.isRecordingForTest()));
            assertTrue("REC click did not start recording", recordStarted.get());
            shots.capture("recording-active");
            SystemClock.sleep(1200L);
            scenario.onActivity(activity -> {
                View record = activity.findViewById(R.id.button_video_rec);
                assertNotNull(record);
                assertTrue("REC stop control is not clickable", record.performClick());
            });
            waitForRecording(scenario, false, 15000L);
            shots.capture("recording-stopped");

            // Every standard Sony wheel selector: open it, capture it, then
            // select every advertised option and capture the resulting state.
            int[] wheelTiles = {
                    R.id.resolution_view,
                    R.id.fps_view,
                    R.id.look_view,
                    R.id.capture_fps_view,
                    R.id.lens_view,
                    R.id.iris_view,
                    R.id.iso_view,
                    R.id.shutter_view
            };
            String[] wheelNames = {
                    "resolution", "project-fps", "look", "capture-fps",
                    "lens", "iris", "iso", "shutter"
            };
            for (int i = 0; i < wheelTiles.length; i++) {
                exerciseWheelPicker(scenario, wheelTiles[i], wheelNames[i], shots);
            }
            exerciseLensDetails(scenario, shots);

            exerciseWhiteBalance(scenario, shots);
            exerciseFocus(scenario, shots);
            exerciseAudioSettings(scenario, instrumentation, shots);
            exerciseProjectName(scenario, instrumentation, shots);
            exerciseGlobalMenu(scenario, instrumentation, shots);
            exerciseClipReel(scenario, instrumentation, shots);
        } finally {
            shots.finish();
        }
    }

    private static void waitForPreview(ActivityScenario<MainActivity> scenario) throws Exception {
        long deadline = SystemClock.elapsedRealtime() + 15000L;
        AtomicBoolean received = new AtomicBoolean(false);
        while (SystemClock.elapsedRealtime() < deadline && !received.get()) {
            scenario.onActivity(activity -> received.set(activity.hasReceivedPreviewFrame()));
            if (!received.get()) Thread.sleep(200L);
        }
        assertTrue("Camera2 did not deliver a frame for interaction screenshots",
                received.get());
    }

    private static void waitForRecording(ActivityScenario<MainActivity> scenario,
                                         boolean desired, long timeoutMs) throws Exception {
        long deadline = SystemClock.elapsedRealtime() + timeoutMs;
        AtomicBoolean state = new AtomicBoolean(!desired);
        while (SystemClock.elapsedRealtime() < deadline && state.get() != desired) {
            scenario.onActivity(activity -> state.set(activity.isRecordingForTest()));
            if (state.get() != desired) Thread.sleep(150L);
        }
        assertTrue("Recording state did not become " + desired, state.get() == desired);
        SystemClock.sleep(250L);
    }

    private static void clickMainControl(ActivityScenario<MainActivity> scenario,
                                         int id, String name, ShotCollector shots)
            throws Exception {
        AtomicBoolean clicked = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View view = activity.findViewById(id);
            if (view != null && view.isEnabled() && view.isClickable()) {
                clicked.set(view.performClick());
            }
        });
        if (!clicked.get()) {
            shots.note("SKIP " + name + " (missing, disabled, or not clickable)");
            return;
        }
        shots.capture(name);
    }

    private static void exerciseWheelPicker(ActivityScenario<MainActivity> scenario,
                                            int tileId, String name, ShotCollector shots)
            throws Exception {
        AtomicBoolean opened = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View tile = activity.findViewById(tileId);
            ScrollView rail = activity.findViewById(R.id.right);
            if (tile == null || rail == null || !tile.isEnabled() || !tile.isClickable()) return;
            android.graphics.Rect rect = new android.graphics.Rect();
            rail.offsetDescendantRectToMyCoords(tile, rect);
            rail.scrollTo(0, Math.max(0, rect.top));
            opened.set(tile.performClick());
        });
        SystemClock.sleep(180L);

        AtomicInteger optionCount = new AtomicInteger(0);
        AtomicBoolean hasWheel = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View overlay = settingOverlay(activity);
            if (overlay == null) return;
            View content = overlay.findViewById(R.id.custom_content);
            ScrollView picker = content == null ? null : firstScrollView(content);
            if (picker == null || picker.getChildCount() == 0) return;
            View child = picker.getChildAt(0);
            if (!(child instanceof ViewGroup)) return;
            optionCount.set(((ViewGroup) child).getChildCount());
            hasWheel.set(optionCount.get() > 0);
        });

        if (!opened.get() || !hasWheel.get()) {
            shots.note("SKIP " + name + " (not exposed as an enabled wheel picker)");
            return;
        }

        shots.capture(name + "-picker-open");
        for (int index = 0; index < optionCount.get(); index++) {
            final int optionIndex = index;
            AtomicBoolean selected = new AtomicBoolean(false);
            scenario.onActivity(activity -> {
                View overlay = settingOverlay(activity);
                if (overlay == null) return;
                View content = overlay.findViewById(R.id.custom_content);
                ScrollView picker = content == null ? null : firstScrollView(content);
                if (picker == null || picker.getChildCount() == 0) return;
                View child = picker.getChildAt(0);
                if (!(child instanceof ViewGroup)) return;
                ViewGroup rows = (ViewGroup) child;
                if (optionIndex >= rows.getChildCount()) return;
                View row = rows.getChildAt(optionIndex);
                if (row.isEnabled() && row.isClickable()) selected.set(row.performClick());
            });
            SystemClock.sleep(300L);
            assertTrue(name + " option " + optionIndex + " did not accept a click",
                    selected.get());
            shots.capture(String.format(Locale.US, "%s-option-%02d", name, optionIndex));
        }

        scenario.onActivity(activity -> {
            View overlay = settingOverlay(activity);
            if (overlay == null) return;
            View outside = overlay.findViewById(R.id.left);
            if (outside != null) outside.performClick();
        });
        SystemClock.sleep(120L);
    }

    private static void exerciseLensDetails(ActivityScenario<MainActivity> scenario,
                                             ShotCollector shots) throws Exception {
        AtomicBoolean opened = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View tile = activity.findViewById(R.id.lens_view);
            ScrollView rail = activity.findViewById(R.id.right);
            if (tile == null || rail == null || !tile.isEnabled()) return;
            android.graphics.Rect rect = new android.graphics.Rect();
            rail.offsetDescendantRectToMyCoords(tile, rect);
            rail.scrollTo(0, Math.max(0, rect.top));
            opened.set(tile.performLongClick());
        });
        if (opened.get()) {
            SystemClock.sleep(120L);
            shots.capture("lens-camera2-details");
            pressBack(InstrumentationRegistry.getInstrumentation());
        } else {
            shots.note("SKIP lens long-press details (lens tile unavailable)");
        }
    }

    private static void exerciseWhiteBalance(ActivityScenario<MainActivity> scenario,
                                             ShotCollector shots) throws Exception {
        AtomicBoolean opened = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View tile = activity.findViewById(R.id.wb_view);
            ScrollView rail = activity.findViewById(R.id.right);
            if (tile == null || rail == null || !tile.isEnabled() || !tile.isClickable()) return;
            android.graphics.Rect rect = new android.graphics.Rect();
            rail.offsetDescendantRectToMyCoords(tile, rect);
            rail.scrollTo(0, Math.max(0, rect.top));
            opened.set(tile.performClick());
        });
        SystemClock.sleep(150L);
        AtomicInteger rowCount = new AtomicInteger(0);
        scenario.onActivity(activity -> {
            View overlay = settingOverlay(activity);
            ViewGroup content = overlay == null ? null
                    : overlay.findViewById(R.id.custom_content);
            ViewGroup root = content != null && content.getChildCount() > 0
                    && content.getChildAt(0) instanceof ViewGroup
                    ? (ViewGroup) content.getChildAt(0) : null;
            if (root != null) {
                for (int i = 0; i < root.getChildCount(); i++) {
                    View child = root.getChildAt(i);
                    if (child instanceof TextView
                            && ((TextView) child).getText().length() > 0) rowCount.incrementAndGet();
                }
            }
        });
        if (!opened.get() || rowCount.get() == 0) {
            shots.note("SKIP white-balance (not exposed)");
            return;
        }
        shots.capture("white-balance-open");

        String[] modes = {"Custom", "Auto", "Tungsten", "Fluorescent"};
        for (String mode : modes) {
            AtomicBoolean clicked = new AtomicBoolean(false);
            scenario.onActivity(activity -> {
                View overlay = settingOverlay(activity);
                View content = overlay == null ? null : overlay.findViewById(R.id.custom_content);
                View target = content == null ? null : findText(content, mode);
                if (target != null && target.isEnabled() && target.isClickable()) {
                    clicked.set(target.performClick());
                }
            });
            if (clicked.get()) {
                SystemClock.sleep(100L);
                shots.capture("white-balance-" + mode.toLowerCase(Locale.US));
            } else {
                shots.note("SKIP white-balance mode " + mode + " (disabled or unavailable)");
            }
        }

        AtomicInteger sliderCount = new AtomicInteger(0);
        scenario.onActivity(activity -> {
            View overlay = settingOverlay(activity);
            View content = overlay == null ? null : overlay.findViewById(R.id.custom_content);
            List<SeekBar> sliders = new ArrayList<>();
            collectSeekBars(content, sliders);
            for (int i = 0; i < sliders.size(); i++) {
                SeekBar slider = sliders.get(i);
                slider.setProgress(i == 0 ? 75 : 25);
                sliderCount.incrementAndGet();
            }
        });
        if (sliderCount.get() > 0) shots.capture("white-balance-adjustments");
        dismissSettingOverlay(scenario);
    }

    private static void exerciseFocus(ActivityScenario<MainActivity> scenario,
                                      ShotCollector shots) throws Exception {
        AtomicBoolean opened = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View tile = activity.findViewById(R.id.focus_view);
            ScrollView rail = activity.findViewById(R.id.right);
            if (tile == null || rail == null || !tile.isEnabled() || !tile.isClickable()) return;
            android.graphics.Rect rect = new android.graphics.Rect();
            rail.offsetDescendantRectToMyCoords(tile, rect);
            rail.scrollTo(0, Math.max(0, rect.top));
            opened.set(tile.performClick());
        });
        SystemClock.sleep(150L);
        AtomicBoolean custom = new AtomicBoolean(false);
        scenario.onActivity(activity -> custom.set(settingOverlay(activity) != null
                && findText(settingOverlay(activity).findViewById(R.id.custom_content), "AF") != null));
        if (!opened.get() || !custom.get()) {
            shots.note("SKIP focus controls (manual focus is not supported)");
            return;
        }

        shots.capture("focus-open");
        for (String button : new String[]{"A", "B", "▲", "▼", "⚙"}) {
            AtomicBoolean clicked = new AtomicBoolean(false);
            scenario.onActivity(activity -> {
                View overlay = settingOverlay(activity);
                View content = overlay == null ? null : overlay.findViewById(R.id.custom_content);
                View target = content == null ? null : findText(content, button);
                if (target != null && target.isClickable()) clicked.set(target.performClick());
            });
            if (clicked.get()) shots.capture("focus-" + safeName(button));
        }
        scenario.onActivity(activity -> {
            View content = settingOverlay(activity).findViewById(R.id.custom_content);
            List<SeekBar> sliders = new ArrayList<>();
            collectSeekBars(content, sliders);
            if (!sliders.isEmpty()) sliders.get(0).setProgress(700);
        });
        shots.capture("focus-slider-adjusted");

        // AF and OK both dismiss the focus overlay, so exercise them independently.
        clickFocusDismissButton(scenario, "AF", "focus-auto-focus", shots);
        AtomicBoolean reopened = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View tile = activity.findViewById(R.id.focus_view);
            if (tile != null && tile.isEnabled()) reopened.set(tile.performClick());
        });
        SystemClock.sleep(120L);
        if (reopened.get()) clickFocusDismissButton(scenario, "OK", "focus-confirm", shots);
    }

    private static void clickFocusDismissButton(ActivityScenario<MainActivity> scenario,
                                                String label, String screenshot,
                                                ShotCollector shots) throws Exception {
        AtomicBoolean clicked = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View overlay = settingOverlay(activity);
            View content = overlay == null ? null : overlay.findViewById(R.id.custom_content);
            View target = content == null ? null : findText(content, label);
            if (target != null && target.isClickable()) clicked.set(target.performClick());
        });
        if (clicked.get()) {
            SystemClock.sleep(100L);
            shots.capture(screenshot);
        }
    }

    private static void exerciseAudioSettings(ActivityScenario<MainActivity> scenario,
                                              Instrumentation instrumentation,
                                              ShotCollector shots) throws Exception {
        AtomicBoolean opened = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View audio = activity.findViewById(R.id.audio_level_widget);
            if (audio != null && audio.isClickable()) opened.set(audio.performClick());
        });
        if (!opened.get()) {
            shots.note("SKIP audio settings (meter is not clickable)");
            return;
        }
        SystemClock.sleep(150L);
        shots.capture("audio-settings-open");

        boolean selectedDefault = clickAccessibilityText(instrumentation,
                "System default microphone");
        if (selectedDefault) shots.capture("audio-default-microphone-selected");
        else {
            shots.note("Audio default microphone item not present in emulator dialog");
            pressBack(instrumentation);
        }

        AtomicBoolean reopened = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View audio = activity.findViewById(R.id.audio_level_widget);
            if (audio != null && audio.isClickable()) reopened.set(audio.performClick());
        });
        if (reopened.get()) {
            SystemClock.sleep(120L);
            shots.capture("audio-voice-processing-dialog");
            String neutralLabel = "Voice processing";
            if (clickAccessibilityText(instrumentation, neutralLabel)) {
                shots.capture("audio-voice-processing-toggled");
            } else {
                pressBack(instrumentation);
                shots.note("Audio voice-processing action was not exposed in the active dialog");
            }
        }
    }

    private static void exerciseProjectName(ActivityScenario<MainActivity> scenario,
                                            Instrumentation instrumentation,
                                            ShotCollector shots) throws Exception {
        AtomicBoolean opened = new AtomicBoolean(false);
        scenario.onActivity(activity -> {
            View project = activity.findViewById(R.id.project_name);
            if (project != null && project.isClickable()) opened.set(project.performClick());
        });
        if (!opened.get()) return;
        SystemClock.sleep(120L);
        shots.capture("project-name-editor-open");
        if (clickAccessibilityText(instrumentation, "Cancel")) {
            shots.capture("project-name-editor-cancelled");
        } else {
            pressBack(instrumentation);
        }
    }

    private static void exerciseGlobalMenu(ActivityScenario<MainActivity> scenario,
                                           Instrumentation instrumentation,
                                           ShotCollector shots) throws Exception {
        openGlobalMenu(scenario);
        shots.capture("global-menu-open");

        int[] toggles = {
                R.id.menu_stabilizer, R.id.menu_metered_manual,
                R.id.menu_grid_lines, R.id.menu_level, R.id.menu_wind_filter
        };
        String[] names = {
                "stabilizer", "metered-manual", "grid-lines", "level", "wind-filter"
        };
        for (int i = 0; i < toggles.length; i++) {
            final int id = toggles[i];
            AtomicBoolean clicked = new AtomicBoolean(false);
            scenario.onActivity(activity -> {
                View menu = globalMenu(activity);
                View row = menu == null ? null : menu.findViewById(id);
                if (row != null && row.isClickable()) clicked.set(row.performClick());
            });
            if (clicked.get()) shots.capture("menu-toggle-" + names[i]);
        }

        // The Sony frame-guide row cycles through all five source options.
        for (int i = 0; i < 5; i++) {
            AtomicBoolean clicked = new AtomicBoolean(false);
            scenario.onActivity(activity -> {
                View menu = globalMenu(activity);
                View row = menu == null ? null : menu.findViewById(R.id.menu_frame_guide);
                if (row != null && row.isClickable()) clicked.set(row.performClick());
            });
            assertTrue("Frame-guide option " + i + " was not clickable", clicked.get());
            shots.capture(String.format(Locale.US, "menu-frame-guide-%02d", i));
        }
        closeGlobalMenu(scenario);

        int[] actions = {
                R.id.menu_open_project, R.id.menu_cinema_library,
                R.id.menu_level_calibration, R.id.menu_tutorial
        };
        String[] actionNames = {"open-project", "cinema-library", "level-calibration", "tutorial"};
        for (int i = 0; i < actions.length; i++) {
            openGlobalMenu(scenario);
            final int id = actions[i];
            AtomicBoolean clicked = new AtomicBoolean(false);
            scenario.onActivity(activity -> {
                View menu = globalMenu(activity);
                View row = menu == null ? null : menu.findViewById(id);
                if (row != null && row.isClickable()) clicked.set(row.performClick());
            });
            assertTrue("Global-menu action " + actionNames[i] + " was not clickable",
                    clicked.get());
            SystemClock.sleep(180L);
            shots.capture("menu-action-" + actionNames[i]);
            pressBack(instrumentation);
            SystemClock.sleep(120L);
        }
    }

    private static void exerciseClipReel(ActivityScenario<MainActivity> scenario,
                                         Instrumentation instrumentation,
                                         ShotCollector shots) throws Exception {
        Context context = instrumentation.getTargetContext();
        File pictures = context.getExternalFilesDir(Environment.DIRECTORY_PICTURES);
        File base = pictures == null
                ? new File(context.getFilesDir(), "Pictures/CinemaPro")
                : new File(pictures, "CinemaPro");
        File project = new File(base, "Cinema_Pro");
        assertTrue("Could not create media folder for the All files interaction",
                project.exists() || project.mkdirs());
        File sample = new File(project, "CI-interaction-still.jpg");
        Bitmap image = Bitmap.createBitmap(160, 90, Bitmap.Config.ARGB_8888);
        image.eraseColor(Color.rgb(92, 116, 136));
        try (FileOutputStream output = new FileOutputStream(sample)) {
            assertTrue("Could not encode CI reel still",
                    image.compress(Bitmap.CompressFormat.JPEG, 90, output));
        } finally {
            image.recycle();
        }

        try {
            AtomicBoolean refreshed = new AtomicBoolean(false);
            scenario.onActivity(activity -> {
                ClipBillboardView billboard = activity.findViewById(R.id.view_clip_billboard);
                if (billboard != null) {
                    billboard.refreshClips();
                    refreshed.set(true);
                }
            });
            assertTrue("Clip reel view is missing", refreshed.get());
            shots.capture("clip-reel-with-media");

            AtomicBoolean opened = new AtomicBoolean(false);
            scenario.onActivity(activity -> {
                View allFiles = activity.findViewById(R.id.all_clips);
                if (allFiles != null && allFiles.isEnabled() && allFiles.isClickable()) {
                    opened.set(allFiles.performClick());
                }
            });
            assertTrue("All files control did not open the media list", opened.get());
            SystemClock.sleep(120L);
            shots.capture("all-files-list");

            assertTrue("All files did not expose the generated still item",
                    clickAccessibilityText(instrumentation, sample.getName()));
            SystemClock.sleep(160L);
            shots.capture("clip-viewer-still");

            // The preceding REC interaction creates an MP4. Moving backward
            // from the newest still opens that video and exposes its playback
            // and frame-grab controls.
            assertTrue("Clip viewer previous control was not clickable",
                    clickAccessibilityText(instrumentation, "‹"));
            SystemClock.sleep(900L);
            shots.capture("clip-viewer-video");
            if (clickAccessibilityText(instrumentation, "PAUSE")) {
                shots.capture("clip-viewer-video-paused");
            }
            if (clickAccessibilityText(instrumentation, "PLAY")) {
                shots.capture("clip-viewer-video-playing");
            }
            SystemClock.sleep(350L);
            if (clickAccessibilityText(instrumentation, "GRAB FRAME")) {
                SystemClock.sleep(120L);
                shots.capture("clip-viewer-grab-frame");
            }
            assertTrue("Clip viewer next control was not clickable",
                    clickAccessibilityText(instrumentation, "›"));
            shots.capture("clip-viewer-next");
            if (clickAccessibilityText(instrumentation, "CLOSE")) {
                SystemClock.sleep(100L);
                shots.capture("clip-viewer-closed");
            } else {
                pressBack(instrumentation);
            }
        } finally {
            sample.delete();
            scenario.onActivity(activity -> {
                ClipBillboardView billboard = activity.findViewById(R.id.view_clip_billboard);
                if (billboard != null) billboard.refreshClips();
            });
        }
    }

    private static void openGlobalMenu(ActivityScenario<MainActivity> scenario) {
        scenario.onActivity(activity -> {
            View button = activity.findViewById(R.id.global_menu);
            assertNotNull("Global-menu button is missing", button);
            assertTrue("Global-menu button did not accept a click", button.performClick());
        });
        SystemClock.sleep(100L);
    }

    private static void closeGlobalMenu(ActivityScenario<MainActivity> scenario) {
        scenario.onActivity(activity -> {
            View overlay = globalMenu(activity);
            View left = overlay == null ? null : overlay.findViewById(R.id.left);
            if (left != null) left.performClick();
        });
    }

    private static View globalMenu(MainActivity activity) {
        View host = activity.findViewById(R.id.control_frame);
        return host == null ? null : host.findViewWithTag("cinema-pro-global-menu-overlay");
    }

    private static View settingOverlay(MainActivity activity) {
        View host = activity.findViewById(R.id.control_frame);
        return host == null ? null : host.findViewWithTag("cinema-pro-setting-overlay");
    }

    private static void dismissSettingOverlay(ActivityScenario<MainActivity> scenario) {
        scenario.onActivity(activity -> {
            View overlay = settingOverlay(activity);
            View left = overlay == null ? null : overlay.findViewById(R.id.left);
            if (left != null) left.performClick();
        });
    }

    private static ScrollView firstScrollView(View root) {
        if (root == null) return null;
        if (root instanceof ScrollView) return (ScrollView) root;
        if (root instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) root;
            for (int i = 0; i < group.getChildCount(); i++) {
                ScrollView result = firstScrollView(group.getChildAt(i));
                if (result != null) return result;
            }
        }
        return null;
    }

    private static View findText(View root, String text) {
        if (root == null) return null;
        if (root instanceof TextView
                && text.contentEquals(((TextView) root).getText())) return root;
        if (root instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) root;
            for (int i = 0; i < group.getChildCount(); i++) {
                View result = findText(group.getChildAt(i), text);
                if (result != null) return result;
            }
        }
        return null;
    }

    private static void collectSeekBars(View root, List<SeekBar> results) {
        if (root == null) return;
        if (root instanceof SeekBar) results.add((SeekBar) root);
        if (root instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) root;
            for (int i = 0; i < group.getChildCount(); i++) {
                collectSeekBars(group.getChildAt(i), results);
            }
        }
    }

    private static boolean clickAccessibilityText(Instrumentation instrumentation, String text) {
        instrumentation.waitForIdleSync();
        AccessibilityNodeInfo root = instrumentation.getUiAutomation().getRootInActiveWindow();
        if (root == null) return false;
        List<AccessibilityNodeInfo> nodes = root.findAccessibilityNodeInfosByText(text);
        for (AccessibilityNodeInfo node : nodes) {
            if (node.isVisibleToUser() && node.isClickable()
                    && node.performAction(AccessibilityNodeInfo.ACTION_CLICK)) return true;
            AccessibilityNodeInfo parent = node.getParent();
            if (parent != null && parent.isVisibleToUser() && parent.isClickable()
                    && parent.performAction(AccessibilityNodeInfo.ACTION_CLICK)) return true;
        }
        return false;
    }

    private static void pressBack(Instrumentation instrumentation) {
        instrumentation.sendKeyDownUpSync(KeyEvent.KEYCODE_BACK);
        instrumentation.waitForIdleSync();
    }

    private static String safeName(String value) {
        return value.toLowerCase(Locale.US).replaceAll("[^a-z0-9]+", "-")
                .replaceAll("^-|-$", "");
    }

    private static final class ShotCollector {
        private final Instrumentation instrumentation;
        private final File directory;
        private final List<String> manifest = new ArrayList<>();
        private int sequence;

        ShotCollector(Instrumentation instrumentation) {
            this.instrumentation = instrumentation;
            Context context = instrumentation.getTargetContext();
            // Keep a private working copy and publish each PNG through MediaStore.
            // MediaStore output survives the package cleanup performed by Gradle CI.
            directory = new File(context.getFilesDir(), "ci-ui-interactions");
        }

        void capture(String label) throws Exception {
            instrumentation.waitForIdleSync();
            SystemClock.sleep(90L);
            Bitmap bitmap = instrumentation.getUiAutomation().takeScreenshot();
            assertNotNull("Could not capture UI screenshot for " + label, bitmap);
            assertTrue("Screenshot dimensions are unexpectedly small for " + label,
                    bitmap.getWidth() >= 720 && bitmap.getHeight() >= 360);
            assertTrue("Could not create screenshot directory",
                    directory.isDirectory() || directory.mkdirs());
            String filename = String.format(Locale.US, "%03d-%s.png",
                    sequence++, safeName(label));
            ByteArrayOutputStream png = new ByteArrayOutputStream();
            try {
                assertTrue("PNG compression failed for " + filename,
                        bitmap.compress(Bitmap.CompressFormat.PNG, 100, png));
            } finally {
                bitmap.recycle();
            }
            byte[] imageBytes = png.toByteArray();
            File file = new File(directory, filename);
            try (FileOutputStream output = new FileOutputStream(file)) {
                output.write(imageBytes);
            }
            manifest.add(filename + "\t" + label);
        }

        void note(String message) {
            manifest.add(message);
        }

        void finish() {
            try {
                assertTrue("Could not create interaction screenshot directory",
                        directory.isDirectory() || directory.mkdirs());
                StringBuilder index = new StringBuilder("file\tinteraction\n");
                for (String line : manifest) index.append(line).append('\n');
                try (FileOutputStream writer =
                             new FileOutputStream(new File(directory, "index.tsv"))) {
                    writer.write(index.toString().getBytes(
                            java.nio.charset.StandardCharsets.UTF_8));
                }

                int pngCount = 0;
                File[] captures = directory.listFiles();
                if (captures != null) {
                    for (File file : captures) {
                        if (file.isFile() && file.getName().endsWith(".png")) pngCount++;
                    }
                }
                assertTrue("No per-control UI screenshots were generated", pngCount > 0);

                // Publish one ZIP instead of one MediaStore record per image. This
                // keeps capture quick while leaving a single ADB-readable artifact
                // after Gradle removes the instrumentation and target APKs.
                ByteArrayOutputStream zipBytes = new ByteArrayOutputStream();
                try (java.util.zip.ZipOutputStream zip =
                             new java.util.zip.ZipOutputStream(zipBytes)) {
                    for (File file : captures) {
                        if (!file.isFile()) continue;
                        zip.putNextEntry(new java.util.zip.ZipEntry(file.getName()));
                        try (FileInputStream input = new FileInputStream(file)) {
                            byte[] buffer = new byte[8192];
                            int count;
                            while ((count = input.read(buffer)) != -1) {
                                zip.write(buffer, 0, count);
                            }
                        }
                        zip.closeEntry();
                    }
                }
                publishInteractionArchive(zipBytes.toByteArray());
            } catch (Exception e) {
                throw new AssertionError("Could not preserve per-control interaction screenshots", e);
            }
        }

        private void publishInteractionArchive(byte[] archive) throws Exception {
            assertTrue("Interaction screenshot ZIP is empty", archive.length > 0);
            Context context = instrumentation.getTargetContext();
            ContentValues values = new ContentValues();
            values.put(MediaStore.MediaColumns.DISPLAY_NAME,
                    "cinema-pro-ui-interactions.zip");
            values.put(MediaStore.MediaColumns.MIME_TYPE, "application/zip");
            values.put(MediaStore.MediaColumns.RELATIVE_PATH,
                    Environment.DIRECTORY_DOWNLOADS + "/CinemaPro-CI");
            values.put(MediaStore.MediaColumns.IS_PENDING, 1);

            Uri uri = context.getContentResolver().insert(
                    MediaStore.Downloads.EXTERNAL_CONTENT_URI, values);
            assertNotNull("MediaStore refused interaction screenshot ZIP", uri);
            try (OutputStream output = context.getContentResolver().openOutputStream(uri, "w")) {
                assertNotNull("Could not open MediaStore output for interaction ZIP", output);
                output.write(archive);
                output.flush();
            }

            ContentValues ready = new ContentValues();
            ready.put(MediaStore.MediaColumns.IS_PENDING, 0);
            int updated = context.getContentResolver().update(uri, ready, null, null);
            assertTrue("Could not publish interaction screenshot ZIP", updated > 0);
        }
    }
}
