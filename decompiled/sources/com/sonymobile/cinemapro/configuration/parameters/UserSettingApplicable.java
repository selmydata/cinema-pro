package com.sonymobile.cinemapro.configuration.parameters;

/* JADX INFO: loaded from: classes.dex */
public interface UserSettingApplicable {
    void commit();

    void set(AwbLock awbLock);

    void set(CaptureFps captureFps);

    void set(CapturingMode capturingMode);

    void set(FocusMode focusMode);

    void set(FocusRange focusRange);

    void set(Fps fps);

    void set(Histogram histogram);

    void set(Iris iris);

    void set(Iso iso);

    void set(Lens lens);

    void set(Look look);

    void set(MeteredManual meteredManual);

    void set(MfHdrMode mfHdrMode);

    void set(Peaking peaking);

    void set(PeakingColor peakingColor);

    void set(ShutterSpeed shutterSpeed);

    void set(VideoCodec videoCodec);

    void set(VideoHdr videoHdr);

    void set(VideoSize videoSize);

    void set(VideoStabilizer videoStabilizer);

    void set(WbMode wbMode);

    void set(WhiteBalance whiteBalance);

    void set(ZoomRatio zoomRatio);
}
