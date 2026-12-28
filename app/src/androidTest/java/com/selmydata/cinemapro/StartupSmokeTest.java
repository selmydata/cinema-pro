package com.selmydata.cinemapro;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertNull;

import android.Manifest;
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
                assertNotNull(activity.findViewById(R.id.view_finder_overlay));
                assertNotNull(activity.findViewById(R.id.button_video_rec));
                assertNotNull(activity.findViewById(R.id.project_name));
                assertNotNull(activity.findViewById(R.id.audio_level_widget));
                assertNotNull(activity.findViewById(R.id.clip_setting));
            });
        }
    }
    @Test
    public void projectMenuUsesTheRecoveredSonyDrumOverlay() {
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

}
