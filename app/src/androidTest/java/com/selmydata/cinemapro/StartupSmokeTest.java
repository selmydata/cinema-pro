package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

import android.Manifest;
import android.graphics.Rect;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;

import androidx.test.core.app.ActivityScenario;
import androidx.test.ext.junit.runners.AndroidJUnit4;
import androidx.test.rule.GrantPermissionRule;

import org.junit.Rule;
import org.junit.Test;
import org.junit.runner.RunWith;

import java.util.Arrays;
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
    public void globalMenuUsesActionsAndDirectFrameGuideChoicesNotTheDrumPicker() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                AtomicInteger action = new AtomicInteger(-1);
                AtomicInteger guide = new AtomicInteger(-1);
                SonyGlobalMenuDialog.show(activity, SonyGlobalMenuDialog.GUIDE_16_9,
                        false, new SonyGlobalMenuDialog.Listener() {
                            @Override public void onAction(int selectedAction) {
                                action.set(selectedAction);
                            }

                            @Override public void onFrameGuideSelected(int selection) {
                                guide.set(selection);
                            }
                        });

                FrameLayout host = activity.findViewById(R.id.control_frame);
                View overlay = host.findViewWithTag("cinema-pro-global-menu-overlay");
                assertNotNull(overlay);
                assertNotNull(overlay.findViewById(R.id.dialog_global_menu_native));
                assertNotNull(overlay.findViewById(R.id.menu_rescan_cameras));
                assertNull("The global menu must not display the setting drum",
                        overlay.findViewById(R.id.number_picker));

                overlay.findViewById(R.id.guide_4_3).performClick();
                assertEquals(SonyGlobalMenuDialog.GUIDE_4_3, guide.get());
                assertNull(host.findViewWithTag("cinema-pro-global-menu-overlay"));

                SonyGlobalMenuDialog.show(activity, SonyGlobalMenuDialog.GUIDE_16_9,
                        false, new SonyGlobalMenuDialog.Listener() {
                            @Override public void onAction(int selectedAction) {
                                action.set(selectedAction);
                            }

                            @Override public void onFrameGuideSelected(int selection) {}
                        });
                View menuOverlay = host.findViewWithTag("cinema-pro-global-menu-overlay");
                menuOverlay.findViewById(R.id.menu_rescan_cameras).performClick();
                assertEquals(SonyGlobalMenuDialog.ACTION_RESCAN_CAMERAS, action.get());
                assertNull(host.findViewWithTag("cinema-pro-global-menu-overlay"));
            });
        }
    }


    @Test
    public void dispGridToggleDoesNotReEnableDisabledFrameGuide() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                activity.findViewById(R.id.global_menu).performClick();
                FrameLayout host = activity.findViewById(R.id.control_frame);
                View menu = host.findViewWithTag("cinema-pro-global-menu-overlay");
                assertNotNull(menu);
                menu.findViewById(R.id.guide_off).performClick();

                View frame = activity.findViewById(R.id.frame_line_view);
                View grid = activity.findViewById(R.id.grid_line_view);
                assertEquals(View.INVISIBLE, frame.getVisibility());

                activity.findViewById(R.id.disp).performClick();
                assertEquals(View.INVISIBLE, frame.getVisibility());
                assertEquals(View.VISIBLE, grid.getVisibility());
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

}
