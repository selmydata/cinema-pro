package com.sonymobile.cinemapro.keytranslator;

import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.parameters.CameraKey;
import com.sonymobile.cinemapro.setting.parameters.VolumeKey;

/* JADX INFO: loaded from: classes.dex */
public class KeyEventTranslator {

    public enum TranslatedKeyCode {
        NONE,
        RECORDING,
        GRAB,
        VOLUME,
        OFF,
        BACK,
        ENTER,
        MENU,
        FOCUS,
        MANUAL_FOCUS_UP,
        MANUAL_FOCUS_DOWN,
        ZOOM_UP,
        ZOOM_DOWN
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.keytranslator.KeyEventTranslator$1 */
    static /* synthetic */ class C10831 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey;

        static {
            int[] iArr = new int[VolumeKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey = iArr;
            try {
                iArr[VolumeKey.RECORDING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.VOLUME.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.FOCUS.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.ZOOM.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[VolumeKey.OFF.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            int[] iArr2 = new int[CameraKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey = iArr2;
            try {
                iArr2[CameraKey.RECORDING.ordinal()] = 1;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey[CameraKey.GRAB.ordinal()] = 2;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey[CameraKey.OFF.ordinal()] = 3;
            } catch (NoSuchFieldError unused8) {
            }
        }
    }

    public static TranslatedKeyCode translateKeyCode(int i) {
        if (i == 4) {
            return TranslatedKeyCode.BACK;
        }
        if (i != 27) {
            if (i != 66) {
                if (i == 80) {
                    return TranslatedKeyCode.FOCUS;
                }
                if (i != 82) {
                    switch (i) {
                        case 23:
                            break;
                        case 24:
                        case 25:
                            VolumeKey volumeKey = (VolumeKey) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_VOLUME_KEY);
                            if (volumeKey == null) {
                                return TranslatedKeyCode.OFF;
                            }
                            int i2 = C10831.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey[volumeKey.ordinal()];
                            if (i2 == 1) {
                                TranslatedKeyCode translatedKeyCode = TranslatedKeyCode.RECORDING;
                                ResearchUtil.getInstance().setCaptureTrigger(Event.CaptureTrigger.VOLUME_KEY.toString());
                                return translatedKeyCode;
                            }
                            if (i2 == 2) {
                                return TranslatedKeyCode.VOLUME;
                            }
                            if (i2 == 3) {
                                if (i == 25) {
                                    return TranslatedKeyCode.MANUAL_FOCUS_DOWN;
                                }
                                return TranslatedKeyCode.MANUAL_FOCUS_UP;
                            }
                            if (i2 == 4) {
                                if (i == 25) {
                                    return TranslatedKeyCode.ZOOM_DOWN;
                                }
                                return TranslatedKeyCode.ZOOM_UP;
                            }
                            if (i2 == 5) {
                                return TranslatedKeyCode.OFF;
                            }
                            CamLog.m79e("Volume key parameter is invalid state.");
                            return TranslatedKeyCode.OFF;
                        default:
                            return TranslatedKeyCode.NONE;
                    }
                } else {
                    return TranslatedKeyCode.MENU;
                }
            }
            return TranslatedKeyCode.ENTER;
        }
        CameraKey cameraKey = (CameraKey) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_CAMERA_KEY);
        if (cameraKey == null) {
            TranslatedKeyCode translatedKeyCode2 = TranslatedKeyCode.RECORDING;
            ResearchUtil.getInstance().setCaptureTrigger(Event.CaptureTrigger.CAMERA_KEY.toString());
            return translatedKeyCode2;
        }
        int i3 = C10831.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey[cameraKey.ordinal()];
        if (i3 == 1) {
            TranslatedKeyCode translatedKeyCode3 = TranslatedKeyCode.RECORDING;
            ResearchUtil.getInstance().setCaptureTrigger(Event.CaptureTrigger.CAMERA_KEY.toString());
            return translatedKeyCode3;
        }
        if (i3 == 2) {
            TranslatedKeyCode translatedKeyCode4 = TranslatedKeyCode.GRAB;
            ResearchUtil.getInstance().setCaptureTrigger(Event.CaptureTrigger.CAMERA_KEY.toString());
            return translatedKeyCode4;
        }
        if (i3 == 3) {
            return TranslatedKeyCode.OFF;
        }
        CamLog.m79e("Camera key parameter is invalid state.");
        return TranslatedKeyCode.RECORDING;
    }
}
