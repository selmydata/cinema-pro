package com.sonymobile.cinemapro.common.util.debug;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.device.CameraParameters;
import java.util.Locale;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DebugParameterUtils.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u0002\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0012\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0002J\u000e\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u0016\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u0017\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u0018\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u0019\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u001a\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u0014J\u0018\u0010\u001b\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u001c\u001a\u00020\u0004H\u0002J\u000e\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u0013\u001a\u00020\u0014J\u000e\u0010\u001f\u001a\u00020\u001e2\u0006\u0010\u0013\u001a\u00020\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u001b\u0010\f\u001a\u00020\r8FX\u0086\u0084\u0002¢\u0006\f\n\u0004\b\u000f\u0010\u0010\u001a\u0004\b\f\u0010\u000e¨\u0006 "}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;", "", "()V", DebugParameterUtils.KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED, "", DebugParameterUtils.KEY_DEBUG_DISABLE_AUTO_POWER_OFF, DebugParameterUtils.KEY_DEBUG_DISABLE_LOW_POWER_MODE, DebugParameterUtils.KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING, DebugParameterUtils.KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION, DebugParameterUtils.KEY_DEBUG_FORCE_MIGRATE_SETTINGS, DebugParameterUtils.KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES, "SHARED_PREFERENCES_CINEMAPRO_DEBUG", "isUserBuild", "", "()Z", "isUserBuild$delegate", "Lkotlin/Lazy;", "getSharedPreferences", "Landroid/content/SharedPreferences;", "context", "Landroid/content/Context;", "isAutoPowerOffDisabled", "isChangeProjectSettingEnabled", "isDeviceStateTransitionRestrictEnabled", "isExecutorExceptionEnabled", "isLowPowerModeDisabled", "isShowSpiritLevelInDegrees", "isTrue", ProjectDataStore.DatabaseMetadata.KEY, "preload", "", "reset", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class DebugParameterUtils {
    public static final String KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED = "KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED";
    public static final String KEY_DEBUG_DISABLE_AUTO_POWER_OFF = "KEY_DEBUG_DISABLE_AUTO_POWER_OFF";
    public static final String KEY_DEBUG_DISABLE_LOW_POWER_MODE = "KEY_DEBUG_DISABLE_LOW_POWER_MODE";
    public static final String KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING = "KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING";
    public static final String KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION = "KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION";
    public static final String KEY_DEBUG_FORCE_MIGRATE_SETTINGS = "KEY_DEBUG_FORCE_MIGRATE_SETTINGS";
    public static final String KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES = "KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES";
    public static final String SHARED_PREFERENCES_CINEMAPRO_DEBUG = "com.sonymobile.cinemapro.shared_preferences_debug";
    public static final DebugParameterUtils INSTANCE = new DebugParameterUtils();

    /* JADX INFO: renamed from: isUserBuild$delegate, reason: from kotlin metadata */
    private static final Lazy isUserBuild = LazyKt.lazy(new Function0<Boolean>() { // from class: com.sonymobile.cinemapro.common.util.debug.DebugParameterUtils.isUserBuild.2
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final Boolean invoke() {
            String TYPE = Build.TYPE;
            Intrinsics.checkNotNullExpressionValue(TYPE, "TYPE");
            Locale ENGLISH = Locale.ENGLISH;
            Intrinsics.checkNotNullExpressionValue(ENGLISH, "ENGLISH");
            String lowerCase = TYPE.toLowerCase(ENGLISH);
            Intrinsics.checkNotNullExpressionValue(lowerCase, "this as java.lang.String).toLowerCase(locale)");
            return Boolean.valueOf(Intrinsics.areEqual(lowerCase, CameraParameters.FOCUS_AREA_USER));
        }
    });

    private DebugParameterUtils() {
    }

    public final boolean isUserBuild() {
        return ((Boolean) isUserBuild.getValue()).booleanValue();
    }

    public final void preload(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        getSharedPreferences(context);
    }

    public final void reset(Context context) {
        SharedPreferences.Editor editorEdit;
        Intrinsics.checkNotNullParameter(context, "context");
        SharedPreferences sharedPreferences = getSharedPreferences(context);
        if (sharedPreferences == null || (editorEdit = sharedPreferences.edit()) == null) {
            return;
        }
        editorEdit.remove(KEY_DEBUG_DISABLE_AUTO_POWER_OFF);
        editorEdit.remove(KEY_DEBUG_DISABLE_LOW_POWER_MODE);
        editorEdit.remove(KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING);
        editorEdit.remove(KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION);
        editorEdit.apply();
    }

    public final boolean isAutoPowerOffDisabled(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return isTrue(context, KEY_DEBUG_DISABLE_AUTO_POWER_OFF);
    }

    public final boolean isLowPowerModeDisabled(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return isTrue(context, KEY_DEBUG_DISABLE_LOW_POWER_MODE);
    }

    public final boolean isShowSpiritLevelInDegrees(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return isTrue(context, KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES);
    }

    public final boolean isChangeProjectSettingEnabled(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return isTrue(context, KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING);
    }

    public final boolean isExecutorExceptionEnabled(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return isTrue(context, KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION);
    }

    public final boolean isDeviceStateTransitionRestrictEnabled(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        return isTrue(context, KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED);
    }

    private final boolean isTrue(Context context, String key) {
        SharedPreferences sharedPreferences;
        if (isUserBuild() || (sharedPreferences = getSharedPreferences(context)) == null) {
            return false;
        }
        return sharedPreferences.getBoolean(key, false);
    }

    private final SharedPreferences getSharedPreferences(Context context) {
        if (isUserBuild()) {
            return null;
        }
        return context.getSharedPreferences(SHARED_PREFERENCES_CINEMAPRO_DEBUG, 0);
    }
}
