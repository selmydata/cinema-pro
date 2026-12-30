package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

import android.Manifest;
import android.graphics.Rect;
import android.util.Size;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import androidx.test.core.app.ActivityScenario;
import androidx.test.ext.junit.runners.AndroidJUnit4;
import androidx.test.rule.GrantPermissionRule;

import org.junit.Rule;
import org.junit.Test;
import org.junit.runner.RunWith;

import java.util.Arrays;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/** Exercises the real Activity and recovered XML hierarchy on an Android runtime. */
@RunWith(AndroidJUnit4.class)
public final class StartupSmokeTest {
    @Rule
    public final GrantPermissionRule cameraPermission =
            GrantPermissionRule.grant(Manifest.permission.CAMERA);

    @Test
    public void mainActivityLaunchesAndInflatesRequiredViews() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                assertNotNull(activity.findViewById(R.id.preview_frame));
                assertNotNull(activity.findViewById(R.id.surface_container));
                assertNotNull(activity.findViewById(R.id.camera_preview_stream));
                assertNotNull(activity.findViewById(R.id.view_finder_overlay));
                assertNotNull(activity.findViewById(R.id.button_video_rec));
                assertNotNull(activity.findViewById(R.id.project_name));
                assertNotNull(activity.findViewById(R.id.audio_level_widget));
                assertNotNull(activity.findViewById(R.id.clip_setting));
            });
        }
    }
    @Test
    public void settingSelectorUsesTheSonyDrumOverlay() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                AtomicInteger selected = new AtomicInteger(-1);
                SonySettingDialog.show(activity, "PROJECT",
                        Arrays.asList("PROJECT NAME", "RE-SCAN CAMERAS"),
                        0, true, selected::set);

                FrameLayout host = activity.findViewById(R.id.control_frame);
                View overlay = host.findViewWithTag("cinema-pro-setting-overlay");
                assertNotNull(overlay);
                assertEquals(View.GONE,
                        overlay.findViewById(R.id.setting_view).getVisibility());

                FrameLayout customContent = overlay.findViewById(R.id.custom_content);
                assertEquals(1, customContent.getChildCount());
                FrameLayout wheel = (FrameLayout) customContent.getChildAt(0);
                ScrollView scroll = (ScrollView) wheel.getChildAt(1);
                LinearLayout rows = (LinearLayout) scroll.getChildAt(0);
                assertEquals(2, rows.getChildCount());

                rows.getChildAt(0).performClick();
                assertEquals(0, selected.get());
                assertNull(host.findViewWithTag("cinema-pro-setting-overlay"));
            });
        }
    }


    @Test
    public void settingsTilesAreStackedWithoutOverlappingTheProjectHeader() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                ScrollView settingsScroll = activity.findViewById(R.id.right);
                View resolution = activity.findViewById(R.id.resolution_view);
                View projectFps = activity.findViewById(R.id.fps_view);
                View clipSettings = activity.findViewById(R.id.clip_setting);
                assertNotNull(settingsScroll);
                assertNotNull(resolution);
                assertNotNull(projectFps);
                assertNotNull(clipSettings);
                assertTrue("The right settings panel must scroll as one column",
                        settingsScroll.getChildCount() == 1);

                int[] resolutionLocation = new int[2];
                int[] fpsLocation = new int[2];
                int[] clipLocation = new int[2];
                resolution.getLocationOnScreen(resolutionLocation);
                projectFps.getLocationOnScreen(fpsLocation);
                clipSettings.getLocationOnScreen(clipLocation);
                int projectTilesBottom = Math.max(
                        resolutionLocation[1] + resolution.getHeight(),
                        fpsLocation[1] + projectFps.getHeight());
                assertTrue("Clip settings overlapped the project tiles",
                        clipLocation[1] >= projectTilesBottom);
            });
        }
    }

    @Test
    public void previewViewportPreservesTheCameraStreamAspectRatio() {
        Rect viewport = MainActivity.calculatePreviewViewport(1000, 400, 16f / 9f);
        assertEquals(711, viewport.width());
        assertEquals(400, viewport.height());
        assertEquals(144, viewport.left);
        assertEquals(0, viewport.top);
    }

    @Test
    public void globalMenuShowsProjectAndMonitoringActionsWithoutASettingWheel() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                AtomicInteger action = new AtomicInteger(-1);
                AtomicInteger frameGuide = new AtomicInteger(-1);
                AtomicBoolean grid = new AtomicBoolean(false);
                AtomicBoolean histogram = new AtomicBoolean(false);
                SonyGlobalMenuDialog.Listener listener = new SonyGlobalMenuDialog.Listener() {
                    @Override public void onAction(int selectedAction) { action.set(selectedAction); }
                    @Override public void onFrameGuideSelected(int selection) { frameGuide.set(selection); }
                    @Override public void onGridChanged(boolean enabled) { grid.set(enabled); }
                    @Override public void onHistogramChanged(boolean enabled) { histogram.set(enabled); }
                };

                SonyGlobalMenuDialog.show(activity, SonyGlobalMenuDialog.GUIDE_16_9,
                        false, false, listener);
                FrameLayout host = activity.findViewById(R.id.control_frame);
                View menu = host.findViewWithTag("cinema-pro-global-menu-overlay");
                assertNotNull(menu);
                assertNotNull(menu.findViewById(R.id.dialog_global_menu_native));
                assertNotNull(menu.findViewById(R.id.menu_project_name));
                assertNotNull(menu.findViewById(R.id.menu_rescan_cameras));
                assertNotNull(menu.findViewById(R.id.menu_reset_settings));
                assertNotNull(menu.findViewById(R.id.menu_frame_guide));
                assertNotNull(menu.findViewById(R.id.menu_grid_lines));
                assertNotNull(menu.findViewById(R.id.menu_histogram));
                assertEquals(View.GONE, menu.findViewById(R.id.setting_view).getVisibility());

                menu.findViewById(R.id.menu_frame_guide).performClick();
                assertEquals(SonyGlobalMenuDialog.GUIDE_4_3, frameGuide.get());
                assertEquals("4:3", ((TextView) menu.findViewById(
                        R.id.menu_frame_guide_value)).getText().toString());
                menu.findViewById(R.id.menu_grid_lines).performClick();
                assertTrue(grid.get());
                menu.findViewById(R.id.menu_histogram).performClick();
                assertTrue(histogram.get());

                menu.findViewById(R.id.menu_rescan_cameras).performClick();
                assertEquals(SonyGlobalMenuDialog.ACTION_RESCAN_CAMERAS, action.get());
                assertNull(host.findViewWithTag("cinema-pro-global-menu-overlay"));
            });
        }
    }


    @Test
    public void turningFrameGuideOffKeepsItOffWhenGridIsEnabled() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                AtomicInteger frameGuide = new AtomicInteger(SonyGlobalMenuDialog.GUIDE_16_9);
                AtomicBoolean grid = new AtomicBoolean(false);
                SonyGlobalMenuDialog.show(activity, frameGuide.get(), false, false,
                        new SonyGlobalMenuDialog.Listener() {
                            @Override public void onAction(int action) {}
                            @Override public void onFrameGuideSelected(int selection) {
                                frameGuide.set(selection);
                            }
                            @Override public void onGridChanged(boolean enabled) {
                                grid.set(enabled);
                            }
                            @Override public void onHistogramChanged(boolean enabled) {}
                        });

                FrameLayout host = activity.findViewById(R.id.control_frame);
                View menu = host.findViewWithTag("cinema-pro-global-menu-overlay");
                assertNotNull(menu);
                View frame = activity.findViewById(R.id.frame_line_view);
                View gridView = activity.findViewById(R.id.grid_line_view);

                menu.findViewById(R.id.menu_frame_guide).performClick();
                menu.findViewById(R.id.menu_frame_guide).performClick();
                assertEquals(SonyGlobalMenuDialog.GUIDE_OFF, frameGuide.get());
                assertEquals(View.INVISIBLE, frame.getVisibility());

                menu.findViewById(R.id.menu_grid_lines).performClick();
                assertTrue(grid.get());
                assertEquals(View.INVISIBLE, frame.getVisibility());
                assertEquals(View.VISIBLE, gridView.getVisibility());
            });
        }
    }


    @Test
    public void statusStripEndsBeforeTheSeparateDispControl() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                View statusScroll = activity.findViewById(R.id.bottom);
                View dispColumn = activity.findViewById(R.id.button_layout);
                assertNotNull(statusScroll);
                assertNotNull(dispColumn);

                int[] statusLocation = new int[2];
                int[] dispLocation = new int[2];
                statusScroll.getLocationOnScreen(statusLocation);
                dispColumn.getLocationOnScreen(dispLocation);
                assertTrue("DISP overlaps the status readouts",
                        statusLocation[0] + statusScroll.getWidth() <= dispLocation[0]);
            });
        }
    }


    @Test
    public void projectHeaderStartsAtTopAndLookUsesTheAvailableRowWidth() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                ScrollView settings = activity.findViewById(R.id.right);
                View projectName = activity.findViewById(R.id.project_name);
                View look = activity.findViewById(R.id.look_view);
                View captureFps = activity.findViewById(R.id.capture_fps_view);
                assertNotNull(settings);
                assertNotNull(projectName);
                assertNotNull(look);
                assertEquals("The settings panel must start at its project header",
                        0, settings.getScrollY());

                int[] panel = new int[2];
                int[] header = new int[2];
                settings.getLocationOnScreen(panel);
                projectName.getLocationOnScreen(header);
                assertTrue("Project header must not be scrolled above the panel",
                        header[1] >= panel[1]);

                if (captureFps == null || captureFps.getVisibility() != View.VISIBLE) {
                    assertTrue("Look should occupy the full row when Capture FPS is unavailable",
                            look.getWidth() >= Math.round(settings.getWidth() * 0.80f));
                }
            });
        }
    }


    @Test
    public void sonyHomeTileMatrixHasFullWidthLookAndPairedCameraControls() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                ScrollView settings = activity.findViewById(R.id.right);
                View look = activity.findViewById(R.id.look_view);
                View lens = activity.findViewById(R.id.lens_view);
                View iso = activity.findViewById(R.id.iso_view);
                View wb = activity.findViewById(R.id.wb_view);
                View shutter = activity.findViewById(R.id.shutter_view);
                View focus = activity.findViewById(R.id.focus_view);
                View iris = activity.findViewById(R.id.iris_view);
                View clipSettings = activity.findViewById(R.id.clip_setting);

                assertNotNull(settings);
                assertNotNull(look);
                assertNotNull(lens);
                assertNotNull(iso);
                assertNotNull(wb);
                assertNotNull(shutter);
                assertNotNull(focus);
                assertNotNull(clipSettings);

                assertTrue("Look must span the full settings column",
                        look.getWidth() >= Math.round(settings.getWidth() * 0.80f));
                assertNull("Capture FPS must not occupy an empty Sony tile cell",
                        activity.findViewById(R.id.capture_fps_view));
                assertEquals("Three paired rows follow Look", 3,
                        ((android.widget.TableLayout) clipSettings).getChildCount());

                if (iris == null) {
                    assertTrue("Lens and ISO should share the first paired row",
                            lens.getParent() == iso.getParent());
                    assertTrue("WB and Shutter should share the second paired row",
                            wb.getParent() == shutter.getParent());
                } else {
                    assertTrue("Lens and Iris should share the first paired row",
                            lens.getParent() == iris.getParent());
                    assertTrue("WB and ISO should share the second paired row",
                            wb.getParent() == iso.getParent());
                }
                assertTrue("Focus belongs in the last row",
                        focus.getParent() == ((android.widget.TableLayout) clipSettings)
                                .getChildAt(2));
            });
        }
    }


    @Test
    public void camera2FallbackKeepsTheRequestedPreviewAspectRatio() {
        Size actual = Camera2PreviewController.chooseSize(new Size[]{
                new Size(1920, 1440),
                new Size(1280, 720),
                new Size(1440, 1080)
        }, new Size(1600, 900));
        assertEquals(new Size(1280, 720), actual);
    }

}
