package com.sonymobile.cinemapro.setting.parameters;

/* JADX INFO: loaded from: classes.dex */
public enum FrameLine {
    _2_39_1(0.41841003f),
    _2_00_1(0.5f),
    _16_9(0.5625f),
    _4_3(0.75f),
    OFF(-1.0f);

    private final float mAspectRatio;

    FrameLine(float f) {
        this.mAspectRatio = f;
    }

    public float getAspectRatio() {
        return this.mAspectRatio;
    }
}
