package com.sonymobile.cinemapro.device;

import android.hardware.camera2.CameraManager;
import android.os.Handler;
import android.os.HandlerThread;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.HashMap;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: CameraServiceMonitor.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u00009\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0004*\u0001\b\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0006\u0010\u0010\u001a\u00020\rJ\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\f2\u0006\u0010\u0014\u001a\u00020\rH\u0002J\u0006\u0010\u0015\u001a\u00020\u0012R\u0016\u0010\u0003\u001a\u0004\u0018\u00010\u00048BX\u0082\u0004¢\u0006\u0006\u001a\u0004\b\u0005\u0010\u0006R\u0010\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\tR\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\f\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0016"}, m89d2 = {"Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;", "", "()V", "cameraManager", "Landroid/hardware/camera2/CameraManager;", "getCameraManager", "()Landroid/hardware/camera2/CameraManager;", "mAvailabilityCallbackImpl", "com/sonymobile/cinemapro/device/CameraServiceMonitor$mAvailabilityCallbackImpl$1", "Lcom/sonymobile/cinemapro/device/CameraServiceMonitor$mAvailabilityCallbackImpl$1;", "mCameraAvailableMap", "Ljava/util/HashMap;", "", "", "mHandler", "Landroid/os/Handler;", "isCameraAvailable", "setCameraAvailable", "", "cameraId", "available", "startAvailabilityMonitoring", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class CameraServiceMonitor {
    private static final Handler mHandler;
    public static final CameraServiceMonitor INSTANCE = new CameraServiceMonitor();
    private static final HashMap<String, Boolean> mCameraAvailableMap = new HashMap<>();
    private static final CameraServiceMonitor$mAvailabilityCallbackImpl$1 mAvailabilityCallbackImpl = new CameraManager.AvailabilityCallback() { // from class: com.sonymobile.cinemapro.device.CameraServiceMonitor$mAvailabilityCallbackImpl$1
        @Override // android.hardware.camera2.CameraManager.AvailabilityCallback
        public void onCameraAvailable(String cameraId) {
            Intrinsics.checkNotNullParameter(cameraId, "cameraId");
            super.onCameraAvailable(cameraId);
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked: cameraId=" + cameraId);
            }
            CameraServiceMonitor.INSTANCE.setCameraAvailable(cameraId, true);
        }

        @Override // android.hardware.camera2.CameraManager.AvailabilityCallback
        public void onCameraUnavailable(String cameraId) {
            Intrinsics.checkNotNullParameter(cameraId, "cameraId");
            super.onCameraUnavailable(cameraId);
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked: cameraId=" + cameraId);
            }
            CameraServiceMonitor.INSTANCE.setCameraAvailable(cameraId, false);
        }
    };

    private CameraServiceMonitor() {
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [com.sonymobile.cinemapro.device.CameraServiceMonitor$mAvailabilityCallbackImpl$1] */
    static {
        HandlerThread handlerThread = new HandlerThread("CameraServiceMonitor");
        handlerThread.start();
        mHandler = new Handler(handlerThread.getLooper());
    }

    public final void startAvailabilityMonitoring() {
        mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraServiceMonitor$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                CameraServiceMonitor.startAvailabilityMonitoring$lambda$0();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startAvailabilityMonitoring$lambda$0() {
        CameraManager cameraManager = INSTANCE.getCameraManager();
        Intrinsics.checkNotNull(cameraManager);
        cameraManager.registerAvailabilityCallback(mAvailabilityCallbackImpl, mHandler);
    }

    public final boolean isCameraAvailable() {
        for (Map.Entry<String, Boolean> entry : mCameraAvailableMap.entrySet()) {
            entry.getKey();
            if (!entry.getValue().booleanValue()) {
                return false;
            }
        }
        return true;
    }

    private final CameraManager getCameraManager() {
        return (CameraManager) CinemaProApplication.getContext().getSystemService(CameraManager.class);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final synchronized void setCameraAvailable(String cameraId, boolean available) {
        mCameraAvailableMap.put(cameraId, Boolean.valueOf(available));
    }
}
