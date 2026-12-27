package com.sonymobile.cinemapro.controller.launcher;

import android.app.Activity;
import android.content.Intent;
import com.sonymobile.cinemapro.MrBaseActivity;
import com.sonymobile.cinemapro.MrRecallSettingsActivity;
import com.sonymobile.cinemapro.MrSaveSettingsActivity;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.p005mr.setting.MrCameraSettings;
import com.sonymobile.cinemapro.p005mr.setting.MrCommonSettings;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.UserSettings;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrActivityLauncher.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0004"}, m89d2 = {"Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher;", "", "()V", "Companion", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class MrActivityLauncher {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    @JvmStatic
    public static final void launchRecallSettingsActivity(Activity activity, UserSettings userSettings, boolean z) {
        INSTANCE.launchRecallSettingsActivity(activity, userSettings, z);
    }

    @JvmStatic
    public static final void launchSaveSettingsActivity(Activity activity, UserSettings userSettings) {
        INSTANCE.launchSaveSettingsActivity(activity, userSettings);
    }

    /* JADX INFO: compiled from: MrActivityLauncher.kt */
    @Metadata(m88d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J \u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0007J\u0018\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0007¨\u0006\f"}, m89d2 = {"Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher$Companion;", "", "()V", "launchRecallSettingsActivity", "", "activity", "Landroid/app/Activity;", "userSettings", "Lcom/sonymobile/cinemapro/setting/UserSettings;", "isProjectInfoExists", "", "launchSaveSettingsActivity", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final void launchSaveSettingsActivity(Activity activity, UserSettings userSettings) {
            Intrinsics.checkNotNullParameter(activity, "activity");
            Intrinsics.checkNotNullParameter(userSettings, "userSettings");
            MrCameraSettings mrCameraSettingsCreateCurrentSettings = MrCameraSettings.INSTANCE.createCurrentSettings(userSettings);
            MrCommonSettings.Companion companion = MrCommonSettings.INSTANCE;
            CinemaSettings cinemaSettings = CinemaSettings.getInstance();
            Intrinsics.checkNotNullExpressionValue(cinemaSettings, "getInstance(...)");
            MrCommonSettings mrCommonSettingsCreateCurrentSettings = companion.createCurrentSettings(cinemaSettings);
            Intent intent = new Intent(activity, (Class<?>) MrSaveSettingsActivity.class);
            intent.putExtra(MrBaseActivity.EXTRA_KEY_CAMERA_SETTINGS, mrCameraSettingsCreateCurrentSettings);
            intent.putExtra(MrBaseActivity.EXTRA_KEY_COMMON_SETTINGS, mrCommonSettingsCreateCurrentSettings);
            activity.startActivityForResult(intent, 25);
        }

        @JvmStatic
        public final void launchRecallSettingsActivity(Activity activity, UserSettings userSettings, boolean isProjectInfoExists) {
            Intrinsics.checkNotNullParameter(activity, "activity");
            Intrinsics.checkNotNullParameter(userSettings, "userSettings");
            UserSettingValue userSettingValue = userSettings.get(UserSettingKey.FPS);
            Intrinsics.checkNotNull(userSettingValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Fps");
            UserSettingValue userSettingValue2 = userSettings.get(UserSettingKey.VIDEO_SIZE);
            Intrinsics.checkNotNull(userSettingValue2, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.VideoSize");
            Intent intent = new Intent(activity, (Class<?>) MrRecallSettingsActivity.class);
            intent.putExtra(MrBaseActivity.EXTRA_IS_PROJECT_INFO_EXISTS, isProjectInfoExists);
            intent.putExtra(MrBaseActivity.EXTRA_CURRENT_PROJECT_FPS, ((Fps) userSettingValue).name());
            intent.putExtra(MrBaseActivity.EXTRA_CURRENT_RESOLUTION, ((VideoSize) userSettingValue2).name());
            activity.startActivityForResult(intent, 26);
        }
    }
}
