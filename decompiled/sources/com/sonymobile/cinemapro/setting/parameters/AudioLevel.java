package com.sonymobile.cinemapro.setting.parameters;

/* JADX INFO: loaded from: classes.dex */
public enum AudioLevel {
    LEVEL_0(-78.0d),
    LEVEL_1(-53.53d),
    LEVEL_2(-30.0d),
    LEVEL_3(-19.87d),
    LEVEL_4(-10.13d),
    LEVEL_5(0.0d),
    LEVEL_6(2.36d),
    LEVEL_7(4.82d),
    LEVEL_8(7.18d),
    LEVEL_9(9.64d),
    LEVEL_10(12.0d);

    private final double mAudioLevelValue;
    private final double mMultiplyingFactor;

    AudioLevel(double d) {
        this.mAudioLevelValue = d;
        this.mMultiplyingFactor = Math.pow(10.0d, d / 20.0d);
    }

    public double getAudioLevelValue() {
        return this.mAudioLevelValue;
    }

    public double getMultiplyingFactor() {
        return this.mMultiplyingFactor;
    }
}
