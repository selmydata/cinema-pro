package com.sonymobile.cinemapro.util;

import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import com.sonymobile.cameracommon.ICameraExtensionService;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class CameraExtensionServiceUtil {
    private static final String CAMERA_COMMON_PACKAGE = "com.sonymobile.cameracommon";
    private static final String CAMERA_EXTENSION_SERVICE_CLASS = "com.sonymobile.cameracommon.CameraExtensionService";
    private static final int CAMERA_EXTENSION_SERVICE_WAIT_TIMEOUT_MILLIS = 3000;
    private static final CameraExtensionServiceUtil sInstance = new CameraExtensionServiceUtil();
    private ExecutorService mBackWorker;
    private CountDownLatch mConnectedSignal;
    private ICameraExtensionService mService;
    private ServiceConnectionCallback mServiceConnection;
    private boolean mShouldUnbind;

    public static CameraExtensionServiceUtil getInstance() {
        return sInstance;
    }

    private CameraExtensionServiceUtil() {
        this.mBackWorker = null;
        this.mBackWorker = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), "CameraExtensionService-Thread");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startService() {
        this.mConnectedSignal = new CountDownLatch(1);
        this.mServiceConnection = new ServiceConnectionCallback();
        Intent intent = new Intent();
        intent.setClassName(CAMERA_COMMON_PACKAGE, CAMERA_EXTENSION_SERVICE_CLASS);
        Context context = CinemaProApplication.getContext();
        boolean bound = context.bindService(intent, this.mServiceConnection, 1);
        this.mShouldUnbind = bound;
        if (!bound) {
            CamLog.m79e("Optional Sony camera extension service is unavailable; using Camera2 controls.");
            this.mService = null;
            CountDownLatch signal = this.mConnectedSignal;
            this.mConnectedSignal = null;
            this.mServiceConnection = null;
            if (signal != null) {
                signal.countDown();
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("bind Camera extension service succeed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopService() {
        if (this.mShouldUnbind && this.mServiceConnection != null) {
            this.mShouldUnbind = false;
            Context context = CinemaProApplication.getContext();
            if (CamLog.DEBUG) {
                CamLog.m77d("unbindService Camera extension service");
            }
            try {
                context.unbindService(this.mServiceConnection);
            } catch (IllegalArgumentException e) {
                CamLog.m78e("Camera extension service was already unbound.", e);
            }
        }
        this.mServiceConnection = null;
        this.mService = null;
        this.mConnectedSignal = null;
    }

    private class ServiceConnectionCallback implements ServiceConnection {
        private ServiceConnectionCallback() {
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            CameraExtensionServiceUtil.this.mService = ICameraExtensionService.Stub.asInterface(iBinder);
            if (CameraExtensionServiceUtil.this.mConnectedSignal == null || CameraExtensionServiceUtil.this.mConnectedSignal.getCount() <= 0) {
                return;
            }
            CameraExtensionServiceUtil.this.mConnectedSignal.countDown();
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            CameraExtensionServiceUtil.this.mService = null;
            if (CameraExtensionServiceUtil.this.mConnectedSignal == null || CameraExtensionServiceUtil.this.mConnectedSignal.getCount() <= 0) {
                return;
            }
            CameraExtensionServiceUtil.this.mConnectedSignal.countDown();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public ICameraExtensionService getService() {
        CountDownLatch countDownLatch;
        if (this.mService == null && (countDownLatch = this.mConnectedSignal) != null && countDownLatch.getCount() > 0) {
            try {
                try {
                    this.mConnectedSignal.await(3000L, TimeUnit.MILLISECONDS);
                } catch (InterruptedException e) {
                    CamLog.m79e("getCameraExtensionService fail " + e);
                }
            } finally {
                this.mConnectedSignal = null;
            }
        }
        return this.mService;
    }

    public void updateCameraStatus(ContentValues contentValues) {
        this.mBackWorker.execute(new UpdateCameraStatusTask(contentValues));
    }

    private class UpdateCameraStatusTask implements Runnable {
        private ContentValues mContentValues;

        public UpdateCameraStatusTask(ContentValues contentValues) {
            this.mContentValues = contentValues;
        }

        @Override // java.lang.Runnable
        public void run() {
            ICameraExtensionService service = CameraExtensionServiceUtil.this.getService();
            if (service != null) {
                try {
                    service.updateCameraStatus(this.mContentValues);
                } catch (Exception unused) {
                    CamLog.m79e("Camera extension service updateCameraStatus failed ContentValues = " + this.mContentValues);
                }
            }
        }
    }

    public void bindService() {
        this.mBackWorker.execute(new Runnable() { // from class: com.sonymobile.cinemapro.util.CameraExtensionServiceUtil.1
            @Override // java.lang.Runnable
            public void run() {
                CameraExtensionServiceUtil.this.startService();
            }
        });
    }

    public void unBindService() {
        this.mBackWorker.execute(new Runnable() { // from class: com.sonymobile.cinemapro.util.CameraExtensionServiceUtil.2
            @Override // java.lang.Runnable
            public void run() {
                CameraExtensionServiceUtil.this.stopService();
            }
        });
    }
}
