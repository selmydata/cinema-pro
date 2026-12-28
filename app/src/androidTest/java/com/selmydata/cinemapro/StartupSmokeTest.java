package com.selmydata.cinemapro;

import static org.junit.Assert.assertNotNull;

import android.Manifest;

import androidx.test.core.app.ActivityScenario;
import androidx.test.ext.junit.runners.AndroidJUnit4;
import androidx.test.rule.GrantPermissionRule;

import org.junit.Rule;
import org.junit.Test;
import org.junit.runner.RunWith;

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
}
