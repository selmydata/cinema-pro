package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

import android.Manifest;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;

import androidx.test.core.app.ActivityScenario;
import androidx.test.ext.junit.runners.AndroidJUnit4;
import androidx.test.rule.GrantPermissionRule;

import org.junit.Rule;
import org.junit.Test;
import org.junit.runner.RunWith;

import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/** Runtime smoke tests for the current native Sony-style camera workspace. */
@RunWith(AndroidJUnit4.class)
public final class StartupSmokeTest {
    @Rule
    public final GrantPermissionRule cameraPermission =
            GrantPermissionRule.grant(Manifest.permission.CAMERA);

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
    public void globalMenuUsesCurrentRowsAndDispatchesToggleChanges() {
        try (ActivityScenario<MainActivity> scenario =
                     ActivityScenario.launch(MainActivity.class)) {
            scenario.onActivity(activity -> {
                AtomicInteger selectedGuide = new AtomicInteger(-1);
                AtomicBoolean gridEnabled = new AtomicBoolean(false);
                AtomicBoolean meteredManualEnabled = new AtomicBoolean(false);
                AtomicBoolean levelEnabled = new AtomicBoolean(false);
                AtomicBoolean stabilizerEnabled = new AtomicBoolean(false);

                SonyGlobalMenuDialog.Listener listener =
                        new SonyGlobalMenuDialog.Listener() {
                            @Override
                            public void onAction(int action) {}

                            @Override
                            public void onFrameGuideSelected(int selection) {
                                selectedGuide.set(selection);
                            }

                            @Override
                            public void onGridChanged(boolean enabled) {
                                gridEnabled.set(enabled);
                            }

                            @Override
                            public void onMeteredManualChanged(boolean enabled) {
                                meteredManualEnabled.set(enabled);
                            }

                            @Override
                            public void onLevelChanged(boolean enabled) {
                                levelEnabled.set(enabled);
                            }

                            @Override
                            public void onStabilizerChanged(boolean enabled) {
                                stabilizerEnabled.set(enabled);
                            }
                        };

                SonyGlobalMenuDialog.show(activity,
                        SonyGlobalMenuDialog.GUIDE_16_9,
                        false, false, false, false, listener);

                FrameLayout host = activity.findViewById(R.id.control_frame);
                assertNotNull("Control overlay host was not inflated", host);

                View overlay = host.findViewWithTag(
                        "cinema-pro-global-menu-overlay");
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
                assertEquals(SonyGlobalMenuDialog.GUIDE_4_3,
                        selectedGuide.get());
                assertEquals("4:3", ((TextView) menu.findViewById(
                        R.id.menu_frame_guide_value)).getText().toString());

                menu.findViewById(R.id.menu_grid_lines).performClick();
                assertTrue("Grid toggle did not report its enabled state",
                        gridEnabled.get());

                menu.findViewById(R.id.menu_metered_manual).performClick();
                assertTrue("Metered manual toggle did not report its enabled state",
                        meteredManualEnabled.get());

                menu.findViewById(R.id.menu_level).performClick();
                assertTrue("Level toggle did not report its enabled state",
                        levelEnabled.get());

                menu.findViewById(R.id.menu_stabilizer).performClick();
                assertTrue("Stabilizer toggle did not report its enabled state",
                        stabilizerEnabled.get());
            });
        }
    }
}
