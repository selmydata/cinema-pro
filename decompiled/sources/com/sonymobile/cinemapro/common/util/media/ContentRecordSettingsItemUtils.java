package com.sonymobile.cinemapro.common.util.media;

import android.content.Context;
import android.content.res.Resources;
import android.net.Uri;
import com.sonyericsson.album.video.common.Constants;
import com.sonymobile.cinemapro.common.C1008R;
import com.sonymobile.cinemapro.common.util.media.parameter.Fps;
import com.sonymobile.cinemapro.common.util.media.parameter.ProjectFps;
import com.sonymobile.cinemapro.common.util.media.parameter.WhiteBalance;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.math.BigDecimal;
import java.math.RoundingMode;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Regex;

/* JADX INFO: compiled from: ContentRecordSettingsItemUtils.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\u0018\u0000 \u00032\u00020\u0001:\u0001\u0003B\u0005¢\u0006\u0002\u0010\u0002¨\u0006\u0004"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils;", "", "()V", "Companion", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ContentRecordSettingsItemUtils {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);

    @JvmStatic
    public static final String generateDetailDialogText(String str, String str2) {
        return INSTANCE.generateDetailDialogText(str, str2);
    }

    @JvmStatic
    public static final String generateFilePathDetailDialogValue(Context context, Uri uri) {
        return INSTANCE.generateFilePathDetailDialogValue(context, uri);
    }

    @JvmStatic
    public static final String generateFpsDetailDialogValue(Context context, String str, String str2) {
        return INSTANCE.generateFpsDetailDialogValue(context, str, str2);
    }

    @JvmStatic
    public static final String generateSavedToDetailDialogValue(Context context, String str) {
        return INSTANCE.generateSavedToDetailDialogValue(context, str);
    }

    @JvmStatic
    public static final String generateShutterAngleDetailDialogValue(float f, boolean z, int i) {
        return INSTANCE.generateShutterAngleDetailDialogValue(f, z, i);
    }

    @JvmStatic
    public static final String generateWhiteBalanceDetailDialogDescription(Context context, String str, String str2, float f, float f2) {
        return INSTANCE.generateWhiteBalanceDetailDialogDescription(context, str, str2, f, f2);
    }

    @JvmStatic
    public static final String generateWhiteBalanceDetailDialogValue(Context context, String str, String str2, float f, float f2) {
        return INSTANCE.generateWhiteBalanceDetailDialogValue(context, str, str2, f, f2);
    }

    /* JADX INFO: compiled from: ContentRecordSettingsItemUtils.kt */
    @Metadata(m88d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u0004H\u0007J\u0018\u0010\u0007\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0007J \u0010\f\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u00042\u0006\u0010\u000e\u001a\u00020\u0004H\u0007J\u0018\u0010\u000f\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0010\u001a\u00020\u0004H\u0007J \u0010\u0011\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0007J0\u0010\u0018\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\u0013H\u0007J0\u0010\u001d\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\u0013H\u0007¨\u0006\u001e"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItemUtils$Companion;", "", "()V", "generateDetailDialogText", "", Constants.Intent.KEY_TITLE_OLD, "message", "generateFilePathDetailDialogValue", "context", "Landroid/content/Context;", "contentUri", "Landroid/net/Uri;", "generateFpsDetailDialogValue", ProjectDataStore.ContentMetadata.FPS, "projectFps", "generateSavedToDetailDialogValue", "volumeName", "generateShutterAngleDetailDialogValue", "shutterAngle", "", "isDropFrame", "", "fpsIntValue", "", "generateWhiteBalanceDetailDialogDescription", "whiteBalance", ProjectDataStore.ContentMetadata.TEMPERATURE, ProjectDataStore.ContentMetadata.AB, ProjectDataStore.ContentMetadata.GM, "generateWhiteBalanceDetailDialogValue", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {

        /* JADX INFO: compiled from: ContentRecordSettingsItemUtils.kt */
        @Metadata(m90k = 3, m91mv = {1, 9, 0}, m93xi = 48)
        public /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[StorageType.values().length];
                try {
                    iArr[StorageType.INTERNAL.ordinal()] = 1;
                } catch (NoSuchFieldError unused) {
                }
                try {
                    iArr[StorageType.EXTERNAL_CARD.ordinal()] = 2;
                } catch (NoSuchFieldError unused2) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final String generateFilePathDetailDialogValue(Context context, Uri contentUri) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(contentUri, "contentUri");
            String absolutePathFromContentUri = MediaUtils.getAbsolutePathFromContentUri(context, contentUri);
            return absolutePathFromContentUri == null ? "" : absolutePathFromContentUri;
        }

        @JvmStatic
        public final String generateSavedToDetailDialogValue(Context context, String volumeName) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(volumeName, "volumeName");
            StorageType storageTypeFromVolumeName = StorageUtil.getStorageTypeFromVolumeName(volumeName);
            int i = storageTypeFromVolumeName == null ? -1 : WhenMappings.$EnumSwitchMapping$0[storageTypeFromVolumeName.ordinal()];
            if (i == 1) {
                String string = context.getString(C1008R.string.cine_common_dialog_detail_internal_memory_txt);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
                return string;
            }
            if (i == 2) {
                String string2 = context.getString(C1008R.string.cine_common_dialog_detail_external_card_txt);
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
                return string2;
            }
            return "";
        }

        @JvmStatic
        public final String generateFpsDetailDialogValue(Context context, String fps, String projectFps) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(fps, "fps");
            Intrinsics.checkNotNullParameter(projectFps, "projectFps");
            int intValue = Fps.getIntValue(fps);
            int intValue2 = ProjectFps.getIntValue(projectFps);
            if (intValue == intValue2) {
                String string = context.getString(Fps.getStringResId(fps));
                Intrinsics.checkNotNull(string);
                return string;
            }
            String strValueOf = String.valueOf(Fps.getFpsValue(fps));
            try {
                String plainString = new BigDecimal(strValueOf).setScale(2, RoundingMode.DOWN).stripTrailingZeros().toPlainString();
                Intrinsics.checkNotNullExpressionValue(plainString, "toPlainString(...)");
                strValueOf = plainString;
            } catch (NumberFormatException unused) {
            }
            return strValueOf + " (" + intValue2 + ")";
        }

        @JvmStatic
        public final String generateWhiteBalanceDetailDialogValue(Context context, String whiteBalance, String temperature, float ab, float gm) {
            String string;
            String string2;
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(whiteBalance, "whiteBalance");
            Intrinsics.checkNotNullParameter(temperature, "temperature");
            String string3 = context.getString(WhiteBalance.getStringResId(whiteBalance));
            Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
            Resources resources = context.getResources();
            if (ab > 0.0f) {
                string = resources.getString(C1008R.string.cine_common_value_wb_ab_gm_a_txt);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            } else {
                string = resources.getString(C1008R.string.cine_common_value_wb_ab_gm_b_txt);
                Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
            }
            String str = string + new Regex("[.]$").replace(new Regex("0+?$").replace(String.valueOf(Math.abs(ab)), ""), "");
            if (gm > 0.0f) {
                string2 = resources.getString(C1008R.string.cine_common_value_wb_ab_gm_m_txt);
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            } else {
                string2 = resources.getString(C1008R.string.cine_common_value_wb_ab_gm_g_txt);
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            }
            String str2 = string2 + new Regex("[.]$").replace(new Regex("0+?$").replace(String.valueOf(Math.abs(gm)), ""), "");
            if (!Intrinsics.areEqual(temperature, "")) {
                string3 = string3 + " (" + temperature + ")";
            }
            if (ab != 0.0f && gm != 0.0f) {
                return string3 + " (" + str + " " + str2 + ")";
            }
            if (ab == 0.0f) {
                return gm == 0.0f ? string3 : string3 + " (" + str2 + ")";
            }
            return string3 + " (" + str + ")";
        }

        @JvmStatic
        public final String generateWhiteBalanceDetailDialogDescription(Context context, String whiteBalance, String temperature, float ab, float gm) {
            String string;
            String string2;
            String string3;
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(whiteBalance, "whiteBalance");
            Intrinsics.checkNotNullParameter(temperature, "temperature");
            String string4 = context.getString(WhiteBalance.getDescriptionResId(whiteBalance));
            Intrinsics.checkNotNullExpressionValue(string4, "getString(...)");
            if (temperature.length() < 2) {
                string = temperature;
            } else {
                int i = C1008R.string.cine_common_value_wb_accessibility_temperature_kelvin_txt;
                String strSubstring = temperature.substring(0, temperature.length() - 2);
                Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
                string = context.getString(i, Integer.valueOf(Integer.parseInt(strSubstring)));
                Intrinsics.checkNotNull(string);
            }
            Resources resources = context.getResources();
            if (ab > 0.0f) {
                string2 = resources.getString(C1008R.string.cine_common_value_wb_ab_gm_a_txt);
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            } else {
                string2 = resources.getString(C1008R.string.cine_common_value_wb_ab_gm_b_txt);
                Intrinsics.checkNotNullExpressionValue(string2, "getString(...)");
            }
            String str = string2 + new Regex("[.]$").replace(new Regex("0+?$").replace(String.valueOf(Math.abs(ab)), ""), "");
            if (gm > 0.0f) {
                string3 = resources.getString(C1008R.string.cine_common_value_wb_ab_gm_m_txt);
                Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
            } else {
                string3 = resources.getString(C1008R.string.cine_common_value_wb_ab_gm_g_txt);
                Intrinsics.checkNotNullExpressionValue(string3, "getString(...)");
            }
            String str2 = string3 + new Regex("[.]$").replace(new Regex("0+?$").replace(String.valueOf(Math.abs(gm)), ""), "");
            if (!Intrinsics.areEqual(temperature, "")) {
                string4 = string4 + " " + string;
            }
            if (ab != 0.0f && gm != 0.0f) {
                return string4 + " (" + str + " " + str2 + ")";
            }
            if (ab == 0.0f) {
                return gm == 0.0f ? string4 : string4 + " (" + str2 + ")";
            }
            return string4 + " (" + str + ")";
        }

        @JvmStatic
        public final String generateShutterAngleDetailDialogValue(float shutterAngle, boolean isDropFrame, int fpsIntValue) {
            return shutterAngle + " (1/" + BigDecimal.ONE.divide(new BigDecimal((shutterAngle / 360.0f) / (isDropFrame ? (fpsIntValue * 1000.0f) / 1001.0f : fpsIntValue)), 1, 4).setScale(0, 4) + ")";
        }

        @JvmStatic
        public final String generateDetailDialogText(String title, String message) {
            Intrinsics.checkNotNullParameter(title, "title");
            Intrinsics.checkNotNullParameter(message, "message");
            return title + ": " + message;
        }
    }
}
