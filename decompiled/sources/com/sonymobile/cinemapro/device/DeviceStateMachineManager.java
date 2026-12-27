package com.sonymobile.cinemapro.device;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
class DeviceStateMachineManager {
    private Context mApplicationContext;
    private CameraDeviceHandler.CameraDeviceHandlerInquirer mCameraDeviceHandler;
    private DeviceStateMachine.IDeviceStateMachineLifeCycle mDeviceStateMachineCallback;
    private final Object mActiveCameraSessionListLock = new Object();
    private Handler mUiThreadHandler = CinemaProApplication.getUiThreadHandler();
    private LinkedList<CameraDeviceHandler.CameraSessionId> mActiveCameraSessionList = new LinkedList<>();

    DeviceStateMachineManager(Context context, CameraDeviceHandler.CameraDeviceHandlerInquirer cameraDeviceHandlerInquirer, DeviceStateMachine.IDeviceStateMachineLifeCycle iDeviceStateMachineLifeCycle) {
        this.mDeviceStateMachineCallback = null;
        this.mApplicationContext = context;
        this.mCameraDeviceHandler = cameraDeviceHandlerInquirer;
        this.mDeviceStateMachineCallback = iDeviceStateMachineLifeCycle;
    }

    DeviceStateMachine createDeviceStateMachine(CameraDeviceHandler.CameraSessionId cameraSessionId, CameraInfo.CameraId cameraId, IDeviceStateMachineCallback iDeviceStateMachineCallback) {
        DeviceStateMachine deviceStateMachine;
        if (CamLog.DEBUG) {
            CamLog.m77d("Initialize DeviceState. create sessionID:" + cameraSessionId);
        }
        synchronized (this.mActiveCameraSessionListLock) {
            HandlerThread handlerThread = new HandlerThread("CameraAccess_" + cameraSessionId.toString(), 10);
            handlerThread.start();
            Handler handler = new Handler(handlerThread.getLooper());
            boolean z = this.mActiveCameraSessionList.size() > 0;
            if (z) {
                CamLog.m77d("Session[" + cameraSessionId + "] is pending to open due to active session[" + this.mActiveCameraSessionList.getFirst() + "] exists.");
            }
            deviceStateMachine = new DeviceStateMachine(this.mApplicationContext, this.mCameraDeviceHandler, handler, this.mUiThreadHandler, new DeviceStateMachineLifeCycleCallback());
            this.mActiveCameraSessionList.offer(cameraSessionId);
            deviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_INITIALIZE, cameraSessionId, cameraId, Boolean.valueOf(z), iDeviceStateMachineCallback);
        }
        return deviceStateMachine;
    }

    boolean removeActiveCameraSession(CameraDeviceHandler.CameraSessionId cameraSessionId) {
        synchronized (this.mActiveCameraSessionListLock) {
            if (this.mActiveCameraSessionList.contains(cameraSessionId)) {
                this.mActiveCameraSessionList.remove(cameraSessionId);
                return true;
            }
            CamLog.m85w("Session[" + cameraSessionId + "] is already invalid.");
            return false;
        }
    }

    private class DeviceStateMachineLifeCycleCallback implements DeviceStateMachine.IDeviceStateMachineLifeCycle {
        private DeviceStateMachineLifeCycleCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.DeviceStateMachine.IDeviceStateMachineLifeCycle
        public void onInvalid(CameraDeviceHandler.CameraSessionId cameraSessionId) {
            if (DeviceStateMachineManager.this.removeActiveCameraSession(cameraSessionId) && DeviceStateMachineManager.this.mDeviceStateMachineCallback != null) {
                DeviceStateMachineManager.this.mDeviceStateMachineCallback.onInvalid(cameraSessionId);
            }
        }
    }
}
