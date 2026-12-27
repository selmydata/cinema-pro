package com.sonymobile.cinemapro.setting.parameters;

/* JADX INFO: loaded from: classes.dex */
public enum FocusSpeed {
    _100(0.1f),
    _500(0.5f),
    _1000(1.0f),
    _1500(1.5f),
    _2000(2.0f),
    _2500(2.5f),
    _3000(3.0f);

    private final float mFocusSpeedValue;

    FocusSpeed(float f) {
        this.mFocusSpeedValue = f;
    }

    public float getFocusSpeedValue() {
        return this.mFocusSpeedValue;
    }
}
