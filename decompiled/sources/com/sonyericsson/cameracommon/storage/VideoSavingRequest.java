package com.sonyericsson.cameracommon.storage;

import com.sonyericsson.cameracommon.mediasaving.takenstatus.TakenStatusCommon;
import com.sonyericsson.cameracommon.mediasaving.takenstatus.TakenStatusVideo;
import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
public class VideoSavingRequest extends SavingRequest {
    public static final String TAG = "VideoSavingRequest";
    public final TakenStatusVideo video;

    public VideoSavingRequest(TakenStatusCommon takenStatusCommon, TakenStatusVideo takenStatusVideo) {
        super(takenStatusCommon);
        this.video = takenStatusVideo;
        if (CamLog.VERBOSE) {
            CamLog.m77d("VideoSavingRequest: at created.");
        }
        log();
    }

    public VideoSavingRequest(VideoSavingRequest videoSavingRequest) {
        super(videoSavingRequest);
        this.video = new TakenStatusVideo(videoSavingRequest.video.maxDurationMills, videoSavingRequest.video.maxFileSizeBytes);
    }

    public long getDuration() {
        return this.video.mDuration;
    }

    public void setDuration(long j) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("setDuration: " + j);
        }
        this.video.mDuration = j;
    }

    @Override // com.sonyericsson.cameracommon.storage.SavingRequest
    public void log() {
        super.log();
        this.video.log();
    }
}
