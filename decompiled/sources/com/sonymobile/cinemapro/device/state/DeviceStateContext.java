package com.sonymobile.cinemapro.device.state;

import android.content.Context;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureFailure;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.TotalCaptureResult;
import android.hardware.camera2.params.OutputConfiguration;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Size;
import android.view.Surface;
import android.view.SurfaceHolder;
import com.sonyericsson.cameracommon.storage.RequestFactory;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CameraParameterValidator;
import com.sonymobile.cinemapro.device.CaptureRequestDumper;
import com.sonymobile.cinemapro.device.CaptureRequestHolder;
import com.sonymobile.cinemapro.device.CaptureResultCheckerBase;
import com.sonymobile.cinemapro.device.CaptureResultHolder;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;
import com.sonymobile.cinemapro.device.DeviceStateMachine;
import com.sonymobile.cinemapro.device.FaceDetectionResultChecker;
import com.sonymobile.cinemapro.device.FocusResultChecker;
import com.sonymobile.cinemapro.device.HistogramChecker;
import com.sonymobile.cinemapro.device.ObjectTrackingResultChecker;
import com.sonymobile.cinemapro.device.PoseRotationResultChecker;
import com.sonymobile.cinemapro.device.ProperExposureGapResultChecker;
import com.sonymobile.cinemapro.device.WbStatusChecker;
import com.sonymobile.cinemapro.device.ZoomRatioChecker;
import com.sonymobile.cinemapro.recorder.RecorderController;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.HashSet;
import java.util.Iterator;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateContext {
    private static final CaptureRequestDumper.Type CAPTURE_REQUEST_DUMP_TYPE = CaptureRequestDumper.Type.DIFF;
    private Context mApplicationContext;
    private final Handler mCameraDeviceStatusThreadHandler;
    private CameraManager mCameraManager;
    private CaptureRequestDumper mCaptureRequestDumper;
    private CaptureRequestHolder mCaptureRequestHolder;
    private final Object mCaptureResultCheckerLock;
    private final HashSet<CaptureResultCheckerBase> mCaptureResultCheckerSet;
    private CaptureResultHolder mCaptureResultHolder;
    private ExecutorService mCaptureSessionCallbackExecutor;
    private CameraDeviceHandler.CameraDeviceHandlerInquirer mDeviceHandler;
    private DeviceStateMachine mDeviceStateMachine;
    private final Handler mDeviceThreadHandler;
    private RequestFactory.VideoSavingRequestBuilder mLastVideoSavingRequest;
    private DeviceStateMachine.IDeviceStateMachineLifeCycle mLifeCycleCallback;
    private final OnObjectTrackingCallback mObjectTrackingCallback;
    private final OnFaceDetectionCallback mOnFaceDetectionCallback;
    private final OnPoseRotationCallback mOnPoseRotationCallback;
    private final OnProperExposureGapChangedCallback mOnProperExposureGapChangedCallback;
    private final OnWbStateChangedCallback mOnWbStatusResultChangedCallback;
    private final OnZoomChangedCallbackImpl mOnZoomChangedCallBack;
    private final Handler mUiThreadHandler;
    private RecorderController mVideoRecorder;
    private IDeviceStateMachineCallback mCameraDeviceHandlerCallback = null;
    private CameraStateCallback mCameraStateCallback = new CameraStateCallback();
    private ConfigStateCallback mConfigStateCallback = new ConfigStateCallback();
    private ObjectTrackingResultChecker mObjectTrackingResultChecker = null;
    private FaceDetectionResultChecker mFaceDetectionResultChecker = null;
    private PoseRotationResultChecker mPoseRotationResultChecker = null;
    private ProperExposureGapResultChecker mProperExposureGapResultChecker = null;
    private WbStatusChecker mWbResultChecker = null;
    private HistogramChecker mHistogramResultChecker = null;
    private FocusResultChecker mFocusResultChecker = null;
    private ZoomRatioChecker mZoomRatioChecker = null;
    private CameraDeviceInfo mCameraDeviceInfo = null;
    private CameraErrorStatus mCameraErrorStatus = null;
    private CaptureSessionInfo mCaptureSessionInfo = null;
    private SurfaceInfo mSavingSurfaceInfo = null;
    private boolean mNeedCheckRepeatingRequest = false;
    private final Runnable mTimeoutEvfPreparedCallback = new Runnable() { // from class: com.sonymobile.cinemapro.device.state.DeviceStateContext.1
        @Override // java.lang.Runnable
        public void run() {
            DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_EVF_PREPARE_TIMEOUT, "Timeout onEvfPrepared!!", -1);
        }
    };
    private final RecorderController.RecorderListener mRecorderListener = new RecorderController.RecorderListener() { // from class: com.sonymobile.cinemapro.device.state.DeviceStateContext.2
        private RequestFactory.VideoSavingRequestBuilder mVideoSavingRequestBuilder = null;

        @Override // com.sonymobile.cinemapro.recorder.RecorderController.RecorderListener
        public void setSavingRequestBuilder(RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke");
            }
            this.mVideoSavingRequestBuilder = videoSavingRequestBuilder;
        }

        public RequestFactory.VideoSavingRequestBuilder getVideoSavingRequestBuilder() {
            return this.mVideoSavingRequestBuilder;
        }

        @Override // com.sonymobile.cinemapro.recorder.RecorderController.RecorderListener
        public void onRecordProgress(long j) {
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onRecordProgress(j);
        }

        @Override // com.sonymobile.cinemapro.recorder.RecorderController.RecorderListener
        public void onRecordError(int i, int i2) {
            DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_VIDEO_RECORDING_DONE, new Object[0]);
            DeviceStateContext.this.releaseRecorder();
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onRecordError(i, i2);
        }

        @Override // com.sonymobile.cinemapro.recorder.RecorderController.RecorderListener
        public void onRecordStopped(boolean z) {
            DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_RECORDING_STOPPED, new Object[0]);
        }

        @Override // com.sonymobile.cinemapro.recorder.RecorderController.RecorderListener
        public void onRecordFinished(RecorderController.Result result) {
            DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_VIDEO_RECORDING_DONE, new Object[0]);
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onRecordFinished(result, getVideoSavingRequestBuilder());
        }
    };

    class CameraDeviceInfo {
        private CameraInfo.CameraId cameraId;
        private CameraDevice device;
        private CameraDeviceHandler.CameraSessionId sessionId;

        private CameraDeviceInfo(CameraDeviceHandler.CameraSessionId cameraSessionId, CameraInfo.CameraId cameraId) {
            this.device = null;
            this.sessionId = cameraSessionId;
            this.cameraId = cameraId;
        }

        CameraDeviceHandler.CameraSessionId getSessionId() {
            return this.sessionId;
        }

        CameraInfo.CameraId getCameraId() {
            return this.cameraId;
        }

        CameraDevice getCameraDevice() {
            return this.device;
        }

        void clearCameraDevice() {
            this.device = null;
        }
    }

    class CameraErrorStatus {
        private boolean mIsCameraEvicted = false;
        private boolean mIsCameraError = false;
        private boolean mIsOtherError = false;

        CameraErrorStatus() {
        }

        synchronized void setCameraEvicted() {
            this.mIsCameraEvicted = true;
        }

        synchronized void setCameraError() {
            this.mIsCameraError = true;
        }

        synchronized void setOtherError() {
            this.mIsOtherError = true;
        }

        synchronized boolean isErrorCaused() {
            boolean z;
            z = true;
            CamLog.m81i("Error caused by evicted:" + this.mIsCameraEvicted + " deviceError:" + this.mIsCameraError + " otherError:" + this.mIsOtherError);
            if (!this.mIsCameraEvicted && !this.mIsCameraError && !this.mIsOtherError) {
                z = false;
            }
            return z;
        }
    }

    class CaptureSessionInfo {
        OutputConfiguration outputConfiguration;
        CameraCaptureSession captureSession = null;
        CameraCaptureSession pastCaptureSession = null;

        CaptureSessionInfo() {
        }

        void createOutputConfiguration(Surface surface) {
            this.outputConfiguration = new OutputConfiguration(surface);
        }

        void createOutputConfiguration(Size size) {
            this.outputConfiguration = new OutputConfiguration(size, SurfaceHolder.class);
        }

        void clearAll() {
            this.outputConfiguration = null;
            this.pastCaptureSession = null;
            this.captureSession = null;
        }
    }

    class SurfaceInfo {
        private Surface previewSurface = null;
        private Surface recordingSurface = null;

        SurfaceInfo() {
        }

        Surface getPreviewSurface() {
            return this.previewSurface;
        }

        Surface getRecordingSurface() {
            return this.recordingSurface;
        }

        boolean setPreviewSurface(CameraDeviceHandler.CameraSessionId cameraSessionId, Surface surface) {
            if (cameraSessionId != null && cameraSessionId.toString().equals(DeviceStateContext.this.mCameraDeviceInfo.sessionId.toString())) {
                this.previewSurface = surface;
                return true;
            }
            if (!CamLog.DEBUG) {
                return false;
            }
            CamLog.m77d("failed set surface. current session ID=" + DeviceStateContext.this.mCameraDeviceInfo.sessionId + ", notified session ID=" + cameraSessionId);
            return false;
        }

        boolean setRecordingSurface(CameraDeviceHandler.CameraSessionId cameraSessionId, Surface surface) {
            if (cameraSessionId != null && cameraSessionId.toString().equals(DeviceStateContext.this.mCameraDeviceInfo.sessionId.toString())) {
                this.recordingSurface = surface;
                return true;
            }
            if (!CamLog.DEBUG) {
                return false;
            }
            CamLog.m77d("failed set surface. current session ID=" + DeviceStateContext.this.mCameraDeviceInfo.sessionId + ", notified session ID=" + cameraSessionId);
            return false;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public DeviceStateContext(Context context, CameraDeviceHandler.CameraDeviceHandlerInquirer cameraDeviceHandlerInquirer, Handler handler, Handler handler2, DeviceStateMachine deviceStateMachine, DeviceStateMachine.IDeviceStateMachineLifeCycle iDeviceStateMachineLifeCycle) {
        this.mApplicationContext = context;
        this.mCameraManager = (CameraManager) context.getSystemService("camera");
        this.mDeviceHandler = cameraDeviceHandlerInquirer;
        this.mCaptureRequestHolder = cameraDeviceHandlerInquirer.getCaptureRequestHolder();
        this.mDeviceThreadHandler = handler;
        this.mUiThreadHandler = handler2;
        this.mDeviceStateMachine = deviceStateMachine;
        this.mLifeCycleCallback = iDeviceStateMachineLifeCycle;
        HandlerThread handlerThread = new HandlerThread("StatusCallback", 10);
        handlerThread.start();
        this.mCameraDeviceStatusThreadHandler = new Handler(handlerThread.getLooper());
        this.mCaptureSessionCallbackExecutor = ThreadUtil.buildExecutor(context, "CameraCaptureSessionCallback", 10);
        this.mCaptureResultCheckerSet = new HashSet<>();
        this.mCaptureResultHolder = new CaptureResultHolder();
        this.mCaptureResultCheckerLock = new Object();
        this.mOnFaceDetectionCallback = new OnFaceDetectionCallback();
        this.mObjectTrackingCallback = new OnObjectTrackingCallback();
        this.mOnPoseRotationCallback = new OnPoseRotationCallback();
        this.mOnProperExposureGapChangedCallback = new OnProperExposureGapChangedCallback();
        this.mOnWbStatusResultChangedCallback = new OnWbStateChangedCallback();
        this.mOnZoomChangedCallBack = new OnZoomChangedCallbackImpl();
    }

    Context getApplicationContext() {
        return this.mApplicationContext;
    }

    CameraManager getCameraManager() {
        return this.mCameraManager;
    }

    CameraDeviceHandler.CameraDeviceHandlerInquirer getDeviceHandler() {
        return this.mDeviceHandler;
    }

    void setCallback(IDeviceStateMachineCallback iDeviceStateMachineCallback) {
        this.mCameraDeviceHandlerCallback = iDeviceStateMachineCallback;
    }

    public Handler getDeviceThreadHandler() {
        return this.mDeviceThreadHandler;
    }

    Handler getUiThreadHandler() {
        return this.mUiThreadHandler;
    }

    Handler getCameraDeviceStatusThreadHandler() {
        return this.mCameraDeviceStatusThreadHandler;
    }

    ExecutorService getCaptureSessionCallbackExecutor() {
        return this.mCaptureSessionCallbackExecutor;
    }

    void quitDeviceThread() {
        this.mDeviceThreadHandler.getLooper().quitSafely();
        this.mCameraDeviceStatusThreadHandler.getLooper().quitSafely();
        this.mCaptureSessionCallbackExecutor.shutdown();
    }

    public void runOnDeviceThread(Runnable runnable) {
        if (this.mDeviceThreadHandler.getLooper().isCurrentThread()) {
            runnable.run();
        } else {
            this.mDeviceThreadHandler.post(runnable);
        }
    }

    void startDeferredSurfaceTimeout(int i) {
        CamLog.m77d("start timeout. Delay time[ms] : " + i);
        this.mDeviceThreadHandler.postDelayed(this.mTimeoutEvfPreparedCallback, i);
    }

    public void setNeedCheckRepeatingRequest(boolean z) {
        this.mNeedCheckRepeatingRequest = z;
    }

    public boolean needCheckRepeatingRequest() {
        return this.mNeedCheckRepeatingRequest;
    }

    void stopDeferredSurfaceTimeout() {
        CamLog.m77d("stop timeout.");
        this.mDeviceThreadHandler.removeCallbacks(this.mTimeoutEvfPreparedCallback);
    }

    void createCameraInfo(CameraDeviceHandler.CameraSessionId cameraSessionId, CameraInfo.CameraId cameraId) {
        this.mCameraDeviceInfo = new CameraDeviceInfo(cameraSessionId, cameraId);
        this.mCameraErrorStatus = new CameraErrorStatus();
        this.mSavingSurfaceInfo = new SurfaceInfo();
    }

    CameraDeviceInfo getCameraInfo() {
        return this.mCameraDeviceInfo;
    }

    CameraErrorStatus getCameraErrorStatus() {
        return this.mCameraErrorStatus;
    }

    void createCaptureSessionInfo() {
        this.mCaptureSessionInfo = new CaptureSessionInfo();
    }

    CaptureSessionInfo getCaptureSessionInfo() {
        return this.mCaptureSessionInfo;
    }

    void clearCaptureSessionInfo() {
        CaptureSessionInfo captureSessionInfo = this.mCaptureSessionInfo;
        if (captureSessionInfo != null) {
            captureSessionInfo.clearAll();
            this.mCaptureSessionInfo = null;
        }
    }

    SurfaceInfo getSurfaceInfo() {
        return this.mSavingSurfaceInfo;
    }

    void clearSurfaceInfo() {
        this.mSavingSurfaceInfo = null;
    }

    void createCaptureRequestDumper(CameraCaptureSession cameraCaptureSession) {
        this.mCaptureRequestDumper = new CaptureRequestDumper(CAPTURE_REQUEST_DUMP_TYPE, cameraCaptureSession);
    }

    void updateCaptureRequestDumper(CaptureRequest captureRequest) {
        CaptureRequestDumper captureRequestDumper = this.mCaptureRequestDumper;
        if (captureRequestDumper != null) {
            captureRequestDumper.update(captureRequest);
            this.mCaptureRequestDumper.dump();
        }
    }

    void clearCaptureRequestDumper() {
        this.mCaptureRequestDumper = null;
    }

    CaptureRequest createCaptureRequestHolder(int i, Surface... surfaceArr) {
        return this.mCaptureRequestHolder.createCaptureRequest(getCameraInfo().device, i, surfaceArr);
    }

    void validateParameter(CaptureRequestHolder captureRequestHolder) {
        try {
            if (CameraParameterValidator.canValidation()) {
                CameraParameterValidator.validate(getCameraInfo().getCameraId().getCameraDeviceId(), captureRequestHolder);
            }
        } catch (RuntimeException e) {
            if (CamLog.DEBUG) {
                throw e;
            }
            CamLog.m79e("Fail to valid camera parameter. : " + e.getMessage());
        }
    }

    public CaptureRequestHolder getCaptureRequestHolder() {
        return this.mCaptureRequestHolder;
    }

    public void setCaptureRequestHolder(CaptureRequestHolder captureRequestHolder) {
        this.mCaptureRequestHolder = captureRequestHolder;
    }

    CaptureRequestHolder copyCaptureRequestHolder() {
        return this.mCaptureRequestHolder.copy();
    }

    boolean setProperExposureGapResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            if (this.mProperExposureGapResultChecker != null) {
                return false;
            }
            ProperExposureGapResultChecker properExposureGapResultChecker = new ProperExposureGapResultChecker(getDeviceThreadHandler(), this.mOnProperExposureGapChangedCallback);
            this.mProperExposureGapResultChecker = properExposureGapResultChecker;
            this.mCaptureResultCheckerSet.add(properExposureGapResultChecker);
            return true;
        }
    }

    boolean setZoomChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            if (this.mZoomRatioChecker != null) {
                return false;
            }
            ZoomRatioChecker zoomRatioChecker = new ZoomRatioChecker(getDeviceThreadHandler(), this.mOnZoomChangedCallBack);
            this.mZoomRatioChecker = zoomRatioChecker;
            this.mCaptureResultCheckerSet.add(zoomRatioChecker);
            return true;
        }
    }

    boolean removeZoomChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            ZoomRatioChecker zoomRatioChecker = this.mZoomRatioChecker;
            if (zoomRatioChecker == null) {
                return false;
            }
            this.mCaptureResultCheckerSet.remove(zoomRatioChecker);
            this.mZoomRatioChecker = null;
            return true;
        }
    }

    boolean setFocusResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            if (this.mFocusResultChecker != null) {
                return false;
            }
            FocusResultChecker focusResultChecker = new FocusResultChecker(getDeviceThreadHandler(), new OnFocusCallback());
            this.mFocusResultChecker = focusResultChecker;
            this.mCaptureResultCheckerSet.add(focusResultChecker);
            return true;
        }
    }

    boolean removeFocusResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            FocusResultChecker focusResultChecker = this.mFocusResultChecker;
            if (focusResultChecker == null) {
                return false;
            }
            this.mCaptureResultCheckerSet.remove(focusResultChecker);
            this.mFocusResultChecker = null;
            return true;
        }
    }

    boolean setHistogramResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            if (this.mHistogramResultChecker != null) {
                return false;
            }
            HistogramChecker histogramChecker = new HistogramChecker(getDeviceThreadHandler(), new OnHistogramChangedCallback(), getCameraInfo().cameraId);
            this.mHistogramResultChecker = histogramChecker;
            this.mCaptureResultCheckerSet.add(histogramChecker);
            return true;
        }
    }

    boolean removeHistogramResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            HistogramChecker histogramChecker = this.mHistogramResultChecker;
            if (histogramChecker == null) {
                return false;
            }
            this.mCaptureResultCheckerSet.remove(histogramChecker);
            this.mHistogramResultChecker = null;
            return true;
        }
    }

    boolean setObjectTrackingResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            if (this.mObjectTrackingResultChecker != null) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("Object tracking is already running.");
                }
                removeObjectTrackingResultChecker();
            }
            ObjectTrackingResultChecker objectTrackingResultChecker = new ObjectTrackingResultChecker(getUiThreadHandler(), this.mObjectTrackingCallback);
            this.mObjectTrackingResultChecker = objectTrackingResultChecker;
            this.mCaptureResultCheckerSet.add(objectTrackingResultChecker);
        }
        getCameraDeviceHandlerCallback().onObjectTrackingRunning(true);
        return true;
    }

    boolean removeObjectTrackingResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            ObjectTrackingResultChecker objectTrackingResultChecker = this.mObjectTrackingResultChecker;
            if (objectTrackingResultChecker == null) {
                return false;
            }
            this.mCaptureResultCheckerSet.remove(objectTrackingResultChecker);
            this.mObjectTrackingResultChecker = null;
            getCameraDeviceHandlerCallback().onObjectTrackingRunning(false);
            return true;
        }
    }

    boolean setFaceDetectionResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            if (this.mFaceDetectionResultChecker != null) {
                return false;
            }
            FaceDetectionResultChecker faceDetectionResultChecker = new FaceDetectionResultChecker(getDeviceThreadHandler(), this.mOnFaceDetectionCallback, true);
            this.mFaceDetectionResultChecker = faceDetectionResultChecker;
            this.mCaptureResultCheckerSet.add(faceDetectionResultChecker);
            getCameraDeviceHandlerCallback().onFaceDetectionStarted();
            return true;
        }
    }

    boolean removeFaceDetectionResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            FaceDetectionResultChecker faceDetectionResultChecker = this.mFaceDetectionResultChecker;
            if (faceDetectionResultChecker == null) {
                return false;
            }
            this.mCaptureResultCheckerSet.remove(faceDetectionResultChecker);
            this.mFaceDetectionResultChecker = null;
            getCameraDeviceHandlerCallback().onFaceDetectionStopped();
            return true;
        }
    }

    boolean setPoseRotationResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            if (this.mPoseRotationResultChecker != null) {
                return false;
            }
            PoseRotationResultChecker poseRotationResultChecker = new PoseRotationResultChecker(getDeviceThreadHandler(), this.mOnPoseRotationCallback);
            this.mPoseRotationResultChecker = poseRotationResultChecker;
            this.mCaptureResultCheckerSet.add(poseRotationResultChecker);
            return true;
        }
    }

    boolean removePoseRotationResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            PoseRotationResultChecker poseRotationResultChecker = this.mPoseRotationResultChecker;
            if (poseRotationResultChecker == null) {
                return false;
            }
            this.mCaptureResultCheckerSet.remove(poseRotationResultChecker);
            this.mPoseRotationResultChecker = null;
            return true;
        }
    }

    boolean setCustomWbResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            if (this.mWbResultChecker != null) {
                return false;
            }
            WbStatusChecker wbStatusChecker = new WbStatusChecker(getDeviceThreadHandler(), this.mOnWbStatusResultChangedCallback, getCameraInfo().cameraId);
            this.mWbResultChecker = wbStatusChecker;
            this.mCaptureResultCheckerSet.add(wbStatusChecker);
            if (CamLog.DEBUG) {
                CamLog.m77d("add wb status checker.");
            }
            return true;
        }
    }

    boolean removeCustomWbResultChecker() {
        synchronized (this.mCaptureResultCheckerLock) {
            WbStatusChecker wbStatusChecker = this.mWbResultChecker;
            if (wbStatusChecker == null) {
                return false;
            }
            this.mCaptureResultCheckerSet.remove(wbStatusChecker);
            if (CamLog.DEBUG) {
                CamLog.m77d("remove custom wb status checker.");
            }
            this.mWbResultChecker = null;
            return true;
        }
    }

    void clearResultCheckersForCameraClose() {
        removeFaceDetectionResultChecker();
        removeObjectTrackingResultChecker();
        removeCustomWbResultChecker();
        removeZoomChecker();
        removeFocusResultChecker();
        synchronized (this.mCaptureResultCheckerLock) {
            this.mCaptureResultCheckerSet.clear();
            this.mProperExposureGapResultChecker = null;
        }
    }

    public CaptureResultHolder getCaptureResultHolder() {
        return this.mCaptureResultHolder;
    }

    void clearCaptureResultHolder() {
        this.mCaptureResultHolder.clear();
    }

    IDeviceStateMachineCallback getCameraDeviceHandlerCallback() {
        return this.mCameraDeviceHandlerCallback;
    }

    CameraStateCallback getCameraStateCallback() {
        return this.mCameraStateCallback;
    }

    ConfigStateCallback getConfigStateCallback() {
        return this.mConfigStateCallback;
    }

    CaptureSessionCallback getCaptureSessionCallback() {
        return new CaptureSessionCallback(true);
    }

    CameraCaptureSession.CaptureCallback getCaptureSessionCallback(boolean z, boolean z2) {
        return new CaptureSessionCallback(z, z2);
    }

    class CameraStateCallback extends CameraDevice.StateCallback {
        CameraStateCallback() {
        }

        @Override // android.hardware.camera2.CameraDevice.StateCallback
        public void onOpened(CameraDevice cameraDevice) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked sessionId:" + DeviceStateContext.this.mCameraDeviceInfo.getSessionId());
            }
            PerfLog.ON_OPENED.begin();
            DeviceStateContext.this.mCameraDeviceInfo.device = cameraDevice;
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraDevice#onOpened [IN]");
            }
            DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_CAMERA_DEVICE_OPENED, new Object[0]);
            PerfLog.ON_OPENED.end();
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraDevice#onOpened [OUT]");
            }
        }

        @Override // android.hardware.camera2.CameraDevice.StateCallback
        public void onDisconnected(CameraDevice cameraDevice) {
            CamLog.m79e("CameraStateCallback.onDisconnected() : SessionID = " + DeviceStateContext.this.mCameraDeviceInfo.getSessionId());
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraDevice#onDisconnected [IN]");
            }
            DeviceStateContext.this.mCameraErrorStatus.setCameraEvicted();
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onDisconnected(DeviceStateContext.this.mCameraDeviceInfo.getSessionId());
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraDevice#onDisconnected [OUT]");
            }
        }

        @Override // android.hardware.camera2.CameraDevice.StateCallback
        public void onError(CameraDevice cameraDevice, int i) {
            String str;
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraDevice#onError [IN]");
            }
            if (i == 1) {
                str = "onError is called. Error:" + i + " (CameraStateCallback.ERROR_CAMERA_IN_USE). SessionID = " + DeviceStateContext.this.mCameraDeviceInfo.getSessionId();
            } else if (i == 2) {
                str = "onError is called. Error:" + i + " (CameraStateCallback.ERROR_MAX_CAMERAS_IN_USE). SessionID = " + DeviceStateContext.this.mCameraDeviceInfo.getSessionId();
            } else if (i == 3) {
                str = "onError is called. Error:" + i + " (CameraStateCallback.ERROR_CAMERA_DISABLED). SessionID = " + DeviceStateContext.this.mCameraDeviceInfo.getSessionId();
            } else if (i == 4) {
                str = "onError is called. Error:" + i + " (CameraStateCallback.ERROR_CAMERA_DEVICE). SessionID = " + DeviceStateContext.this.mCameraDeviceInfo.getSessionId();
            } else if (i == 5) {
                str = "onError is called. Error:" + i + " (CameraStateCallback.ERROR_CAMERA_SERVICE). SessionID = " + DeviceStateContext.this.mCameraDeviceInfo.getSessionId();
            } else {
                str = "onError is called. Error:" + i + " (UNKNOWN). SessionID = " + DeviceStateContext.this.mCameraDeviceInfo.getSessionId();
            }
            DeviceStateContext.this.mCameraErrorStatus.setCameraError();
            DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ERROR, str, Integer.valueOf(i));
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraDevice#onError [OUT]");
            }
        }

        @Override // android.hardware.camera2.CameraDevice.StateCallback
        public void onClosed(CameraDevice cameraDevice) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked sessionId:" + DeviceStateContext.this.mCameraDeviceInfo.getSessionId());
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraDevice#onClosed [IN]");
            }
            DeviceStateContext.this.runOnDeviceThread(new Runnable() { // from class: com.sonymobile.cinemapro.device.state.DeviceStateContext.CameraStateCallback.1
                @Override // java.lang.Runnable
                public void run() {
                    DeviceStateContext.this.mLifeCycleCallback.onInvalid(DeviceStateContext.this.mCameraDeviceInfo.getSessionId());
                }
            });
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraDevice#onClosed [OUT]");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    class ConfigStateCallback extends CameraCaptureSession.StateCallback {
        private ConfigStateCallback() {
        }

        @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
        public void onConfigured(CameraCaptureSession cameraCaptureSession) {
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraCaptureSession#onConfigured [IN]");
            }
            PerfLog.ON_CONFIGURED.begin();
            DeviceStateContext.this.setNeedCheckRepeatingRequest(true);
            DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_CAPTURE_SESSION_CONFIGURED, cameraCaptureSession);
            if (!PlatformCapability.isMeteredManualSupported(DeviceStateContext.this.getCameraInfo().getCameraId())) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("metered manual isn't supported. proper exposure gap checker is not start.");
                }
            } else if (!DeviceStateContext.this.setProperExposureGapResultChecker() && CamLog.DEBUG) {
                CamLog.m77d("ProperExposureGap monitor is already running.");
            }
            PerfLog.ON_CONFIGURED.end();
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraCaptureSession#onConfigured [OUT]");
            }
        }

        @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
        public void onConfigureFailed(CameraCaptureSession cameraCaptureSession) {
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraCaptureSession#onConfigureFailed [IN]");
            }
            DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_CAPTURE_SESSION_CONFIGURED, null);
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraCaptureSession#onConfigureFailed [OUT]");
            }
        }

        @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
        public void onClosed(CameraCaptureSession cameraCaptureSession) {
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraCaptureSession#onClosed [IN]");
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraCaptureSession#onClosed [OUT]");
            }
        }

        @Override // android.hardware.camera2.CameraCaptureSession.StateCallback
        public void onReady(CameraCaptureSession cameraCaptureSession) {
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraCaptureSession#onReady [IN]");
            }
            if (DeviceStateContext.this.getCaptureSessionInfo().captureSession != null) {
                DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_CAPTURE_SESSION_READY, new Object[0]);
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("CameraCaptureSession#onReady [OUT]");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    class CaptureSessionCallback extends CameraCaptureSession.CaptureCallback {
        private boolean mIsPreviewStartNotificationRequired;
        private boolean mIsRecordStartNotificationRequired;

        private CaptureSessionCallback(DeviceStateContext deviceStateContext, boolean z) {
            this(z, false);
        }

        private CaptureSessionCallback(boolean z, boolean z2) {
            this.mIsPreviewStartNotificationRequired = z;
            this.mIsRecordStartNotificationRequired = z2;
        }

        @Override // android.hardware.camera2.CameraCaptureSession.CaptureCallback
        public void onCaptureStarted(CameraCaptureSession cameraCaptureSession, CaptureRequest captureRequest, long j, long j2) {
            if (this.mIsRecordStartNotificationRequired) {
                this.mIsRecordStartNotificationRequired = false;
                DeviceStateContext.this.mDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_CAPTURE_STARTED, new Object[0]);
                DeviceStateContext.this.getCameraDeviceHandlerCallback().onCaptureStarted();
            }
        }

        @Override // android.hardware.camera2.CameraCaptureSession.CaptureCallback
        public void onCaptureCompleted(CameraCaptureSession cameraCaptureSession, CaptureRequest captureRequest, TotalCaptureResult totalCaptureResult) {
            if (this.mIsPreviewStartNotificationRequired) {
                PerfLog.START_PREVIEW.transit();
                this.mIsPreviewStartNotificationRequired = false;
                DeviceStateContext.this.getCameraDeviceHandlerCallback().onPreviewStarted(DeviceStateContext.this.mCameraDeviceInfo.getSessionId());
            }
            synchronized (DeviceStateContext.this.mCaptureResultCheckerLock) {
                if (DeviceStateContext.this.mPoseRotationResultChecker != null && !DeviceStateContext.this.mCaptureResultCheckerSet.contains(DeviceStateContext.this.mPoseRotationResultChecker)) {
                    DeviceStateContext.this.mCaptureResultCheckerSet.add(DeviceStateContext.this.mPoseRotationResultChecker);
                }
                if (DeviceStateContext.this.mHistogramResultChecker != null && !DeviceStateContext.this.mCaptureResultCheckerSet.contains(DeviceStateContext.this.mHistogramResultChecker)) {
                    DeviceStateContext.this.mCaptureResultCheckerSet.add(DeviceStateContext.this.mHistogramResultChecker);
                }
            }
            DeviceStateContext.this.mCaptureResultHolder.add(totalCaptureResult);
            if (CamLog.VERBOSE && DeviceStateContext.this.mCaptureResultHolder != null) {
                DeviceStateContext.this.mCaptureResultHolder.dumpLatest();
            }
            synchronized (DeviceStateContext.this.mCaptureResultCheckerLock) {
                Iterator it = DeviceStateContext.this.mCaptureResultCheckerSet.iterator();
                while (it.hasNext()) {
                    ((CaptureResultCheckerBase) it.next()).check(DeviceStateContext.this.mCaptureResultHolder);
                }
            }
        }

        @Override // android.hardware.camera2.CameraCaptureSession.CaptureCallback
        public void onCaptureFailed(CameraCaptureSession cameraCaptureSession, CaptureRequest captureRequest, CaptureFailure captureFailure) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked sessionId:" + DeviceStateContext.this.mCameraDeviceInfo.getSessionId() + " captureSession:" + cameraCaptureSession.hashCode() + " reason:" + captureFailure.getReason());
            }
        }
    }

    private class OnFaceDetectionCallback implements CaptureResultNotifier.FaceDetectionCallback {
        private OnFaceDetectionCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.CaptureResultNotifier.FaceDetectionCallback
        public void onFaceDetection(CaptureResultNotifier.FaceDetectionResult faceDetectionResult, boolean z, boolean z2, boolean z3) {
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onFaceDetected(faceDetectionResult, z, z2, DeviceStateContext.this.mVideoRecorder != null ? DeviceStateContext.this.mVideoRecorder.isRecording() : false, z3);
        }
    }

    private class OnObjectTrackingCallback implements CaptureResultNotifier.ObjectTrackingCallback {
        private OnObjectTrackingCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.CaptureResultNotifier.ObjectTrackingCallback
        public void onObjectTracked(CaptureResultNotifier.ObjectTrackingResult objectTrackingResult) {
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onObjectTracked(objectTrackingResult);
        }
    }

    private class OnPoseRotationCallback implements CaptureResultNotifier.PoseRotationCallback {
        private OnPoseRotationCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.CaptureResultNotifier.PoseRotationCallback
        public void onPoseRotationChanged(CaptureResultNotifier.PoseRotationResult poseRotationResult) {
            synchronized (DeviceStateContext.this.mCaptureResultCheckerLock) {
                if (DeviceStateContext.this.mPoseRotationResultChecker == null) {
                    if (CamLog.DEBUG) {
                        CamLog.m77d("poseRotation is stopped.");
                    }
                } else {
                    DeviceStateContext.this.getCameraDeviceHandlerCallback().onPoseRotationChanged(poseRotationResult);
                }
            }
        }
    }

    private class OnWbStateChangedCallback implements CaptureResultNotifier.WbStateChangedCallback {
        private OnWbStateChangedCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.CaptureResultNotifier.WbStateChangedCallback
        public void onStatusChanged(CaptureResultNotifier.WbCustomStatusResult wbCustomStatusResult) {
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onWbStatusChanged(wbCustomStatusResult);
        }
    }

    private class OnHistogramChangedCallback implements CaptureResultNotifier.HistogramResultCallback {
        private OnHistogramChangedCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.CaptureResultNotifier.HistogramResultCallback
        public void onHistogramChanged(CaptureResultNotifier.HistogramResult histogramResult) {
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onHistogramChanged(histogramResult);
        }
    }

    private class OnZoomChangedCallbackImpl implements CaptureResultNotifier.ZoomRatioCallback {
        private OnZoomChangedCallbackImpl() {
        }

        @Override // com.sonymobile.cinemapro.device.CaptureResultNotifier.ZoomRatioCallback
        public void onZoomRatioChanged(float f) {
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onZoomRatioChanged(f);
        }
    }

    private class OnProperExposureGapChangedCallback implements CaptureResultNotifier.ProperExposureGapChangedCallback {
        private OnProperExposureGapChangedCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.CaptureResultNotifier.ProperExposureGapChangedCallback
        public void onProperExposureGapChanged(CaptureResultNotifier.ProperExposureGapResult properExposureGapResult) {
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onProperExposureGapChanged(properExposureGapResult);
        }
    }

    private class OnFocusCallback implements CaptureResultNotifier.FocusCallback {
        private OnFocusCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.CaptureResultNotifier.FocusCallback
        public void onFocusRangeChanged(CaptureResultNotifier.FocusRangeResult focusRangeResult) {
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onFocusRangeChanged(focusRangeResult);
        }
    }

    private class OnZoomRatioCallback implements CaptureResultNotifier.ZoomRatioCallback {
        private OnZoomRatioCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.CaptureResultNotifier.ZoomRatioCallback
        public void onZoomRatioChanged(float f) {
            DeviceStateContext.this.getCameraDeviceHandlerCallback().onZoomRatioChanged(f);
        }
    }

    public RecorderController.RecorderListener getRecorderListener() {
        return this.mRecorderListener;
    }

    public void setSavingRequestBuilder() {
        this.mRecorderListener.setSavingRequestBuilder(this.mLastVideoSavingRequest);
    }

    public void setVideoRecorder(RecorderController recorderController) {
        this.mVideoRecorder = recorderController;
    }

    public RecorderController getVideoRecorder() {
        return this.mVideoRecorder;
    }

    public void releaseRecorder() {
        RecorderController recorderController = this.mVideoRecorder;
        if (recorderController != null) {
            recorderController.release();
            this.mVideoRecorder = null;
        }
    }

    public void setLastVideoSavingRequest(RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder) {
        this.mLastVideoSavingRequest = videoSavingRequestBuilder;
    }

    public RequestFactory.VideoSavingRequestBuilder getLastVideoSavingRequest() {
        return this.mLastVideoSavingRequest;
    }
}
