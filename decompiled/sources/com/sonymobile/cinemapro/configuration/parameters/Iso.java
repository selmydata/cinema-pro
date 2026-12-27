package com.sonymobile.cinemapro.configuration.parameters;

import android.util.Range;
import androidx.recyclerview.widget.ItemTouchHelper;
import com.sonyericsson.album.video.player.controller.MediaPlayerHandler;
import com.sonyericsson.mediaextra.provider.MediaExtraStore;
import com.sonymobile.android.media.MediaRecorder;
import com.sonymobile.cinemapro.Constants;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public enum Iso implements UserSettingValue {
    ISO_AUTO(-1, -1, "auto", -1),
    ISO_25(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 25),
    ISO_32(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 32),
    ISO_40(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 40),
    ISO_50(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 50),
    ISO_64(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 64),
    ISO_80(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 80),
    ISO_100(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 100),
    ISO_125(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, MediaPlayerHandler.MSG_ON_MEDIA_PLAYBACK_CONTROL_ACTION),
    ISO_160(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 160),
    ISO_200(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 200),
    ISO_250(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, ItemTouchHelper.Callback.DEFAULT_SWIPE_ANIMATION_DURATION),
    ISO_320(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 320),
    ISO_400(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, MediaExtraStore.SensMeChannelInfo.TYPE_UPBEAT),
    ISO_500(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 500),
    ISO_640(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 640),
    ISO_800(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 800),
    ISO_1000(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 1000),
    ISO_1250(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 1250),
    ISO_1600(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, Constants.WAITING_TIME_STOP_REC),
    ISO_2000(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, MediaRecorder.MEDIA_RECORDER_TRACK_INFO_LIST_END),
    ISO_2500(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, Constants.TIMEOUT_ZOOM_MESSAGE),
    ISO_3200(-1, -1, CameraParameters.AE_MODE_ISO_PRIO, 3200);

    public static final String TAG = "Iso";
    private static int mIndexOfDefault = 1;
    private static final int sParameterTextId = -1;
    private final String mAeMode;
    private final int mIconId;
    private final int mIsoValue;
    private final int mTextId;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    Iso(int i, int i2, String str, int i3) {
        this.mIconId = i;
        this.mTextId = i2;
        this.mAeMode = str;
        this.mIsoValue = i3;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.ISO;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getIconId() {
        return this.mIconId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getTextId() {
        return this.mTextId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getValue() {
        return this.mAeMode;
    }

    public int getIsoValue() {
        return this.mIsoValue;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    public static int getIndexOfDefault() {
        return mIndexOfDefault;
    }

    public static Iso[] getOptions(CapturingMode capturingMode) {
        ArrayList arrayList = new ArrayList();
        if (PlatformCapability.isPrepared()) {
            List<String> list = PlatformCapability.getCameraCapability(CameraInfoUtil.getCameraId(capturingMode)).f288AE.get();
            if (list.isEmpty()) {
                return (Iso[]) arrayList.toArray(new Iso[0]);
            }
            Iso iso = ISO_AUTO;
            if (list.contains(iso.getValue())) {
                arrayList.add(iso);
            }
            Range<Integer> supportedIsoRange = PlatformCapability.getSupportedIsoRange(CameraInfoUtil.getCameraId(capturingMode), CameraInfoUtil.isHybridZoomSupported(capturingMode));
            for (Iso iso2 : values()) {
                if (iso2.getIsoValue() >= ((Integer) supportedIsoRange.getLower()).intValue() && iso2.getIsoValue() <= ((Integer) supportedIsoRange.getUpper()).intValue()) {
                    arrayList.add(iso2);
                    if (iso2.getIsoValue() <= getDefaultValue().getIsoValue()) {
                        mIndexOfDefault = arrayList.size() - 1;
                    }
                }
            }
        } else {
            arrayList.add(ISO_100);
        }
        return (Iso[]) arrayList.toArray(new Iso[0]);
    }

    public static Iso getDefaultValue() {
        return ISO_100;
    }

    public static Iso adjustToSupportedValue(Iso iso, Iso[] isoArr) {
        Iso iso2 = ISO_AUTO;
        if ((iso == iso2 || isoArr.length == 1) && isoArr[0] == iso2) {
            return iso2;
        }
        char c = isoArr[0] == iso2 ? (char) 1 : (char) 0;
        if (iso.getIsoValue() < isoArr[c].getIsoValue()) {
            return isoArr[c];
        }
        return iso.getIsoValue() > isoArr[isoArr.length - 1].getIsoValue() ? isoArr[isoArr.length - 1] : iso;
    }
}
