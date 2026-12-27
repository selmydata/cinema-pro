package com.sonymobile.cinemapro.setting.parameters;

import com.sonymobile.cinemapro.C1007R;

/* JADX INFO: loaded from: classes.dex */
public class CinemaSettingResource {
    public static int getShortStringResId(RecordButtonPosition recordButtonPosition) {
        int i = C11641.f278xb81fbeb2[recordButtonPosition.ordinal()];
        if (i == 1) {
            return C1007R.string.cinema_rec_2nd_menu_rec_position_lower_long_txt;
        }
        if (i != 2) {
            return -1;
        }
        return C1007R.string.cinema_rec_2nd_menu_rec_position_upper_txt;
    }

    public static int getShortStringResId(AudioLevel audioLevel) {
        switch (C11641.f276x72122a54[audioLevel.ordinal()]) {
            case 1:
                return C1007R.string.cinema_rec_audio_value_0_txt;
            case 2:
                return C1007R.string.cinema_rec_audio_value_1_txt;
            case 3:
                return C1007R.string.cinema_rec_audio_value_2_txt;
            case 4:
                return C1007R.string.cinema_rec_audio_value_3_txt;
            case 5:
                return C1007R.string.cinema_rec_audio_value_4_txt;
            case 6:
                return C1007R.string.cinema_rec_audio_value_5_txt;
            case 7:
                return C1007R.string.cinema_rec_audio_value_6_txt;
            case 8:
                return C1007R.string.cinema_rec_audio_value_7_txt;
            case 9:
                return C1007R.string.cinema_rec_audio_value_8_txt;
            case 10:
                return C1007R.string.cinema_rec_audio_value_9_txt;
            case 11:
                return C1007R.string.cinema_rec_audio_value_10_txt;
            default:
                return -1;
        }
    }

    public static int getShortStringResId(FrameLine frameLine) {
        int i = C11641.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[frameLine.ordinal()];
        if (i == 1) {
            return C1007R.string.cinema_rec_1st_value_frame_239_1_txt;
        }
        if (i == 2) {
            return C1007R.string.cinema_rec_1st_value_frame_200_1_txt;
        }
        if (i == 3) {
            return C1007R.string.cinema_rec_1st_value_frame_16_9_txt;
        }
        if (i == 4) {
            return C1007R.string.cinema_rec_1st_value_frame_4_3_txt;
        }
        if (i != 5) {
            return -1;
        }
        return C1007R.string.cinema_rec_common_value_off_txt;
    }

    public static int getShortStringResId(GridLine gridLine) {
        int i = C11641.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine[gridLine.ordinal()];
        if (i == 1) {
            return C1007R.string.cinema_rec_common_value_on_txt;
        }
        if (i != 2) {
            return -1;
        }
        return C1007R.string.cinema_rec_common_value_off_txt;
    }

    public static int getShortStringResId(FocusSpeed focusSpeed) {
        switch (C11641.f277xd80b2755[focusSpeed.ordinal()]) {
            case 1:
                return C1007R.string.cinema_rec_3rd_value_focus_speed_0_1_txt;
            case 2:
                return C1007R.string.cinema_rec_3rd_value_focus_speed_0_5_txt;
            case 3:
                return C1007R.string.cinema_rec_3rd_value_focus_speed_1_0_txt;
            case 4:
                return C1007R.string.cinema_rec_3rd_value_focus_speed_1_5_txt;
            case 5:
                return C1007R.string.cinema_rec_3rd_value_focus_speed_2_0_txt;
            case 6:
                return C1007R.string.cinema_rec_3rd_value_focus_speed_2_5_txt;
            case 7:
                return C1007R.string.cinema_rec_3rd_value_focus_speed_3_0_txt;
            default:
                return -1;
        }
    }

    public static int getShortStringResId(Mic mic) {
        int i = C11641.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic[mic.ordinal()];
        if (i == 1) {
            return C1007R.string.cinema_rec_audio_mic_value_rear_txt;
        }
        if (i != 2) {
            return -1;
        }
        return C1007R.string.cinema_rec_audio_mic_value_lr_txt;
    }

    public static int getShortStringResId(CameraKey cameraKey) {
        int i = C11641.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey[cameraKey.ordinal()];
        if (i == 1) {
            return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_camera_rec_txt;
        }
        if (i == 2) {
            return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_camera_grab_txt;
        }
        if (i != 3) {
            return -1;
        }
        return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_camera_no_txt;
    }

    public static int getShortStringResId(VolumeKey volumeKey) {
        int i = C11641.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[volumeKey.ordinal()];
        if (i == 1) {
            return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_vol_rec_txt;
        }
        if (i == 2) {
            return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_vol_volume_txt;
        }
        if (i == 3) {
            return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_vol_focus_txt;
        }
        if (i == 4) {
            return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_vol_zoom_txt;
        }
        if (i != 5) {
            return -1;
        }
        return C1007R.string.cinema_rec_2nd_menu_rec_hw_assign_vol_no_txt;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.setting.parameters.CinemaSettingResource$1 */
    static /* synthetic */ class C11641 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel */
        static final /* synthetic */ int[] f276x72122a54;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed */
        static final /* synthetic */ int[] f277xd80b2755;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition */
        static final /* synthetic */ int[] f278xb81fbeb2;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RemainingMemoryFormat */
        static final /* synthetic */ int[] f279x310278a8;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey;

        static {
            int[] iArr = new int[RemainingMemoryFormat.values().length];
            f279x310278a8 = iArr;
            try {
                iArr[RemainingMemoryFormat.CAPACITY.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f279x310278a8[RemainingMemoryFormat.TIME.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            int[] iArr2 = new int[VolumeKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey = iArr2;
            try {
                iArr2[VolumeKey.RECORDING.ordinal()] = 1;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.VOLUME.ordinal()] = 2;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.FOCUS.ordinal()] = 3;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.ZOOM.ordinal()] = 4;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.OFF.ordinal()] = 5;
            } catch (NoSuchFieldError unused7) {
            }
            int[] iArr3 = new int[CameraKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey = iArr3;
            try {
                iArr3[CameraKey.RECORDING.ordinal()] = 1;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey[CameraKey.GRAB.ordinal()] = 2;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey[CameraKey.OFF.ordinal()] = 3;
            } catch (NoSuchFieldError unused10) {
            }
            int[] iArr4 = new int[Mic.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic = iArr4;
            try {
                iArr4[Mic.REAR.ordinal()] = 1;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic[Mic.LR.ordinal()] = 2;
            } catch (NoSuchFieldError unused12) {
            }
            int[] iArr5 = new int[FocusSpeed.values().length];
            f277xd80b2755 = iArr5;
            try {
                iArr5[FocusSpeed._100.ordinal()] = 1;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                f277xd80b2755[FocusSpeed._500.ordinal()] = 2;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                f277xd80b2755[FocusSpeed._1000.ordinal()] = 3;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                f277xd80b2755[FocusSpeed._1500.ordinal()] = 4;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                f277xd80b2755[FocusSpeed._2000.ordinal()] = 5;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                f277xd80b2755[FocusSpeed._2500.ordinal()] = 6;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                f277xd80b2755[FocusSpeed._3000.ordinal()] = 7;
            } catch (NoSuchFieldError unused19) {
            }
            int[] iArr6 = new int[GridLine.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine = iArr6;
            try {
                iArr6[GridLine.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine[GridLine.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused21) {
            }
            int[] iArr7 = new int[FrameLine.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine = iArr7;
            try {
                iArr7[FrameLine._2_39_1.ordinal()] = 1;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[FrameLine._2_00_1.ordinal()] = 2;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[FrameLine._16_9.ordinal()] = 3;
            } catch (NoSuchFieldError unused24) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[FrameLine._4_3.ordinal()] = 4;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine[FrameLine.OFF.ordinal()] = 5;
            } catch (NoSuchFieldError unused26) {
            }
            int[] iArr8 = new int[AudioLevel.values().length];
            f276x72122a54 = iArr8;
            try {
                iArr8[AudioLevel.LEVEL_0.ordinal()] = 1;
            } catch (NoSuchFieldError unused27) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_1.ordinal()] = 2;
            } catch (NoSuchFieldError unused28) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_2.ordinal()] = 3;
            } catch (NoSuchFieldError unused29) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_3.ordinal()] = 4;
            } catch (NoSuchFieldError unused30) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_4.ordinal()] = 5;
            } catch (NoSuchFieldError unused31) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_5.ordinal()] = 6;
            } catch (NoSuchFieldError unused32) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_6.ordinal()] = 7;
            } catch (NoSuchFieldError unused33) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_7.ordinal()] = 8;
            } catch (NoSuchFieldError unused34) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_8.ordinal()] = 9;
            } catch (NoSuchFieldError unused35) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_9.ordinal()] = 10;
            } catch (NoSuchFieldError unused36) {
            }
            try {
                f276x72122a54[AudioLevel.LEVEL_10.ordinal()] = 11;
            } catch (NoSuchFieldError unused37) {
            }
            int[] iArr9 = new int[RecordButtonPosition.values().length];
            f278xb81fbeb2 = iArr9;
            try {
                iArr9[RecordButtonPosition.LOWER.ordinal()] = 1;
            } catch (NoSuchFieldError unused38) {
            }
            try {
                f278xb81fbeb2[RecordButtonPosition.UPPER.ordinal()] = 2;
            } catch (NoSuchFieldError unused39) {
            }
        }
    }

    public static int getShortStringResId(RemainingMemoryFormat remainingMemoryFormat) {
        int i = C11641.f279x310278a8[remainingMemoryFormat.ordinal()];
        if (i == 1) {
            return C1007R.string.cinema_rec_2nd_menu_remaining_memory_capacity_txt;
        }
        if (i != 2) {
            return -1;
        }
        return C1007R.string.cinema_rec_2nd_menu_remaining_memory_time_txt;
    }
}
