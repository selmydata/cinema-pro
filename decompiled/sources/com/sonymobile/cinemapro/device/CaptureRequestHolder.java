package com.sonymobile.cinemapro.device;

import android.graphics.Rect;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CaptureRequest;
import android.view.Surface;
import com.sonymobile.camera.device.SomcCaptureRequestKeys;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.locks.ReadWriteLock;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public class CaptureRequestHolder {
    private static final String TAG = "CaptureRequestHolder";
    private final ReadWriteLock mReadWriteLock = new ReentrantReadWriteLock(true);
    private final Map<CaptureRequest.Key<?>, Object> mCaptureRequests = new HashMap();

    void setDefault(CameraInfo.CameraId cameraId) {
        clear();
        Rect activeArraySize = PlatformCapability.getActiveArraySize(cameraId);
        set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER_AREA, new int[]{activeArraySize.left, activeArraySize.top, activeArraySize.right, activeArraySize.bottom});
        set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_FACE_SELECT_TRIGGER, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_FACE_SELECT_TRIGGER_AREA, new int[]{activeArraySize.left, activeArraySize.top, activeArraySize.right, activeArraySize.bottom});
        set(CaptureRequest.STATISTICS_FACE_DETECT_MODE, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_FACE_SMILE_SCORES_MODE, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_SCENE_DETECT_MODE, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_CONDITION_DETECT_MODE, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AE_MODE, 1);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AE_REGION_MODE, 3);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AF_REGION_MODE, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_AB, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_GM, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_STILL_SKIN_SMOOTH_LEVEL, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_STILL_HDR_MODE, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_POWER_SAVE_MODE, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_EXPOSURE_TIME_LIMIT, Long.valueOf(PlatformCapability.getMinExposureTimeLimit(cameraId)));
        set(CaptureRequest.SENSOR_SENSITIVITY, (Integer) PlatformCapability.getSupportedIsoRange(cameraId, false).getLower());
        set(CaptureRequest.SENSOR_EXPOSURE_TIME, Long.valueOf(PlatformCapability.getMaxShutterSpeed(cameraId)));
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_FUSION_MODE, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_LOGICAL_MULTI_CAMERA_MODE, 0);
        set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_CINEMA_PROFILE, 0);
        if (PlatformCapability.isHistogramSupported(cameraId)) {
            set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_HISTOGRAM_MODE, 0);
        }
        if (PlatformCapability.isMultiFrameHdrModeSupported(cameraId)) {
            set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_VIDEO_MULTI_FRAME_HDR_MODE, 0);
        }
        if (PlatformCapability.isPeakingSupported(cameraId)) {
            set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_PEAKING_MODE, 0);
            set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_PEAKING_LEVEL, 1);
        }
        if (PlatformCapability.isVideoSensitivitySmoothingModeSupported(cameraId)) {
            set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_VIDEO_SENSITIVITY_SMOOTHING_MODE, 0);
        }
        if (PlatformCapability.isHybridZoomSupported(cameraId)) {
            set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_HYBRID_ZOOM_MODE, 0);
        }
    }

    public synchronized CaptureRequestHolder copy() {
        CaptureRequestHolder captureRequestHolder;
        captureRequestHolder = new CaptureRequestHolder();
        captureRequestHolder.mCaptureRequests.putAll(this.mCaptureRequests);
        return captureRequestHolder;
    }

    public synchronized CaptureRequestHolder deepCopy() {
        CaptureRequestHolder captureRequestHolder;
        captureRequestHolder = new CaptureRequestHolder();
        this.mReadWriteLock.writeLock().lock();
        try {
            for (CaptureRequest.Key<?> key : this.mCaptureRequests.keySet()) {
                captureRequestHolder.mCaptureRequests.put(key, this.mCaptureRequests.get(key));
            }
            this.mReadWriteLock.writeLock().unlock();
        } catch (Throwable th) {
            this.mReadWriteLock.writeLock().unlock();
            throw th;
        }
        return captureRequestHolder;
    }

    private synchronized void clear() {
        this.mCaptureRequests.clear();
    }

    public synchronized <T> void set(CaptureRequest.Key<T> key, T t) {
        this.mReadWriteLock.writeLock().lock();
        try {
            this.mCaptureRequests.put(key, t);
            this.mReadWriteLock.writeLock().unlock();
            if (CamLog.VERBOSE) {
                CamLog.m77d("set() : key = " + key.getName() + ", value = " + t);
            }
        } catch (Throwable th) {
            this.mReadWriteLock.writeLock().unlock();
            throw th;
        }
    }

    synchronized <T> T get(CaptureRequest.Key<T> key) {
        T t;
        this.mReadWriteLock.readLock().lock();
        try {
            t = (T) this.mCaptureRequests.get(key);
            if (CamLog.VERBOSE) {
                CamLog.m77d("get() : key = " + key.getName() + ", value = " + t);
            }
            this.mReadWriteLock.readLock().unlock();
        } catch (Throwable th) {
            this.mReadWriteLock.readLock().unlock();
            throw th;
        }
        return t;
    }

    public synchronized CaptureRequest createCaptureRequest(CameraDevice cameraDevice, int i, Surface... surfaceArr) {
        return createCaptureRequest(cameraDevice, i, null, surfaceArr);
    }

    synchronized CaptureRequest createCaptureRequest(CameraDevice cameraDevice, int i, Object obj, Surface... surfaceArr) {
        CaptureRequest.Builder builderCreateCaptureRequest;
        if (CamLog.VERBOSE) {
            CamLog.m77d("createCaptureRequest() E");
        }
        try {
            builderCreateCaptureRequest = cameraDevice.createCaptureRequest(i);
            Iterator<CaptureRequest.Key<?>> it = this.mCaptureRequests.keySet().iterator();
            while (it.hasNext()) {
                setRequest(builderCreateCaptureRequest, it.next());
            }
            for (Surface surface : surfaceArr) {
                builderCreateCaptureRequest.addTarget(surface);
            }
            builderCreateCaptureRequest.setTag(obj);
            if (CamLog.VERBOSE) {
                CamLog.m77d("createCaptureRequest() X");
            }
        } catch (CameraAccessException e) {
            CamLog.m78e("createCaptureRequest() X : Exception", e);
            return null;
        }
        return builderCreateCaptureRequest.build();
    }

    /* JADX WARN: Multi-variable type inference failed */
    private <T> void setRequest(CaptureRequest.Builder builder, CaptureRequest.Key<T> key) {
        try {
            builder.set(key, get(key));
        } catch (IllegalArgumentException unused) {
            CamLog.m79e("setRequest(): key (" + key.getName() + ") is not valid.");
        }
    }
}
