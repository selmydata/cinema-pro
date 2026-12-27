package com.sonymobile.cinemapro.configuration.parameters;

import android.text.TextUtils;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.UserSettingKey;

/* JADX INFO: loaded from: classes.dex */
public enum VideoCodec implements UserSettingValue {
    H264(-1, -1),
    H265(-1, -1);

    private static final String TAG = "VideoCodec";
    private static final int sParameterTextId = -1;
    private final int mIconId;
    private final int mTextId;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    VideoCodec(int i, int i2) {
        this.mIconId = i;
        this.mTextId = i2;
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
        return toString();
    }

    public static VideoCodec value(String str) {
        if (TextUtils.isEmpty(str)) {
            if (CamLog.DEBUG) {
                CamLog.m77d("value is empty.");
            }
            return null;
        }
        try {
            for (VideoCodec videoCodec : getOptions()) {
                if (videoCodec == valueOf(str)) {
                    return videoCodec;
                }
            }
        } catch (IllegalArgumentException unused) {
            CamLog.m79e("Argument value does not exist in enum. value = [ " + str + " ]");
        }
        return null;
    }

    public static VideoCodec[] getOptions() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("getOptions : H264, H265");
        }
        return new VideoCodec[]{H264, H265};
    }

    public static VideoCodec getDefaultValue() {
        return H265;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.VIDEO_CODEC;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }
}
