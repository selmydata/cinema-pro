package com.sonymobile.cinemapro.configuration.parameters;

import android.text.TextUtils;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public enum VideoHdr implements UserSettingBooleanValue {
    HDR_ON(-1, -1, CameraParameters.VIDEO_HDR_ON),
    HDR_OFF(-1, -1, "off");

    private static final int sParameterTextId = -1;
    private final int mIconId;
    private final int mTextId;
    private final String mValue;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    VideoHdr(int i, int i2, String str) {
        this.mIconId = i;
        this.mTextId = i2;
        this.mValue = str;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.VIDEO_HDR;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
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
        return this.mValue;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingBooleanValue
    public boolean getBooleanValue() {
        return this == HDR_ON;
    }

    public static VideoHdr valueOf(CapturingMode capturingMode, String str) {
        if (TextUtils.isEmpty(str)) {
            if (CamLog.DEBUG) {
                CamLog.m77d("value is empty.");
            }
            return null;
        }
        try {
            for (VideoHdr videoHdr : getOptions(capturingMode)) {
                if (videoHdr == valueOf(str)) {
                    return videoHdr;
                }
            }
        } catch (IllegalArgumentException unused) {
            CamLog.m79e("Argument value does not exist in enum. value = [ " + str + " ]");
        }
        return null;
    }

    public static VideoHdr[] getOptions(CapturingMode capturingMode) {
        ArrayList arrayList = new ArrayList();
        if (PlatformCapability.isVideoHdrSupported(CameraInfoUtil.getCameraId(capturingMode))) {
            arrayList.add(HDR_ON);
        }
        arrayList.add(HDR_OFF);
        return (VideoHdr[]) arrayList.toArray(new VideoHdr[0]);
    }

    public static VideoHdr getDefaultValue(CapturingMode capturingMode) {
        if (PlatformCapability.isVideoHdrSupported(CameraInfoUtil.getCameraId(capturingMode))) {
            return HDR_ON;
        }
        return HDR_OFF;
    }
}
