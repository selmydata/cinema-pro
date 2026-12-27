package com.sonymobile.cinemapro.parameter;

import android.content.Context;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.VideoCodec;
import java.util.EnumMap;

/* JADX INFO: loaded from: classes.dex */
public class VideoParameters extends MainParameters {
    @Override // com.sonymobile.cinemapro.parameter.Parameters
    protected void prepare() {
    }

    @Override // com.sonymobile.cinemapro.parameter.Parameters
    protected void updateSelectability() {
    }

    public VideoParameters(Context context, CapturingMode capturingMode, ModeIndependentParams modeIndependentParams) {
        super(context, capturingMode, modeIndependentParams);
    }

    @Override // com.sonymobile.cinemapro.parameter.Parameters
    public EnumMap<UserSettingKey, UserSettingValue> getTargetParameters() {
        EnumMap<UserSettingKey, UserSettingValue> enumMap = new EnumMap<>(UserSettingKey.class);
        for (UserSettingKey userSettingKey : this.mHolders.keySet()) {
            UserSettingValue userSettingValue = this.mHolders.get(userSettingKey).get();
            if (userSettingValue == null) {
                CamLog.m77d("[" + getClass().getSimpleName() + "] getTargetParameters() invalid value of key: " + userSettingKey);
            }
            enumMap.put(userSettingKey, userSettingValue);
        }
        return enumMap;
    }

    @Override // com.sonymobile.cinemapro.parameter.Parameters, com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
    public void set(VideoCodec videoCodec) {
        this.mCapturingModeParams.mVideoCodec.set(videoCodec);
    }
}
