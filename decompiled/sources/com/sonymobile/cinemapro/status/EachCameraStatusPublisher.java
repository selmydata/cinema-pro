package com.sonymobile.cinemapro.status;

import android.content.Context;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.status.eachcamera.DeviceStatus;
import com.sonymobile.cinemapro.status.eachcamera.Hdr;
import com.sonymobile.cinemapro.status.eachcamera.Metadata;
import com.sonymobile.cinemapro.status.eachcamera.PhotoLight;
import com.sonymobile.cinemapro.status.eachcamera.PreviewMaxFps;
import com.sonymobile.cinemapro.status.eachcamera.PreviewResolution;
import com.sonymobile.cinemapro.status.eachcamera.VideoNoiseReduction;
import com.sonymobile.cinemapro.status.eachcamera.VideoRecordingFps;
import com.sonymobile.cinemapro.status.eachcamera.VideoResolution;
import com.sonymobile.cinemapro.status.eachcamera.VideoStabilizerStatus;

/* JADX INFO: loaded from: classes.dex */
public class EachCameraStatusPublisher extends CameraStatusPublisher<EachCameraStatusValue> {
    private static final String KEY_PREFIX_BACK = "camera0_";
    private final String mKeyPrefix;

    public EachCameraStatusPublisher(Context context, CameraInfo.CameraId cameraId) {
        super(context);
        this.mKeyPrefix = KEY_PREFIX_BACK;
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusPublisher
    public CameraStatusPublisher<EachCameraStatusValue> putDefaultAll() {
        put(new DeviceStatus(DeviceStatus.DEFAULT_VALUE));
        put(new PreviewResolution(PreviewResolution.DEFAULT_VALUE));
        put(new VideoResolution(VideoResolution.DEFAULT_VALUE));
        put(new PreviewMaxFps(0));
        put(new VideoRecordingFps(0));
        put(new VideoStabilizerStatus(VideoStabilizerStatus.DEFAULT_VALUE));
        put(new PhotoLight(PhotoLight.DEFAULT_VALUE));
        put(new VideoNoiseReduction(VideoNoiseReduction.DEFAULT_VALUE));
        put(new Metadata(Metadata.DEFAULT_VALUE));
        put(new Hdr(Hdr.Value.OFF));
        return this;
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusPublisher
    protected String keyPrefix() {
        return this.mKeyPrefix;
    }
}
