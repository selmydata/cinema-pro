package com.sonymobile.cinemapro.configuration.parameters;

import android.content.Context;
import android.util.DisplayMetrics;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.configuration.UserSettingKey;

/* JADX INFO: loaded from: classes.dex */
public class UserSettingResource {
    private static final float FONT_SCALE_HUGE = 1.3f;
    private static final float FONT_SCALE_LARGE = 1.15f;
    private static final float FONT_SCALE_NORMAL = 1.0f;
    private static final float FONT_SCALE_SMALL = 0.85f;

    public static int getLongStringResId(UserSettingValue userSettingValue) {
        if (userSettingValue != null && C10211.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingValue.getKey().ordinal()] == 1 && (userSettingValue instanceof Look)) {
            switch (C10211.f245x8fb12cb[((Look) userSettingValue).ordinal()]) {
                case 1:
                    return C1007R.string.cinema_rec_1st_value_look_1_txt;
                case 2:
                    return C1007R.string.cinema_rec_1st_value_look_2_txt;
                case 3:
                    return C1007R.string.cinema_rec_1st_value_look_3_txt;
                case 4:
                    return C1007R.string.cinema_rec_1st_value_look_4_txt;
                case 5:
                    return C1007R.string.cinema_rec_1st_value_look_5_txt;
                case 6:
                    return C1007R.string.cinema_rec_1st_value_look_6_txt;
                case 7:
                    return C1007R.string.cinema_rec_1st_value_look_7_txt;
                case 8:
                    return C1007R.string.cinema_rec_1st_value_look_8_txt;
                case 9:
                    return C1007R.string.cinema_rec_1st_value_look_off_txt;
            }
        }
        return -1;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public static int getMiddleStringResId(UserSettingValue userSettingValue) {
        if (userSettingValue == null) {
            return -1;
        }
        Context context = CinemaProApplication.getContext();
        float f = context.getResources().getConfiguration().fontScale;
        boolean z = (f > 1.0f && context.getResources().getDisplayMetrics().densityDpi > DisplayMetrics.DENSITY_DEVICE_STABLE) || f == FONT_SCALE_HUGE;
        switch (C10211.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingValue.getKey().ordinal()]) {
            case 1:
                if (z) {
                    return getShortStringResId(userSettingValue);
                }
                if (userSettingValue instanceof Look) {
                    switch (C10211.f245x8fb12cb[((Look) userSettingValue).ordinal()]) {
                        case 1:
                            return C1007R.string.cinema_rec_2nd_value_look_1_txt;
                        case 2:
                            return C1007R.string.cinema_rec_2nd_value_look_2_txt;
                        case 3:
                            return C1007R.string.cinema_rec_2nd_value_look_3_txt;
                        case 4:
                            return C1007R.string.cinema_rec_2nd_value_look_4_txt;
                        case 5:
                            return C1007R.string.cinema_rec_2nd_value_look_5_txt;
                        case 6:
                            return C1007R.string.cinema_rec_2nd_value_look_6_txt;
                        case 7:
                            return C1007R.string.cinema_rec_2nd_value_look_7_txt;
                        case 8:
                            return C1007R.string.cinema_rec_2nd_value_look_8_txt;
                        case 9:
                            return C1007R.string.cinema_rec_2nd_value_look_off_txt;
                    }
                }
                return -1;
            case 2:
                if (userSettingValue instanceof Lens) {
                    return userSettingValue.getTextId();
                }
                return -1;
            case 3:
                if (userSettingValue instanceof VideoSize) {
                    switch (C10211.f252x7f0f2270[((VideoSize) userSettingValue).ordinal()]) {
                        case 1:
                        case 2:
                            return C1007R.string.cinema_rec_2nd_value_resolution_4k_txt;
                        case 3:
                        case 4:
                            return C1007R.string.cinema_rec_2nd_value_resolution_2k_txt;
                        case 5:
                            return C1007R.string.cinema_rec_1st_value_resolution_4k_txt;
                        case 6:
                            return C1007R.string.cinema_strings_resolution_full_hd_txt;
                    }
                }
                return -1;
            case 4:
                if (userSettingValue instanceof Fps) {
                    int i = C10211.$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps[((Fps) userSettingValue).ordinal()];
                    if (i == 1) {
                        return C1007R.string.cinema_rec_2nd_value_fps_23_98_txt;
                    }
                    if (i == 2) {
                        return C1007R.string.cinema_rec_2nd_value_fps_25_txt;
                    }
                    if (i == 3) {
                        return C1007R.string.cinema_rec_2nd_value_fps_29_97_txt;
                    }
                    if (i == 4) {
                        return C1007R.string.cinema_rec_2nd_value_fps_59_94_txt;
                    }
                    if (i == 5) {
                        return C1007R.string.cinema_rec_2nd_value_fps_119_88_txt;
                    }
                }
                return -1;
            case 5:
                if (userSettingValue instanceof CaptureFps) {
                    switch (C10211.f241xa3393aef[((CaptureFps) userSettingValue).ordinal()]) {
                        case 1:
                            return C1007R.string.cinema_rec_2nd_value_capture_fps_23_98_txt;
                        case 2:
                            return C1007R.string.cinema_rec_2nd_value_capture_fps_25_txt;
                        case 3:
                            return C1007R.string.cinema_rec_2nd_value_capture_fps_29_97_txt;
                        case 4:
                            return C1007R.string.cinema_rec_2nd_value_capture_fps_59_94_txt;
                        case 5:
                            return C1007R.string.cinema_rec_2nd_value_capture_fps_119_88_txt;
                        case 6:
                            return C1007R.string.cinema_rec_2nd_value_capture_fps_120_txt;
                    }
                }
                return -1;
            case 6:
                if (userSettingValue instanceof WhiteBalance) {
                    switch (C10211.f255x49f54a9f[((WhiteBalance) userSettingValue).ordinal()]) {
                        case 1:
                            return C1007R.string.cinema_rec_2nd_value_wb_tungsten_txt;
                        case 2:
                            return C1007R.string.cinema_rec_2nd_value_wb_fluorescent_txt;
                        case 3:
                            return C1007R.string.cinema_rec_2nd_value_wb_daylight_txt;
                        case 4:
                            return C1007R.string.cinema_rec_2nd_value_wb_cloudy_txt;
                        case 5:
                            return C1007R.string.cinema_rec_2nd_value_wb_shade_txt;
                        case 6:
                            return C1007R.string.cinema_rec_2nd_title_wb_auto_txt;
                        case 7:
                            return C1007R.string.cinema_rec_wb_setting_custom1_txt;
                        case 8:
                            return C1007R.string.cinema_rec_wb_setting_custom2_txt;
                        case 9:
                            return C1007R.string.cinema_rec_wb_setting_custom3_txt;
                        case 10:
                            return C1007R.string.cinema_rec_wb_setting_temp1_txt;
                        case 11:
                            return C1007R.string.cinema_rec_wb_setting_temp2_txt;
                        case 12:
                            return C1007R.string.cinema_rec_wb_setting_temp3_txt;
                    }
                }
                return -1;
            case 7:
                if (userSettingValue instanceof Iso) {
                    return getIsoIntValueStringId((Iso) userSettingValue);
                }
                return -1;
            case 8:
                if (userSettingValue instanceof Iris) {
                    switch (C10211.f244x8f9c03f[((Iris) userSettingValue).ordinal()]) {
                        case 1:
                            return C1007R.string.cinema_rec_1st_value_iris_f_1_6_txt;
                        case 2:
                            return C1007R.string.cinema_rec_1st_value_iris_f_1_7_txt;
                        case 3:
                            return C1007R.string.cinema_rec_1st_value_iris_f_2_0_txt;
                        case 4:
                            return C1007R.string.cinema_rec_1st_value_iris_f_2_2_txt;
                        case 5:
                            return C1007R.string.cinema_rec_1st_value_iris_f_2_3_txt;
                        case 6:
                            return C1007R.string.cinema_rec_1st_value_iris_f_2_4_txt;
                        case 7:
                            return C1007R.string.cinema_rec_1st_value_iris_f_2_8_txt;
                        case 8:
                            return C1007R.string.cinema_rec_1st_value_iris_f_4_0_txt;
                    }
                }
                return -1;
            default:
                return -1;
        }
    }

    public static int getShortStringResId(UserSettingValue userSettingValue) {
        switch (C10211.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingValue.getKey().ordinal()]) {
            case 1:
                if (!(userSettingValue instanceof Look)) {
                    return -1;
                }
                switch (C10211.f245x8fb12cb[((Look) userSettingValue).ordinal()]) {
                    case 1:
                        return C1007R.string.cinema_rec_1st_value_look_1_txt;
                    case 2:
                        return C1007R.string.cinema_rec_1st_value_look_2_short_txt;
                    case 3:
                        return C1007R.string.cinema_rec_1st_value_look_3_short_txt;
                    case 4:
                        return C1007R.string.cinema_rec_1st_value_look_4_short_txt;
                    case 5:
                        return C1007R.string.cinema_rec_1st_value_look_5_short_txt;
                    case 6:
                        return C1007R.string.cinema_rec_1st_value_look_6_short_txt;
                    case 7:
                        return C1007R.string.cinema_rec_1st_value_look_7_short_txt;
                    case 8:
                        return C1007R.string.cinema_rec_1st_value_look_8_short_txt;
                    case 9:
                        return C1007R.string.cinema_rec_1st_value_look_off_txt;
                    default:
                        return -1;
                }
            case 2:
                if (userSettingValue instanceof Lens) {
                    return ((Lens) userSettingValue).getFocalLengthResId();
                }
                return -1;
            case 3:
                if (!(userSettingValue instanceof VideoSize)) {
                    return -1;
                }
                switch (C10211.f252x7f0f2270[((VideoSize) userSettingValue).ordinal()]) {
                    case 1:
                    case 2:
                        return C1007R.string.cinema_rec_1st_value_resolution_4k_txt;
                    case 3:
                    case 4:
                        return C1007R.string.cinema_rec_1st_value_resolution_2k_txt;
                    case 5:
                        return C1007R.string.cinema_rec_1st_value_resolution_4k_txt;
                    case 6:
                        return C1007R.string.cinema_strings_resolution_full_hd_txt;
                    default:
                        return -1;
                }
            case 4:
                if (!(userSettingValue instanceof Fps)) {
                    return -1;
                }
                int i = C10211.$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps[((Fps) userSettingValue).ordinal()];
                if (i == 1) {
                    return C1007R.string.cinema_rec_1st_value_fps_23_98_txt;
                }
                if (i == 2) {
                    return C1007R.string.cinema_rec_1st_value_fps_25_txt;
                }
                if (i == 3) {
                    return C1007R.string.cinema_rec_1st_value_fps_29_97_txt;
                }
                if (i == 4) {
                    return C1007R.string.cinema_rec_1st_value_fps_59_94_txt;
                }
                if (i != 5) {
                    return -1;
                }
                return C1007R.string.cinema_rec_1st_value_fps_119_88_txt;
            case 5:
                if (!(userSettingValue instanceof CaptureFps)) {
                    return -1;
                }
                switch (C10211.f241xa3393aef[((CaptureFps) userSettingValue).ordinal()]) {
                    case 1:
                        return C1007R.string.cinema_rec_1st_value_capture_fps_23_98_txt;
                    case 2:
                        return C1007R.string.cinema_rec_1st_value_capture_fps_25_txt;
                    case 3:
                        return C1007R.string.cinema_rec_1st_value_capture_fps_29_97_txt;
                    case 4:
                        return C1007R.string.cinema_rec_1st_value_capture_fps_59_94_txt;
                    case 5:
                        return C1007R.string.cinema_rec_1st_value_capture_fps_119_88_txt;
                    case 6:
                        return C1007R.string.cinema_rec_1st_value_capture_fps_120_txt;
                    default:
                        return -1;
                }
            case 6:
                if (!(userSettingValue instanceof WhiteBalance)) {
                    return -1;
                }
                switch (C10211.f255x49f54a9f[((WhiteBalance) userSettingValue).ordinal()]) {
                    case 1:
                        return C1007R.string.cinema_rec_1st_value_wb_tungsten_txt;
                    case 2:
                        return C1007R.string.cinema_rec_1st_value_wb_fluorescent_txt;
                    case 3:
                        return C1007R.string.cinema_rec_1st_value_wb_daylight_txt;
                    case 4:
                        return C1007R.string.cinema_rec_1st_value_wb_cloudy_txt;
                    case 5:
                        return C1007R.string.cinema_rec_1st_value_wb_shade_txt;
                    case 6:
                        return C1007R.string.cinema_rec_1st_value_wb_auto_txt;
                    case 7:
                        return C1007R.string.cinema_rec_wb_setting_custom1_txt;
                    case 8:
                        return C1007R.string.cinema_rec_wb_setting_custom2_txt;
                    case 9:
                        return C1007R.string.cinema_rec_wb_setting_custom3_txt;
                    case 10:
                        return C1007R.string.cinema_rec_wb_setting_temp1_txt;
                    case 11:
                        return C1007R.string.cinema_rec_wb_setting_temp2_txt;
                    case 12:
                        return C1007R.string.cinema_rec_wb_setting_temp3_txt;
                    default:
                        return -1;
                }
            case 7:
                if (userSettingValue instanceof Iso) {
                    return getIsoIntValueStringId((Iso) userSettingValue);
                }
                return -1;
            case 8:
                if (!(userSettingValue instanceof Iris)) {
                    return -1;
                }
                switch (C10211.f244x8f9c03f[((Iris) userSettingValue).ordinal()]) {
                    case 1:
                        return C1007R.string.cinema_rec_1st_value_iris_f_1_6_txt;
                    case 2:
                        return C1007R.string.cinema_rec_1st_value_iris_f_1_7_txt;
                    case 3:
                        return C1007R.string.cinema_rec_1st_value_iris_f_2_0_txt;
                    case 4:
                        return C1007R.string.cinema_rec_1st_value_iris_f_2_2_txt;
                    case 5:
                        return C1007R.string.cinema_rec_1st_value_iris_f_2_3_txt;
                    case 6:
                        return C1007R.string.cinema_rec_1st_value_iris_f_2_4_txt;
                    case 7:
                        return C1007R.string.cinema_rec_1st_value_iris_f_2_8_txt;
                    case 8:
                        return C1007R.string.cinema_rec_1st_value_iris_f_4_0_txt;
                    default:
                        return -1;
                }
            case 9:
                if ((userSettingValue instanceof VideoCodec) && C10211.f250x61f61b87[((VideoCodec) userSettingValue).ordinal()] == 1) {
                    return C1007R.string.cinema_rec_1st_value_format_h265_txt;
                }
                return -1;
            case 10:
                if (!(userSettingValue instanceof VideoHdr)) {
                    return -1;
                }
                int i2 = C10211.f251xdacec6a7[((VideoHdr) userSettingValue).ordinal()];
                if (i2 == 1) {
                    return C1007R.string.cinema_rec_strings_hdr_hlg_txt;
                }
                if (i2 != 2) {
                    return -1;
                }
                return C1007R.string.cinema_rec_common_value_off_txt;
            case 11:
                if (!(userSettingValue instanceof MfHdrMode)) {
                    return -1;
                }
                int i3 = C10211.f247x46480134[((MfHdrMode) userSettingValue).ordinal()];
                if (i3 == 1) {
                    return C1007R.string.cinema_rec_2nd_menu_hdr_quality_high_txt;
                }
                if (i3 != 2) {
                    return -1;
                }
                return C1007R.string.cinema_rec_2nd_menu_hdr_quality_standard_txt;
            case 12:
                if (!(userSettingValue instanceof FocusRange)) {
                    return -1;
                }
                int i4 = C10211.f242x851cb671[((FocusRange) userSettingValue).ordinal()];
                if (i4 == 1) {
                    return C1007R.string.cinema_rec_1st_value_focus_auto_txt;
                }
                if (i4 == 2 || i4 == 3) {
                    return C1007R.string.cinema_rec_1st_value_focus_manual_txt;
                }
                return -1;
            case 13:
                if (!(userSettingValue instanceof WbMode)) {
                    return -1;
                }
                int i5 = C10211.f254xc880503a[((WbMode) userSettingValue).ordinal()];
                if (i5 == 1) {
                    return C1007R.string.cinema_rec_2nd_menu_wb_temp_txt;
                }
                if (i5 != 2) {
                    return -1;
                }
                return C1007R.string.cinema_rec_2nd_menu_wb_preset_txt;
            case 14:
                if ((userSettingValue instanceof AwbLock) && C10211.f240xe0ae928b[((AwbLock) userSettingValue).ordinal()] == 1) {
                    return C1007R.string.cinema_rec_1st_value_wb_lock_txt;
                }
                return -1;
            case 15:
                if (!(userSettingValue instanceof VideoStabilizer)) {
                    return -1;
                }
                int i6 = C10211.f253xc4f89532[((VideoStabilizer) userSettingValue).ordinal()];
                if (i6 == 1) {
                    return C1007R.string.cinema_rec_common_value_on_txt;
                }
                if (i6 != 2) {
                    return -1;
                }
                return C1007R.string.cinema_rec_common_value_off_txt;
            case 16:
                if (!(userSettingValue instanceof MeteredManual)) {
                    return -1;
                }
                int i7 = C10211.f246xc7166522[((MeteredManual) userSettingValue).ordinal()];
                if (i7 == 1) {
                    return C1007R.string.cinema_rec_common_value_on_txt;
                }
                if (i7 != 2) {
                    return -1;
                }
                return C1007R.string.cinema_rec_common_value_off_txt;
            case 17:
                if (!(userSettingValue instanceof Histogram)) {
                    return -1;
                }
                int i8 = C10211.f243x967070b8[((Histogram) userSettingValue).ordinal()];
                if (i8 == 1) {
                    return C1007R.string.cinema_rec_common_value_on_txt;
                }
                if (i8 != 2) {
                    return -1;
                }
                return C1007R.string.cinema_rec_common_value_off_txt;
            case 18:
                if (!(userSettingValue instanceof Peaking)) {
                    return -1;
                }
                int i9 = C10211.f248xdb74baf7[((Peaking) userSettingValue).ordinal()];
                if (i9 == 1) {
                    return C1007R.string.cinema_rec_common_value_on_txt;
                }
                if (i9 != 2) {
                    return -1;
                }
                return C1007R.string.cinema_rec_common_value_off_txt;
            case 19:
                if (!(userSettingValue instanceof PeakingColor)) {
                    return -1;
                }
                int i10 = C10211.f249x3bd0c6ac[((PeakingColor) userSettingValue).ordinal()];
                if (i10 == 1) {
                    return C1007R.string.cinema_rec_1st_peaking_color_white_txt;
                }
                if (i10 == 2) {
                    return C1007R.string.cinema_rec_1st_peaking_color_red_txt;
                }
                if (i10 == 3) {
                    return C1007R.string.cinema_rec_1st_peaking_color_yellow_txt;
                }
                if (i10 != 4) {
                    return -1;
                }
                return C1007R.string.cinema_rec_1st_peaking_color_blue_txt;
            default:
                return -1;
        }
    }

    public static int getContentDescriptionResId(UserSettingValue userSettingValue) {
        if (userSettingValue == null) {
            return -1;
        }
        int i = C10211.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingValue.getKey().ordinal()];
        if (i == 6) {
            if (userSettingValue instanceof WhiteBalance) {
                switch (C10211.f255x49f54a9f[((WhiteBalance) userSettingValue).ordinal()]) {
                    case 1:
                        return C1007R.string.cinema_rec_2nd_value_wb_tungsten_txt;
                    case 2:
                        return C1007R.string.cinema_rec_2nd_value_wb_fluorescent_txt;
                    case 3:
                        return C1007R.string.cinema_rec_2nd_value_wb_daylight_txt;
                    case 4:
                        return C1007R.string.cinema_rec_2nd_value_wb_cloudy_txt;
                    case 5:
                        return C1007R.string.cinema_rec_2nd_value_wb_shade_txt;
                    case 6:
                        return C1007R.string.cinema_rec_2nd_title_wb_auto_txt;
                    case 7:
                        return C1007R.string.cinema_rec_wb_setting_custom1_txt;
                    case 8:
                        return C1007R.string.cinema_rec_wb_setting_custom2_txt;
                    case 9:
                        return C1007R.string.cinema_rec_wb_setting_custom3_txt;
                    case 10:
                        return C1007R.string.cinema_rec_accessibility_temperature_1_txt;
                    case 11:
                        return C1007R.string.cinema_rec_accessibility_temperature_2_txt;
                    case 12:
                        return C1007R.string.cinema_rec_accessibility_temperature_3_txt;
                }
            }
        } else if (i == 13 && (userSettingValue instanceof WbMode)) {
            int i2 = C10211.f254xc880503a[((WbMode) userSettingValue).ordinal()];
            if (i2 == 1) {
                return C1007R.string.cinema_rec_accessibility_temperature_txt;
            }
            if (i2 == 2) {
                return C1007R.string.cinema_rec_2nd_menu_wb_preset_txt;
            }
        }
        return -1;
    }

    public static int getKeyTitleResId(UserSettingKey userSettingKey) {
        switch (C10211.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()]) {
            case 1:
                return C1007R.string.cinema_rec_2nd_title_look_txt;
            case 2:
                return C1007R.string.cinema_rec_2nd_title_lens_txt;
            case 3:
                return C1007R.string.cinema_rec_2nd_title_resolution_txt;
            case 4:
                return C1007R.string.cinema_rec_1st_title_project_fps_txt;
            case 5:
                return C1007R.string.cinema_rec_2nd_title_fps_txt;
            case 6:
                return C1007R.string.cinema_rec_2nd_title_wb_txt;
            case 7:
                return C1007R.string.cinema_rec_2nd_title_iso_txt;
            case 8:
                return C1007R.string.cinema_rec_1st_title_iris_txt;
            case 9:
            case 10:
            case 14:
            default:
                return -1;
            case 11:
                return C1007R.string.cinema_rec_2nd_menu_hdr_quality_txt;
            case 12:
                return C1007R.string.cinema_rec_2nd_title_focus_txt;
            case 13:
                return C1007R.string.cinema_rec_2nd_menu_wb_mode_txt;
            case 15:
                return C1007R.string.cinema_rec_2nd_title_lens_stab_txt;
            case 16:
                return C1007R.string.cinema_rec_2nd_menu_metered_manual_txt;
            case 17:
                return C1007R.string.cinema_rec_2nd_menu_histogram_txt;
            case 18:
                return C1007R.string.cinema_rec_1st_peaking_txt;
            case 19:
                return C1007R.string.cinema_rec_1st_peaking_color_txt;
            case 20:
                return C1007R.string.cinema_rec_2nd_title_shutter_txt;
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.configuration.parameters.UserSettingResource$1 */
    static /* synthetic */ class C10211 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$AwbLock */
        static final /* synthetic */ int[] f240xe0ae928b;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps */
        static final /* synthetic */ int[] f241xa3393aef;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$FocusRange */
        static final /* synthetic */ int[] f242x851cb671;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram */
        static final /* synthetic */ int[] f243x967070b8;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris */
        static final /* synthetic */ int[] f244x8f9c03f;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look */
        static final /* synthetic */ int[] f245x8fb12cb;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual */
        static final /* synthetic */ int[] f246xc7166522;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MfHdrMode */
        static final /* synthetic */ int[] f247x46480134;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking */
        static final /* synthetic */ int[] f248xdb74baf7;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$PeakingColor */
        static final /* synthetic */ int[] f249x3bd0c6ac;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoCodec */
        static final /* synthetic */ int[] f250x61f61b87;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoHdr */
        static final /* synthetic */ int[] f251xdacec6a7;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize */
        static final /* synthetic */ int[] f252x7f0f2270;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoStabilizer */
        static final /* synthetic */ int[] f253xc4f89532;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WbMode */
        static final /* synthetic */ int[] f254xc880503a;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance */
        static final /* synthetic */ int[] f255x49f54a9f;

        static {
            int[] iArr = new int[Iso.values().length];
            $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso = iArr;
            try {
                iArr[Iso.ISO_25.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_32.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_40.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_50.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_64.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_80.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_100.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_125.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_160.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_200.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_250.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_320.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_400.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_500.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_640.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_800.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_1000.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_1250.ordinal()] = 18;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_1600.ordinal()] = 19;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_2000.ordinal()] = 20;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_2500.ordinal()] = 21;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[Iso.ISO_3200.ordinal()] = 22;
            } catch (NoSuchFieldError unused22) {
            }
            int[] iArr2 = new int[PeakingColor.values().length];
            f249x3bd0c6ac = iArr2;
            try {
                iArr2[PeakingColor.WHITE.ordinal()] = 1;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                f249x3bd0c6ac[PeakingColor.RED.ordinal()] = 2;
            } catch (NoSuchFieldError unused24) {
            }
            try {
                f249x3bd0c6ac[PeakingColor.YELLOW.ordinal()] = 3;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                f249x3bd0c6ac[PeakingColor.BLUE.ordinal()] = 4;
            } catch (NoSuchFieldError unused26) {
            }
            int[] iArr3 = new int[Peaking.values().length];
            f248xdb74baf7 = iArr3;
            try {
                iArr3[Peaking.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused27) {
            }
            try {
                f248xdb74baf7[Peaking.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused28) {
            }
            int[] iArr4 = new int[Histogram.values().length];
            f243x967070b8 = iArr4;
            try {
                iArr4[Histogram.LUMINANCE.ordinal()] = 1;
            } catch (NoSuchFieldError unused29) {
            }
            try {
                f243x967070b8[Histogram.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused30) {
            }
            int[] iArr5 = new int[MeteredManual.values().length];
            f246xc7166522 = iArr5;
            try {
                iArr5[MeteredManual.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused31) {
            }
            try {
                f246xc7166522[MeteredManual.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused32) {
            }
            int[] iArr6 = new int[VideoStabilizer.values().length];
            f253xc4f89532 = iArr6;
            try {
                iArr6[VideoStabilizer.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused33) {
            }
            try {
                f253xc4f89532[VideoStabilizer.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused34) {
            }
            int[] iArr7 = new int[AwbLock.values().length];
            f240xe0ae928b = iArr7;
            try {
                iArr7[AwbLock.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused35) {
            }
            int[] iArr8 = new int[WbMode.values().length];
            f254xc880503a = iArr8;
            try {
                iArr8[WbMode.TEMPERATURE.ordinal()] = 1;
            } catch (NoSuchFieldError unused36) {
            }
            try {
                f254xc880503a[WbMode.PRESET.ordinal()] = 2;
            } catch (NoSuchFieldError unused37) {
            }
            int[] iArr9 = new int[FocusRange.values().length];
            f242x851cb671 = iArr9;
            try {
                iArr9[FocusRange.AF.ordinal()] = 1;
            } catch (NoSuchFieldError unused38) {
            }
            try {
                f242x851cb671[FocusRange.MF.ordinal()] = 2;
            } catch (NoSuchFieldError unused39) {
            }
            try {
                f242x851cb671[FocusRange.DEFAULT.ordinal()] = 3;
            } catch (NoSuchFieldError unused40) {
            }
            int[] iArr10 = new int[MfHdrMode.values().length];
            f247x46480134 = iArr10;
            try {
                iArr10[MfHdrMode.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused41) {
            }
            try {
                f247x46480134[MfHdrMode.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused42) {
            }
            int[] iArr11 = new int[VideoHdr.values().length];
            f251xdacec6a7 = iArr11;
            try {
                iArr11[VideoHdr.HDR_ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused43) {
            }
            try {
                f251xdacec6a7[VideoHdr.HDR_OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused44) {
            }
            int[] iArr12 = new int[VideoCodec.values().length];
            f250x61f61b87 = iArr12;
            try {
                iArr12[VideoCodec.H265.ordinal()] = 1;
            } catch (NoSuchFieldError unused45) {
            }
            int[] iArr13 = new int[Iris.values().length];
            f244x8f9c03f = iArr13;
            try {
                iArr13[Iris.F_1_6.ordinal()] = 1;
            } catch (NoSuchFieldError unused46) {
            }
            try {
                f244x8f9c03f[Iris.F_1_7.ordinal()] = 2;
            } catch (NoSuchFieldError unused47) {
            }
            try {
                f244x8f9c03f[Iris.F_2_0.ordinal()] = 3;
            } catch (NoSuchFieldError unused48) {
            }
            try {
                f244x8f9c03f[Iris.F_2_2.ordinal()] = 4;
            } catch (NoSuchFieldError unused49) {
            }
            try {
                f244x8f9c03f[Iris.F_2_3.ordinal()] = 5;
            } catch (NoSuchFieldError unused50) {
            }
            try {
                f244x8f9c03f[Iris.F_2_4.ordinal()] = 6;
            } catch (NoSuchFieldError unused51) {
            }
            try {
                f244x8f9c03f[Iris.F_2_8.ordinal()] = 7;
            } catch (NoSuchFieldError unused52) {
            }
            try {
                f244x8f9c03f[Iris.F_4_0.ordinal()] = 8;
            } catch (NoSuchFieldError unused53) {
            }
            int[] iArr14 = new int[WhiteBalance.values().length];
            f255x49f54a9f = iArr14;
            try {
                iArr14[WhiteBalance.INCANDESCENT.ordinal()] = 1;
            } catch (NoSuchFieldError unused54) {
            }
            try {
                f255x49f54a9f[WhiteBalance.FLUORESCENT.ordinal()] = 2;
            } catch (NoSuchFieldError unused55) {
            }
            try {
                f255x49f54a9f[WhiteBalance.DAYLIGHT.ordinal()] = 3;
            } catch (NoSuchFieldError unused56) {
            }
            try {
                f255x49f54a9f[WhiteBalance.CLOUDY_DAYLIGHT.ordinal()] = 4;
            } catch (NoSuchFieldError unused57) {
            }
            try {
                f255x49f54a9f[WhiteBalance.SHADE.ordinal()] = 5;
            } catch (NoSuchFieldError unused58) {
            }
            try {
                f255x49f54a9f[WhiteBalance.AUTO.ordinal()] = 6;
            } catch (NoSuchFieldError unused59) {
            }
            try {
                f255x49f54a9f[WhiteBalance.CUSTOM.ordinal()] = 7;
            } catch (NoSuchFieldError unused60) {
            }
            try {
                f255x49f54a9f[WhiteBalance.CUSTOM2.ordinal()] = 8;
            } catch (NoSuchFieldError unused61) {
            }
            try {
                f255x49f54a9f[WhiteBalance.CUSTOM3.ordinal()] = 9;
            } catch (NoSuchFieldError unused62) {
            }
            try {
                f255x49f54a9f[WhiteBalance.TEMPERATURE1.ordinal()] = 10;
            } catch (NoSuchFieldError unused63) {
            }
            try {
                f255x49f54a9f[WhiteBalance.TEMPERATURE2.ordinal()] = 11;
            } catch (NoSuchFieldError unused64) {
            }
            try {
                f255x49f54a9f[WhiteBalance.TEMPERATURE3.ordinal()] = 12;
            } catch (NoSuchFieldError unused65) {
            }
            int[] iArr15 = new int[CaptureFps.values().length];
            f241xa3393aef = iArr15;
            try {
                iArr15[CaptureFps.CAPTURE_FPS_24.ordinal()] = 1;
            } catch (NoSuchFieldError unused66) {
            }
            try {
                f241xa3393aef[CaptureFps.CAPTURE_FPS_25.ordinal()] = 2;
            } catch (NoSuchFieldError unused67) {
            }
            try {
                f241xa3393aef[CaptureFps.CAPTURE_FPS_30.ordinal()] = 3;
            } catch (NoSuchFieldError unused68) {
            }
            try {
                f241xa3393aef[CaptureFps.CAPTURE_FPS_60.ordinal()] = 4;
            } catch (NoSuchFieldError unused69) {
            }
            try {
                f241xa3393aef[CaptureFps.CAPTURE_FPS_119_88.ordinal()] = 5;
            } catch (NoSuchFieldError unused70) {
            }
            try {
                f241xa3393aef[CaptureFps.CAPTURE_FPS_120.ordinal()] = 6;
            } catch (NoSuchFieldError unused71) {
            }
            int[] iArr16 = new int[Fps.values().length];
            $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps = iArr16;
            try {
                iArr16[Fps.FPS_24.ordinal()] = 1;
            } catch (NoSuchFieldError unused72) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps[Fps.FPS_25.ordinal()] = 2;
            } catch (NoSuchFieldError unused73) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps[Fps.FPS_30.ordinal()] = 3;
            } catch (NoSuchFieldError unused74) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps[Fps.FPS_60.ordinal()] = 4;
            } catch (NoSuchFieldError unused75) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps[Fps.FPS_119_88.ordinal()] = 5;
            } catch (NoSuchFieldError unused76) {
            }
            int[] iArr17 = new int[VideoSize.values().length];
            f252x7f0f2270 = iArr17;
            try {
                iArr17[VideoSize._3840_1644.ordinal()] = 1;
            } catch (NoSuchFieldError unused77) {
            }
            try {
                f252x7f0f2270[VideoSize.UHD.ordinal()] = 2;
            } catch (NoSuchFieldError unused78) {
            }
            try {
                f252x7f0f2270[VideoSize._2520_1080.ordinal()] = 3;
            } catch (NoSuchFieldError unused79) {
            }
            try {
                f252x7f0f2270[VideoSize.QUHD.ordinal()] = 4;
            } catch (NoSuchFieldError unused80) {
            }
            try {
                f252x7f0f2270[VideoSize._3840_2160.ordinal()] = 5;
            } catch (NoSuchFieldError unused81) {
            }
            try {
                f252x7f0f2270[VideoSize._1920_1080.ordinal()] = 6;
            } catch (NoSuchFieldError unused82) {
            }
            int[] iArr18 = new int[UserSettingKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey = iArr18;
            try {
                iArr18[UserSettingKey.LOOK.ordinal()] = 1;
            } catch (NoSuchFieldError unused83) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.LENS.ordinal()] = 2;
            } catch (NoSuchFieldError unused84) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_SIZE.ordinal()] = 3;
            } catch (NoSuchFieldError unused85) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FPS.ordinal()] = 4;
            } catch (NoSuchFieldError unused86) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.CAPTURE_FPS.ordinal()] = 5;
            } catch (NoSuchFieldError unused87) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.WHITE_BALANCE.ordinal()] = 6;
            } catch (NoSuchFieldError unused88) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.ISO.ordinal()] = 7;
            } catch (NoSuchFieldError unused89) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.IRIS.ordinal()] = 8;
            } catch (NoSuchFieldError unused90) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_CODEC.ordinal()] = 9;
            } catch (NoSuchFieldError unused91) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_HDR.ordinal()] = 10;
            } catch (NoSuchFieldError unused92) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_MFHDR.ordinal()] = 11;
            } catch (NoSuchFieldError unused93) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FOCUS_RANGE.ordinal()] = 12;
            } catch (NoSuchFieldError unused94) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.WB_MODE.ordinal()] = 13;
            } catch (NoSuchFieldError unused95) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.AWB_LOCK.ordinal()] = 14;
            } catch (NoSuchFieldError unused96) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_STABILIZER.ordinal()] = 15;
            } catch (NoSuchFieldError unused97) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.METERED_MANUAL.ordinal()] = 16;
            } catch (NoSuchFieldError unused98) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.HISTOGRAM.ordinal()] = 17;
            } catch (NoSuchFieldError unused99) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.PEAKING.ordinal()] = 18;
            } catch (NoSuchFieldError unused100) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.PEAKING_COLOR.ordinal()] = 19;
            } catch (NoSuchFieldError unused101) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.SHUTTER_SPEED.ordinal()] = 20;
            } catch (NoSuchFieldError unused102) {
            }
            int[] iArr19 = new int[Look.values().length];
            f245x8fb12cb = iArr19;
            try {
                iArr19[Look.LOOK_01.ordinal()] = 1;
            } catch (NoSuchFieldError unused103) {
            }
            try {
                f245x8fb12cb[Look.LOOK_02.ordinal()] = 2;
            } catch (NoSuchFieldError unused104) {
            }
            try {
                f245x8fb12cb[Look.LOOK_03.ordinal()] = 3;
            } catch (NoSuchFieldError unused105) {
            }
            try {
                f245x8fb12cb[Look.LOOK_04.ordinal()] = 4;
            } catch (NoSuchFieldError unused106) {
            }
            try {
                f245x8fb12cb[Look.LOOK_05.ordinal()] = 5;
            } catch (NoSuchFieldError unused107) {
            }
            try {
                f245x8fb12cb[Look.LOOK_06.ordinal()] = 6;
            } catch (NoSuchFieldError unused108) {
            }
            try {
                f245x8fb12cb[Look.LOOK_07.ordinal()] = 7;
            } catch (NoSuchFieldError unused109) {
            }
            try {
                f245x8fb12cb[Look.LOOK_08.ordinal()] = 8;
            } catch (NoSuchFieldError unused110) {
            }
            try {
                f245x8fb12cb[Look.OFF.ordinal()] = 9;
            } catch (NoSuchFieldError unused111) {
            }
        }
    }

    private static int getIsoIntValueStringId(Iso iso) {
        switch (C10211.$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso[iso.ordinal()]) {
            case 1:
                return C1007R.string.cinema_rec_strings_iso_25_txt;
            case 2:
                return C1007R.string.cinema_rec_strings_iso_32_txt;
            case 3:
                return C1007R.string.cinema_rec_strings_iso_40_txt;
            case 4:
                return C1007R.string.cinema_rec_strings_iso_50_txt;
            case 5:
                return C1007R.string.cinema_rec_strings_iso_64_txt;
            case 6:
                return C1007R.string.cinema_rec_strings_iso_80_txt;
            case 7:
                return C1007R.string.cinema_rec_strings_iso_100_txt;
            case 8:
                return C1007R.string.cinema_rec_strings_iso_125_txt;
            case 9:
                return C1007R.string.cinema_rec_strings_iso_160_txt;
            case 10:
                return C1007R.string.cinema_rec_strings_iso_200_txt;
            case 11:
                return C1007R.string.cinema_rec_strings_iso_250_txt;
            case 12:
                return C1007R.string.cinema_rec_strings_iso_320_txt;
            case 13:
                return C1007R.string.cinema_rec_strings_iso_400_txt;
            case 14:
                return C1007R.string.cinema_rec_strings_iso_500_txt;
            case 15:
                return C1007R.string.cinema_rec_strings_iso_640_txt;
            case 16:
                return C1007R.string.cinema_rec_strings_iso_800_txt;
            case 17:
                return C1007R.string.cinema_rec_strings_iso_1000_txt;
            case 18:
                return C1007R.string.cinema_rec_strings_iso_1250_txt;
            case 19:
                return C1007R.string.cinema_rec_strings_iso_1600_txt;
            case 20:
                return C1007R.string.cinema_rec_strings_iso_2000_txt;
            case 21:
                return C1007R.string.cinema_rec_strings_iso_2500_txt;
            case 22:
                return C1007R.string.cinema_rec_strings_iso_3200_txt;
            default:
                return -1;
        }
    }
}
