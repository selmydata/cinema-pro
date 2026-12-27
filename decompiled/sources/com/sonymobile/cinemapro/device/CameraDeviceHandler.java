package com.sonymobile.cinemapro.device;

import android.app.admin.DevicePolicyManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.params.MeteringRectangle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.ArrayMap;
import android.util.Pair;
import android.view.Surface;
import com.sonyericsson.cameracommon.device.CommonPlatformDependencyResolver;
import com.sonyericsson.cameracommon.storage.RequestFactory;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonyericsson.cameracommon.utility.LayoutOrientationResolver;
import com.sonyericsson.cameracommon.utility.PositionConverter;
import com.sonymobile.camera.device.SomcCaptureRequestKeys;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.parameters.AwbLock;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.FocusMode;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;
import com.sonymobile.cinemapro.configuration.parameters.Iris;
import com.sonymobile.cinemapro.configuration.parameters.Iso;
import com.sonymobile.cinemapro.configuration.parameters.Look;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.Peaking;
import com.sonymobile.cinemapro.configuration.parameters.PeakingColor;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.VideoStabilizer;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback;
import com.sonymobile.cinemapro.recorder.RecorderController;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.recorder.utility.Accessor;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class CameraDeviceHandler {
    private static final long TIMEOUT_WAIT_FOR_CAMERA_CLOSED = 5000;
    private static final Map<CameraSessionId, CameraSessionInfo> sCameraSessionInfoMap = new ArrayMap();
    private Context mApplicationContext;
    private CameraDeviceHandlerCallback mCallback;
    private CameraDeviceHandlerCallback mCallbackForCaptureRequest;
    private CameraActionSound mCameraActionSound;
    private DeviceStateMachineManager mDeviceStateMachineManager;
    private DeviceStateMachineSet mDeviceStateMachineSet;
    private Handler mExternalNotificationHandler;
    private CaptureResultNotifier.ProperExposureGapResult mLastProperExposureGapResult;
    private PreviewSessionRequest mPreviewRequest;
    private RecordingProfile mProfile;
    private Handler mUiThreadHandler = CinemaProApplication.getUiThreadHandler();
    private CaptureRequestHolder mCaptureRequestHolder = new CaptureRequestHolder();
    private Pair<CameraSessionId, CountDownLatch> mCloseCameraLatchSet = null;
    private boolean mIsObjectTrackingRunning = false;
    private boolean mIsFaceDetectionRunning = false;
    private final Set<OnPreviewStartedListener> mOnPreviewStartedListenerSet = new HashSet();
    private final Object mOnPreviewStartedListenerLock = new Object();
    private long mRecordingTime = 0;
    private Boolean mIsRecording = false;
    private SurfaceCapture mSurfaceCapture = new SurfaceCapture();
    private boolean mIsFpsLimitationEnabled = false;
    private boolean mActivityIsInForeground = true;
    private boolean mIsInShutdownNow = false;
    private CameraSessionId mCameraSessionId = null;

    public interface CameraDeviceHandlerCallback {
        void onCameraActivated(CameraSessionId cameraSessionId);

        void onCameraClosed(CameraSessionId cameraSessionId);

        void onCameraOpened(CameraSessionId cameraSessionId);

        void onCaptureRequested();

        void onDeviceError();

        void onFocusRangeChanged(CaptureResultNotifier.FocusRangeResult focusRangeResult);

        void onHistogramChanged(CaptureResultNotifier.HistogramResult histogramResult);

        void onPoseRotationChanged(CaptureResultNotifier.PoseRotationResult poseRotationResult, CameraInfo.CameraId cameraId);

        void onPreviewStarted();

        void onProperExposureGapChanged(CaptureResultNotifier.ProperExposureGapResult properExposureGapResult);

        void onRecordError(int i, int i2);

        void onRecordFinished(RecorderController.Result result, RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder);

        void onRecordProgress(long j);

        void onRecordingStarted(boolean z);

        void onStartRecordingFailed();

        void onTakePictureDone(Bitmap bitmap, CaptureSavingRequestHolder captureSavingRequestHolder);

        void onWbStatusChanged(CaptureResultNotifier.WbCustomStatusResult wbCustomStatusResult);

        void onZoomRatioChanged(float f);
    }

    public enum ErrorCode {
        ERROR_ON_CAMERA_OPEN,
        ERROR_ON_CAMERA_ERROR,
        ERROR_ON_CAMERA_DISCONNECTION,
        ERROR_ON_CAPTURE_FAILED,
        ERROR_ON_CONFIGURE_FAILED
    }

    public interface OnPreviewStartedListener {
        void onPreviewStarted(CameraSessionId cameraSessionId);
    }

    enum OpenClosePerformStatus {
        NONE,
        CAMERA_OPENED,
        CAMERA_CLOSED
    }

    enum OpenCloseRequestStatus {
        NONE,
        CAMERA_OPENING,
        CAMERA_CLOSING
    }

    private Context getApplicationContext() {
        return this.mApplicationContext;
    }

    public void stopAudioRecording() {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_STOP_AUDIO_RECORDING, new Object[0]);
        }
    }

    public void playSound(int i) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked type:" + i);
        }
        if (i == 1) {
            playCameraActionSound(CameraActionSound.Type.SHUTTER_CLICK, false);
        } else {
            if (i != 2) {
                return;
            }
            playCameraActionSound(CameraActionSound.Type.START_VIDEO_RECORDING, true);
        }
    }

    private void playCameraActionSound(CameraActionSound.Type type, boolean z) {
        CameraActionSound cameraActionSound = this.mCameraActionSound;
        if (cameraActionSound == null || type == null) {
            return;
        }
        cameraActionSound.play(type, z);
    }

    public static class CameraSessionId {
        private static Object sIdLock = new Object();
        private static int sLastId;
        private final String mTag = makeTag();

        private static String makeTag() {
            String string;
            synchronized (sIdLock) {
                int i = sLastId + 1;
                sLastId = i;
                string = Integer.toString(i);
            }
            return string;
        }

        public String toString() {
            return this.mTag;
        }
    }

    public static class CameraSessionInfo {
        private CameraParameters mCameraParameters;
        private boolean mIsCameraEvicted = false;
        private boolean mIsCameraError = false;
        private boolean mIsOtherError = false;
        private final CameraInfo mCameraInfo = new CameraInfo();
        private OpenCloseRequestStatus mRequested = OpenCloseRequestStatus.NONE;
        private OpenClosePerformStatus mPerformed = OpenClosePerformStatus.NONE;

        CameraSessionInfo(CameraInfo.CameraId cameraId) {
            this.mCameraParameters = new CameraParameters(cameraId);
        }

        static void addOpenCloseStatusInfo(CameraSessionId cameraSessionId, CameraSessionInfo cameraSessionInfo) {
            synchronized (CameraDeviceHandler.sCameraSessionInfoMap) {
                CameraDeviceHandler.sCameraSessionInfoMap.put(cameraSessionId, cameraSessionInfo);
            }
        }

        public static CameraSessionInfo getOpenCloseStatusInfo(CameraSessionId cameraSessionId) {
            CameraSessionInfo cameraSessionInfo;
            synchronized (CameraDeviceHandler.sCameraSessionInfoMap) {
                cameraSessionInfo = (CameraSessionInfo) CameraDeviceHandler.sCameraSessionInfoMap.get(cameraSessionId);
            }
            return cameraSessionInfo;
        }

        static void removeOpenCloseStatusInfo(CameraSessionId cameraSessionId) {
            synchronized (CameraDeviceHandler.sCameraSessionInfoMap) {
                if (CameraDeviceHandler.sCameraSessionInfoMap.containsKey(cameraSessionId)) {
                    CameraDeviceHandler.sCameraSessionInfoMap.remove(cameraSessionId);
                }
            }
        }

        synchronized void setRequested(OpenCloseRequestStatus openCloseRequestStatus) {
            this.mRequested = openCloseRequestStatus;
        }

        synchronized void setPerformed(OpenClosePerformStatus openClosePerformStatus) {
            this.mPerformed = openClosePerformStatus;
        }

        synchronized boolean isCloseCameraTaskRequested() {
            return C10442.f264x977b3c16[this.mRequested.ordinal()] == 1;
        }

        synchronized boolean isCloseCameraTaskPerformed() {
            return C10442.f263xef8bcb68[this.mPerformed.ordinal()] == 1;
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

        private synchronized String info() {
            return "[" + this.mRequested.name() + "|" + this.mPerformed.name() + "|" + this.mIsCameraEvicted + "|" + this.mIsCameraError + "|" + this.mIsOtherError + "]";
        }

        public static void dump(StringBuilder sb) {
            synchronized (CameraDeviceHandler.sCameraSessionInfoMap) {
                for (Map.Entry entry : CameraDeviceHandler.sCameraSessionInfoMap.entrySet()) {
                    sb.append(entry.getKey());
                    sb.append(' ');
                    sb.append(((CameraSessionInfo) entry.getValue()).info());
                    sb.append('\n');
                }
            }
        }

        public CameraParameters getParameters() {
            return this.mCameraParameters;
        }

        CameraInfo getCameraInfo() {
            return this.mCameraInfo;
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.device.CameraDeviceHandler$2 */
    static /* synthetic */ class C10442 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$device$CameraDeviceHandler$OpenClosePerformStatus */
        static final /* synthetic */ int[] f263xef8bcb68;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$device$CameraDeviceHandler$OpenCloseRequestStatus */
        static final /* synthetic */ int[] f264x977b3c16;

        static {
            int[] iArr = new int[OpenClosePerformStatus.values().length];
            f263xef8bcb68 = iArr;
            try {
                iArr[OpenClosePerformStatus.CAMERA_CLOSED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            int[] iArr2 = new int[OpenCloseRequestStatus.values().length];
            f264x977b3c16 = iArr2;
            try {
                iArr2[OpenCloseRequestStatus.CAMERA_CLOSING.ordinal()] = 1;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public class DeviceStateMachineSet {
        private HashMap<CameraSessionId, DeviceStateMachine> mDeviceStateMachineMap;
        private final Object mDeviceStateMachineMapLock;

        private DeviceStateMachineSet() {
            this.mDeviceStateMachineMapLock = new Object();
            this.mDeviceStateMachineMap = new HashMap<>();
        }

        void put(CameraSessionId cameraSessionId, DeviceStateMachine deviceStateMachine) {
            synchronized (this.mDeviceStateMachineMapLock) {
                if (cameraSessionId != null) {
                    if (!this.mDeviceStateMachineMap.containsKey(cameraSessionId)) {
                        this.mDeviceStateMachineMap.put(cameraSessionId, deviceStateMachine);
                    }
                }
                throw new IllegalStateException("Duplicate camera session ID. new session ID:" + cameraSessionId);
            }
        }

        DeviceStateMachine get() {
            synchronized (this.mDeviceStateMachineMapLock) {
                if (CameraDeviceHandler.this.mCameraSessionId != null && this.mDeviceStateMachineMap.containsKey(CameraDeviceHandler.this.mCameraSessionId)) {
                    return this.mDeviceStateMachineMap.get(CameraDeviceHandler.this.mCameraSessionId);
                }
                CamLog.m85w("Not exists target session ID:" + CameraDeviceHandler.this.mCameraSessionId);
                return null;
            }
        }

        DeviceStateMachine get(CameraSessionId cameraSessionId) {
            synchronized (this.mDeviceStateMachineMapLock) {
                if (cameraSessionId != null) {
                    if (this.mDeviceStateMachineMap.containsKey(cameraSessionId)) {
                        return this.mDeviceStateMachineMap.get(cameraSessionId);
                    }
                }
                CamLog.m85w("Not exists target session ID:" + cameraSessionId);
                return null;
            }
        }

        DeviceStateMachine remove(CameraSessionId cameraSessionId) {
            synchronized (this.mDeviceStateMachineMapLock) {
                if (this.mDeviceStateMachineMap.containsKey(cameraSessionId)) {
                    return this.mDeviceStateMachineMap.remove(cameraSessionId);
                }
                CamLog.m85w("Not exists target session ID:" + cameraSessionId);
                return null;
            }
        }

        int getActiveDeviceStateMachineCount() {
            int size;
            synchronized (this.mDeviceStateMachineMapLock) {
                size = this.mDeviceStateMachineMap.size();
            }
            return size;
        }

        void broadcastEvent(DeviceStateMachine.DeviceTransitterEvent deviceTransitterEvent, Object... objArr) {
            synchronized (this.mDeviceStateMachineMapLock) {
                Iterator<CameraSessionId> it = this.mDeviceStateMachineMap.keySet().iterator();
                while (it.hasNext()) {
                    this.mDeviceStateMachineMap.get(it.next()).sendEvent(deviceTransitterEvent, objArr);
                }
            }
        }
    }

    private boolean isCameraAvailable() {
        CameraSessionInfo openCloseStatusInfo;
        CameraSessionId cameraSessionId = this.mCameraSessionId;
        return (cameraSessionId == null || (openCloseStatusInfo = CameraSessionInfo.getOpenCloseStatusInfo(cameraSessionId)) == null || openCloseStatusInfo.isCloseCameraTaskRequested()) ? false : true;
    }

    public void setOnPreviewStartedListener(OnPreviewStartedListener onPreviewStartedListener) {
        synchronized (this.mOnPreviewStartedListenerLock) {
            this.mOnPreviewStartedListenerSet.add(onPreviewStartedListener);
        }
    }

    public void removeOnPreviewStartedListener() {
        synchronized (this.mOnPreviewStartedListenerLock) {
            this.mOnPreviewStartedListenerSet.clear();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public CameraDeviceHandler(Context context) {
        this.mApplicationContext = context;
        new HandlerThread("CameraAccess", 10).start();
        this.mDeviceStateMachineManager = new DeviceStateMachineManager(this.mApplicationContext, new CameraDeviceHandlerInquirer(), new DeviceStateMachineLifeCycleCallback());
        this.mDeviceStateMachineSet = new DeviceStateMachineSet();
        this.mSurfaceCapture.initialize();
    }

    public void release() {
        this.mSurfaceCapture.release();
    }

    public synchronized CameraSessionId preloadCamera(CameraInfo.CameraId cameraId) {
        if (isCameraAvailable()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is already preloaded.");
            }
            return this.mCameraSessionId;
        }
        createSessionId(cameraId);
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked cameraId:" + cameraId);
        }
        return this.mCameraSessionId;
    }

    private void createSessionId(CameraInfo.CameraId cameraId) {
        this.mCameraSessionId = new CameraSessionId();
        CameraSessionInfo.addOpenCloseStatusInfo(this.mCameraSessionId, new CameraSessionInfo(cameraId));
    }

    public synchronized boolean prepareCamera(CameraInfo.CameraId cameraId) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked cameraId:" + cameraId);
        }
        CameraParameterValidator.loadCheckList(getApplicationContext());
        if (isCameraDisabled()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is disabled, so this request was refused.");
            }
            return false;
        }
        if (!isCameraAvailable()) {
            createSessionId(cameraId);
        }
        this.mCaptureRequestHolder.setDefault(cameraId);
        return true;
    }

    public synchronized CameraSessionId openCamera() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked cameraId:" + getCameraId());
        }
        CameraSessionInfo.getOpenCloseStatusInfo(this.mCameraSessionId).setRequested(OpenCloseRequestStatus.CAMERA_OPENING);
        DeviceStateMachine deviceStateMachineCreateDeviceStateMachine = this.mDeviceStateMachineManager.createDeviceStateMachine(this.mCameraSessionId, getCameraId(), new DeviceStateMachineCallbackImpl());
        this.mDeviceStateMachineSet.put(this.mCameraSessionId, deviceStateMachineCreateDeviceStateMachine);
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        PreviewSessionRequest previewSessionRequestCreateSessionRequest = createSessionRequest(this.mCameraSessionId, parameters);
        RecordingProfile recordingProfile = this.mProfile;
        if (deviceStateMachineCreateDeviceStateMachine != null && parameters != null) {
            deviceStateMachineCreateDeviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_OPEN_CAMERA, previewSessionRequestCreateSessionRequest, recordingProfile, Boolean.valueOf(!FpsUtil.INSTANCE.isHighSpeedFps(parameters.getCaptureFps())));
        }
        return this.mCameraSessionId;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public CameraParameters getParameters(CameraSessionId cameraSessionId) {
        CameraSessionInfo openCloseStatusInfo = CameraSessionInfo.getOpenCloseStatusInfo(cameraSessionId);
        if (openCloseStatusInfo != null) {
            return openCloseStatusInfo.getParameters();
        }
        return null;
    }

    public CameraInfo getCameraInfo() {
        CameraSessionInfo openCloseStatusInfo = CameraSessionInfo.getOpenCloseStatusInfo(this.mCameraSessionId);
        if (openCloseStatusInfo == null) {
            return null;
        }
        return openCloseStatusInfo.getCameraInfo();
    }

    public CaptureResultNotifier.ProperExposureGapResult getLastProperExposureGapResult() {
        return this.mLastProperExposureGapResult;
    }

    public void closeCamera(boolean z) {
        if (CameraSessionInfo.getOpenCloseStatusInfo(this.mCameraSessionId) == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        this.mLastProperExposureGapResult = null;
        boolean z2 = z | this.mIsInShutdownNow;
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked sync:" + z2);
        }
        CameraSessionInfo openCloseStatusInfo = CameraSessionInfo.getOpenCloseStatusInfo(this.mCameraSessionId);
        if (openCloseStatusInfo != null) {
            openCloseStatusInfo.setRequested(OpenCloseRequestStatus.CAMERA_CLOSING);
            if (this.mDeviceStateMachineSet.get() != null) {
                this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_CLOSE_CAMERA, false);
            }
            if (z2) {
                Pair<CameraSessionId, CountDownLatch> pair = new Pair<>(this.mCameraSessionId, new CountDownLatch(1));
                this.mCloseCameraLatchSet = pair;
                try {
                    try {
                        ((CountDownLatch) pair.second).await(TIMEOUT_WAIT_FOR_CAMERA_CLOSED, TimeUnit.MILLISECONDS);
                    } catch (InterruptedException e) {
                        CamLog.m78e("Failed to await onClosed.", e);
                    }
                } finally {
                    ((CountDownLatch) this.mCloseCameraLatchSet.second).countDown();
                    this.mCloseCameraLatchSet = null;
                }
            }
        }
    }

    public void closeCamera() {
        if (this.mDeviceStateMachineSet.get() != null) {
            CamLog.m77d("invoke");
            closeCamera(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createCameraActionSound() {
        if (this.mCameraActionSound == null) {
            CameraActionSound cameraActionSound = new CameraActionSound(this.mApplicationContext);
            this.mCameraActionSound = cameraActionSound;
            cameraActionSound.load(CameraActionSound.Type.SHUTTER_CLICK);
            this.mCameraActionSound.load(CameraActionSound.Type.START_VIDEO_RECORDING);
            this.mCameraActionSound.load(CameraActionSound.Type.STOP_VIDEO_RECORDING);
            this.mCameraActionSound.load(CameraActionSound.Type.SHUTTER_CLICK_FIRST_HALF);
            this.mCameraActionSound.load(CameraActionSound.Type.SHUTTER_CLICK_SECOND_HALF);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void releaseCameraActionSound() {
        CameraActionSound cameraActionSound = this.mCameraActionSound;
        if (cameraActionSound != null) {
            cameraActionSound.release();
            this.mCameraActionSound = null;
        }
    }

    public boolean isCameraDisabled() {
        boolean cameraDisabled = ((DevicePolicyManager) this.mApplicationContext.getSystemService("device_policy")).getCameraDisabled(null);
        if (cameraDisabled) {
            CamLog.m81i("Use of Camera is prohibited by device policy.");
        }
        return cameraDisabled;
    }

    public void enableFpsLimitation() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked");
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
            }
        } else {
            if (this.mIsFpsLimitationEnabled) {
                return;
            }
            this.mIsFpsLimitationEnabled = true;
            List<int[]> supportedPreviewFpsRange = PlatformCapability.getSupportedPreviewFpsRange(parameters.getCameraId());
            if (supportedPreviewFpsRange != null) {
                setPreviewFpsRange(FpsProvider.getFpsRangeForStillPreview(supportedPreviewFpsRange));
                commitParameters(this.mCameraSessionId);
            }
        }
    }

    public void disableFpsLimitation() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked");
        }
        this.mIsFpsLimitationEnabled = false;
    }

    public CameraInfo.CameraId getCameraId() {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters != null) {
            return parameters.getCameraId();
        }
        return null;
    }

    public Rect getPreviewRect(CameraInfo.CameraId cameraId, Rect rect) {
        return getVideoPreviewSize(cameraId, rect);
    }

    public void registerCallback(CameraDeviceHandlerCallback cameraDeviceHandlerCallback, Handler handler) {
        this.mCallback = cameraDeviceHandlerCallback;
        this.mCallbackForCaptureRequest = cameraDeviceHandlerCallback;
        this.mExternalNotificationHandler = handler;
    }

    public void unregisterCallback() {
        this.mCallback = null;
    }

    public void setPreviewSurface(Surface surface) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked surface:" + surface);
        }
        DeviceStateMachine deviceStateMachine = this.mDeviceStateMachineSet.get();
        if (deviceStateMachine != null) {
            deviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_EVF_PREPARED, this.mCameraSessionId, surface);
        }
        this.mSurfaceCapture.setSurface(surface);
    }

    private void stopPreview(Object obj) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked");
        }
        DeviceStateMachine deviceStateMachine = this.mDeviceStateMachineSet.get();
        if (deviceStateMachine != null) {
            deviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_STOP_PREVIEW, obj);
        }
    }

    public void stopPreview() {
        stopPreview(null);
    }

    public void setFocusPositionAndCommit(Rect rect) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        if (PlatformCapability.getMaxNumFocusAreas(getCameraId()) < 1) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Focus position change is not supported, so this request is refused.");
                return;
            }
            return;
        }
        Rect rect2 = new Rect(PositionConverter.getInstance().convertFromViewToActiveArray(rect));
        parameters.setFocusArea(CameraParameters.FOCUS_AREA_USER);
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked:" + rect.toShortString() + " -> " + rect2.toShortString());
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(rect2);
        parameters.setFocusRectangles(arrayList);
        commitParameters(this.mCameraSessionId);
        if (!TextUtils.equals(parameters.getFocusMode(), "auto") || this.mDeviceStateMachineSet.get() == null) {
            return;
        }
        this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_START_FOCUS, new Object[0]);
    }

    public void resetFocusModeAndCommit() {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (PlatformCapability.getMaxNumFocusAreas(getCameraId()) < 1) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("Focus position change is not supported, so this request is refused.");
                    return;
                }
                return;
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked current-focus-mode:" + parameters.getFocusMode());
            }
            if (!CameraParameters.FOCUS_MODE_MANUAL.equals(parameters.getFocusMode())) {
                parameters.setFocusMode(PlatformDependencyResolver.getDefaultFocusModeForVideo(parameters, getCameraId()));
            }
            parameters.setFocusArea(CameraParameters.FOCUS_AREA_CENTER);
            parameters.setFocusRectangles(null);
            if (this.mDeviceStateMachineSet.get() != null) {
                this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_STOP_FOCUS, new Object[0]);
            }
            commitParameters(this.mCameraSessionId);
        }
    }

    public void startPoseRotationMonitoring() {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_POSE_ROTATION_START, new Object[0]);
        }
    }

    public void stopPoseRotationMonitoring() {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_POSE_ROTATION_STOP, new Object[0]);
        }
    }

    public void prepareRecording(RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder, RecordingProfile recordingProfile, Storage.StorageWriteNotifier storageWriteNotifier) {
        Accessor<CameraActionSound> accessor = new Accessor<CameraActionSound>() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.1
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // com.sonymobile.cinemapro.recorder.utility.Accessor
            public CameraActionSound get() {
                return CameraDeviceHandler.this.mCameraActionSound;
            }
        };
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_PREPARE_RECORDING, videoSavingRequestBuilder, true, recordingProfile, storageWriteNotifier, accessor);
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters != null) {
            setOrientation(parameters);
        }
    }

    public void updateRecordingProfile(RecordingProfile recordingProfile) {
        if (needToUpdateSurface(recordingProfile)) {
            this.mProfile = recordingProfile;
        }
    }

    private boolean needToUpdateSurface(RecordingProfile recordingProfile) {
        RecordingProfile recordingProfile2 = this.mProfile;
        if (recordingProfile2 == null) {
            CamLog.m79e("RecordingProfile is initialized");
            return true;
        }
        if (recordingProfile2.compare(recordingProfile)) {
            return false;
        }
        CamLog.m77d("RecordingProfile is updated");
        return true;
    }

    public void requestStartRecording() {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_START_RECORDING, this.mProfile);
            this.mIsRecording = true;
        }
    }

    public boolean isIntelligentActiveEnabled() {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            CamLog.m77d("CameraParameters is null, CameraSessionId:" + this.mCameraSessionId);
            return false;
        }
        return parameters.getVideoStabilizationMode().equals(CameraParameters.VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE);
    }

    public Optional<Long> stopRecording(boolean z) {
        boolean z2 = z && getParameters(this.mCameraSessionId) != null && isIntelligentActiveEnabled();
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_STOP_RECORDING, Boolean.valueOf(z2));
            this.mIsRecording = false;
        }
        return Optional.of(Long.valueOf(this.mRecordingTime));
    }

    public void requestCapture(int i, CaptureSavingRequestHolder captureSavingRequestHolder) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            return;
        }
        playSound(1);
        this.mSurfaceCapture.createThumbnail(i, parameters.getPreviewSize(), new CaptureResultCallbackImpl(this, captureSavingRequestHolder));
    }

    public void setOrientation(int i) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else if (!isCameraAvailable()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not ready yet, so this request was refused.");
            }
        } else {
            parameters.setRotation(i);
            setOrientation(parameters);
            updateRepeatingRequest();
        }
    }

    public void setLowPower() {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked");
            }
            parameters.setPowerMode(CameraParameters.POWER_SAVING_MODE_LOW_POWER);
            commitParameters(this.mCameraSessionId);
        }
    }

    public void setUltraLowPower() {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked");
            }
            parameters.setPowerMode(CameraParameters.POWER_SAVING_MODE_ULTRA_LOW_POWER);
            commitParameters(this.mCameraSessionId);
        }
    }

    public void setFocusMode(FocusMode focusMode) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked value:" + focusMode);
        }
        parameters.setFocusMode(focusMode.getValueForVideo());
        if (!PlatformCapability.isFocusSupported(parameters.getCameraId())) {
            CamLog.m77d("Camera focus isn't supported. FocusArea is not set.");
        } else {
            resetFocusAreaAndRect(focusMode);
        }
    }

    public void resetFocusAreaAndRect(FocusMode focusMode) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked value:" + focusMode);
            }
            if (focusMode != null) {
                parameters.setFocusArea(focusMode.getFocusArea());
            }
            setFocusRect(new Rect());
        }
    }

    private void setFocusRect(Rect rect) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        if (PlatformCapability.getMaxNumFocusAreas(getCameraId()) < 1) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Focus area change is not supported, so this request was refused.");
                return;
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked rect:" + rect);
        }
        if (rect.isEmpty()) {
            if (parameters.getFocusArea().equals(CameraParameters.FOCUS_AREA_USER)) {
                Rect activeArraySize = PlatformCapability.getActiveArraySize(getCameraId());
                int iCenterX = activeArraySize.centerX();
                int iCenterY = activeArraySize.centerY();
                rect.set(iCenterX, iCenterY, iCenterX + 1, iCenterY + 1);
            } else {
                rect = new Rect();
            }
        } else {
            parameters.setFocusArea(CameraParameters.FOCUS_AREA_USER);
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(rect);
        parameters.setFocusRectangles(arrayList);
    }

    public void setIso(Iso iso, float f) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked value:" + iso + " shutter-speed:" + parameters.getShutterSpeed());
        }
        parameters.setIso(iso.getIsoValue());
        if (iso == Iso.ISO_AUTO) {
            parameters.setAeMode("auto");
            return;
        }
        if (ShutterSpeed.AUTO.getShutterSpeedInNanos(f) == parameters.getShutterSpeed()) {
            parameters.setAeMode("auto");
        } else if (PlatformCapability.getSupportedAeModes(parameters.getCameraId()).contains("off")) {
            parameters.setAeMode("off");
        } else {
            parameters.setAeMode("auto");
        }
    }

    private void setPreviewSize(Rect rect) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked value:" + rect);
            }
            triggerRestartPreview(this.mCameraSessionId, false);
            parameters.setPreviewSize(rect);
            Rect rectAccordingToLayoutOrientation = LayoutOrientationResolver.getInstance().getRectAccordingToLayoutOrientation(rect);
            PositionConverter.getInstance().setPreviewSize(rectAccordingToLayoutOrientation.width(), rectAccordingToLayoutOrientation.height());
        }
    }

    public void setVideoStabilizer(VideoStabilizer videoStabilizer) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        String videoStabilizationMode = getVideoStabilizationMode(parameters, videoStabilizer);
        String opticalStabilizationMode = getOpticalStabilizationMode(parameters, videoStabilizer);
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked value:" + videoStabilizer + " videoStabilizationMode:" + videoStabilizationMode + " opticalStabilizationMode:" + opticalStabilizationMode);
        }
        if (!videoStabilizationMode.equals(parameters.getVideoStabilizationMode())) {
            parameters.setVideoStabilizationMode(videoStabilizationMode);
        }
        if (opticalStabilizationMode.equals(parameters.getOpticalStabilizationMode())) {
            return;
        }
        parameters.setOpticalStabilizationMode(opticalStabilizationMode);
    }

    public void setMfHdrMode(MfHdrMode mfHdrMode) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked value:" + mfHdrMode);
        }
        MfHdrMode mfHdrMode2 = getMfHdrMode(parameters, mfHdrMode);
        if (mfHdrMode2 != parameters.getMfHdrMode()) {
            parameters.setMfHdrMode(mfHdrMode2);
            triggerRestartPreview(this.mCameraSessionId, false);
        }
    }

    public void setPreviewSizeForVideo(CameraInfo.CameraId cameraId, VideoSize videoSize) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked cameraId:" + cameraId + " video-size:" + videoSize);
        }
        Rect videoPreviewSize = getVideoPreviewSize(cameraId, videoSize.getVideoRect());
        if (videoPreviewSize != null) {
            setPreviewSize(videoPreviewSize);
            return;
        }
        throw new IllegalArgumentException();
    }

    private void setPreviewFpsRange(int[] iArr) {
        if (iArr.length > 0) {
            CameraParameters parameters = getParameters(this.mCameraSessionId);
            if (parameters == null) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("This session has been closed, so this request was refused.");
                    return;
                }
                return;
            } else {
                if (CamLog.DEBUG) {
                    CamLog.m77d("invoked min:" + iArr[0] + " max:" + iArr[1]);
                }
                parameters.setPreviewFpsRange(iArr[0], iArr[1]);
                return;
            }
        }
        CamLog.m79e("Ilegal fps range is specified.");
    }

    public void setCaptureFps(CaptureFps captureFps) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            setPreviewFpsRange(new int[]{captureFps.getCaptureFpsIntValue(), captureFps.getCaptureFpsIntValue()});
            parameters.setFrameDuration(FpsUtil.INSTANCE.getFrameDuration(captureFps.getFpsValue()));
            parameters.setCaptureFps(captureFps.getCaptureFpsIntValue());
            triggerRestartPreview(this.mCameraSessionId, true);
        }
    }

    public void setFocalLength(Float f) {
        if (f == null) {
            return;
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked focalLength:" + f);
                return;
            }
            return;
        }
        parameters.setFocalLength(f.floatValue());
    }

    public void setVideoSize(VideoSize videoSize) {
        if (videoSize == null) {
            CamLog.m79e("Illegal video size is specified.");
            return;
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked value:" + videoSize + " prev:" + parameters.getVideoSize());
            }
            parameters.setVideoSize(videoSize);
            setPreviewSizeForVideo(parameters.getCameraId(), videoSize);
        }
    }

    public void setCustomGm(float f) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked CustomGm value:" + f);
            }
            parameters.setAwbColorCompensationCustomGm(f);
        }
    }

    public void setWhiteBalanceTemperature(float f) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked Temperature value:" + f);
            }
            parameters.setWbTemperature(f);
        }
    }

    public void setWhiteBalance(WhiteBalance whiteBalance, float f, float f2) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked WB value:" + whiteBalance + " AB Value:" + f + " GM Value:" + f2);
            }
            parameters.setWhiteBalance(whiteBalance.getValue());
            parameters.setAwbColorCompensationAb(f);
            parameters.setAwbColorCompensationGm(f2);
        }
    }

    public void setAwbLock(AwbLock awbLock) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            parameters.setAwbLock(awbLock.getBooleanValue());
            if (awbLock.getBooleanValue()) {
                ResearchUtil.getInstance().sendAwbLockEvent();
            }
            ResearchUtil.getInstance().updateAwbLockStatus(awbLock.getBooleanValue());
        }
    }

    public void setSpotAe(boolean z) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            parameters.setAeMode(z ? "auto" : "off");
            parameters.setAeRegionMode(z ? CameraParameters.AE_REGION_MODE_SPOT : "multi");
            commitParameters(this.mCameraSessionId);
        }
    }

    public void setIris(Iris iris) {
        if (iris == null) {
            return;
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            CamLog.m77d("This session has been closed, so this request was refused.");
        } else {
            parameters.setAperture(iris.getApertureValue(parameters.getCameraId()));
        }
    }

    public void setSelectedFacePosition(int i, int i2) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked x:" + i + " y:" + i2);
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
            }
        } else if (PlatformCapability.isFaceDetectionAvailable(parameters.getCameraId())) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_CHANGE_SELECTED_FACE, Integer.valueOf(i), Integer.valueOf(i2));
        } else {
            CamLog.m81i("Face detection is not available.");
        }
    }

    public void setZoomRatio(Float f) {
        if (f == null) {
            return;
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            CamLog.m77d("This session has been closed, so this request was refused.");
        } else {
            parameters.setZoomRatio(f.floatValue());
            ResearchUtil.getInstance().setZoomRatio(f);
        }
    }

    public void commit() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked");
        }
        commit(this.mCameraSessionId);
    }

    private boolean commit(CameraSessionId cameraSessionId) {
        if (this.mPreviewRequest != null) {
            boolean zApplyParameters = applyParameters(cameraSessionId);
            updateCaptureRequestHolder();
            if (!zApplyParameters) {
                return false;
            }
            triggerRestartPreview(cameraSessionId, false);
            if (!createPreviewSession(cameraSessionId)) {
                return false;
            }
            CamLog.m77d("commit: preview trigger was fired.");
            return true;
        }
        commitParameters(cameraSessionId);
        return false;
    }

    private void updateCaptureRequestHolder() {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().updateCaptureRequestHolder(this.mCaptureRequestHolder);
        }
    }

    private void triggerRestartPreview(CameraSessionId cameraSessionId, boolean z) {
        CamLog.m77d("triggerRestartPreview()");
        CameraParameters parameters = getParameters(cameraSessionId);
        if (parameters == null) {
            return;
        }
        if (z) {
            parameters.forceRequestCreatePreviewSession();
        }
        if (this.mPreviewRequest == null) {
            this.mPreviewRequest = createSessionRequest(cameraSessionId, parameters);
        }
        this.mPreviewRequest.needVideoHdr(parameters.getVideoHdr() == VideoHdr.HDR_ON);
    }

    private PreviewSessionRequest createSessionRequest(CameraSessionId cameraSessionId, CameraParameters cameraParameters) {
        if (cameraParameters == null) {
            return null;
        }
        PreviewSessionRequest previewSessionRequest = new PreviewSessionRequest(cameraSessionId);
        previewSessionRequest.needVideoHdr(cameraParameters.getVideoHdr() == VideoHdr.HDR_ON);
        return previewSessionRequest;
    }

    private synchronized void commitParameters(CameraSessionId cameraSessionId) {
        CameraParameters parameters = getParameters(cameraSessionId);
        if (parameters == null) {
            CamLog.m85w("Cannot get Parameters.");
            return;
        }
        if (!parameters.needApply()) {
            CamLog.m77d("Parameters already applied.");
            return;
        }
        CameraSessionId cameraSessionId2 = this.mCameraSessionId;
        if (cameraSessionId2 != null) {
            if (CameraSessionInfo.getOpenCloseStatusInfo(cameraSessionId2) == null) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("Camera was already closed");
                }
                return;
            } else if (this.mDeviceStateMachineSet.get() == null) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("DeviceSateMachine was already closed, or not opened yet.");
                }
                return;
            }
        }
        applyParameters(cameraSessionId);
        updateCaptureRequestHolder();
        try {
            updateRepeatingRequest();
            parameters.applied();
        } catch (Throwable th) {
            parameters.applied();
            throw th;
        }
    }

    private boolean createPreviewSession(CameraSessionId cameraSessionId) {
        if (this.mPreviewRequest == null) {
            return false;
        }
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_CREATE_SESSION, this.mPreviewRequest, this.mProfile);
        }
        this.mPreviewRequest = null;
        CameraParameters parameters = getParameters(cameraSessionId);
        if (parameters == null) {
            return true;
        }
        parameters.createPreviewSessionRequestDone();
        return true;
    }

    private void updateRepeatingRequest() {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_UPDATE_REQUEST, this.mProfile);
        }
    }

    private boolean applyParameters(CameraSessionId cameraSessionId) {
        CameraSessionInfo openCloseStatusInfo = CameraSessionInfo.getOpenCloseStatusInfo(cameraSessionId);
        if (openCloseStatusInfo == null || openCloseStatusInfo.isCloseCameraTaskRequested()) {
            return false;
        }
        CameraParameters parameters = openCloseStatusInfo.getParameters();
        if (parameters == null) {
            CamLog.m77d("Parameters not ready.");
            return false;
        }
        applyFocusMode(parameters);
        applyHybridZoom(parameters);
        applyIso(parameters);
        applyShutterSpeed(parameters);
        applyAeMode(parameters);
        applyAeRegionMode(parameters);
        applyExposureTimeLimit(parameters);
        applyWhiteBalance(parameters);
        applyAwbLock(parameters);
        applyAwbColorCompensation(parameters);
        applyFps(parameters);
        applyFocalLength(parameters);
        applyLook(parameters);
        applyPowerSaveMode(parameters);
        applyZoom(parameters);
        applySavingRequest(parameters);
        applyUseCase(parameters);
        applyVagueControlMode(parameters);
        applyVideoStabilizationMode(parameters);
        applyOpticalStabilization(parameters);
        applyHistogramMode(parameters);
        applyAperture(parameters);
        applyMfHdrMode(parameters);
        applyDistortionCorrection(parameters);
        applyVideoSensitivitySmoothingMode(parameters);
        applyPeakingMode(parameters);
        return parameters.needCreatePreviewSession();
    }

    private void applyAwbColorCompensation(CameraParameters cameraParameters) {
        this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_MODE, 1);
        float awbColorCompensationAb = cameraParameters.getAwbColorCompensationAb();
        float awbColorCompensationGm = cameraParameters.getAwbColorCompensationGm();
        if (CameraParameterConverter.AwbMode.isWhiteBalanceCustomParameter(cameraParameters.getWhiteBalance())) {
            awbColorCompensationGm -= cameraParameters.getAwbColorCompensationCustomGm();
        }
        if (PlatformCapability.isAwbAbGmCompensationFloatSupported(cameraParameters.getCameraId())) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_AB_GM, new float[]{awbColorCompensationAb, awbColorCompensationGm});
            return;
        }
        if (PlatformCapability.isAwbAbCompensationSupported(cameraParameters.getCameraId())) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_AB, Integer.valueOf((int) awbColorCompensationAb));
        }
        if (PlatformCapability.isAwbGmCompensationSupported(cameraParameters.getCameraId())) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_GM, Integer.valueOf((int) awbColorCompensationGm));
        }
    }

    private void applyAeMode(CameraParameters cameraParameters) {
        int api2Value = CameraParameterConverter.AeMode.getApi2Value(cameraParameters.getAeMode());
        this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_MODE, 1);
        if (api2Value == 0) {
            this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_AE_MODE, 0);
        } else {
            this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_AE_MODE, 1);
        }
        this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AE_MODE, Integer.valueOf(api2Value));
    }

    private void applyAeRegionMode(CameraParameters cameraParameters) {
        if (CameraParameterConverter.AeRegionMode.getApi2Value(cameraParameters.getAeRegionMode()) == 2) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AE_REGION_MODE, 2);
        } else {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AE_REGION_MODE, 3);
        }
    }

    private void applyZoom(CameraParameters cameraParameters) {
        this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_ZOOM_RATIO, Float.valueOf(cameraParameters.getZoomRatio()));
    }

    private void applyPowerSaveMode(CameraParameters cameraParameters) {
        this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_POWER_SAVE_MODE, Integer.valueOf(CameraParameterConverter.PowerSaveMode.getApi2Value(cameraParameters.getPowerMode())));
    }

    private void applyExposureTimeLimit(CameraParameters cameraParameters) {
        this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_EXPOSURE_TIME_LIMIT, Long.valueOf(cameraParameters.getExposureTimeLimit()));
    }

    private void applyFocusMode(CameraParameters cameraParameters) {
        Integer numValueOf = Integer.valueOf(CameraParameterConverter.FocusMode.getApi2Value(cameraParameters.getFocusMode()));
        Integer numValueOf2 = Integer.valueOf(CameraParameterConverter.FocusArea.getApi2Value(cameraParameters.getFocusArea()));
        List<Rect> focusRectangles = cameraParameters.getFocusRectangles();
        int size = focusRectangles.size();
        MeteringRectangle[] meteringRectangleArr = new MeteringRectangle[size];
        if (CamLog.VERBOSE) {
            CamLog.m83v("setFocusRectangles() : rectangles = " + focusRectangles);
        }
        for (int i = 0; i < size; i++) {
            Rect rect = focusRectangles.get(i);
            if (CamLog.VERBOSE) {
                CamLog.m83v("setFocusRectangles() : area.rect = " + rect);
            }
            if (rect.isEmpty()) {
                meteringRectangleArr[i] = new MeteringRectangle(PlatformCapability.getActiveArraySize(cameraParameters.getCameraId()), 1);
            } else if ("auto".equals(cameraParameters.getFocusMode())) {
                meteringRectangleArr[i] = new MeteringRectangle(new Rect(focusRectangles.get(i).centerX(), focusRectangles.get(i).centerY(), focusRectangles.get(i).centerX() + 1, focusRectangles.get(i).centerY() + 1), 1);
            } else {
                int i2 = (cameraParameters.getVideoSize().getVideoRect().right / 6) / 2;
                meteringRectangleArr[i] = new MeteringRectangle(new Rect(focusRectangles.get(i).centerX() - i2, focusRectangles.get(i).centerY() - i2, focusRectangles.get(i).centerX() + i2, focusRectangles.get(i).centerY() + i2), 1);
            }
            if (CamLog.VERBOSE) {
                CamLog.m83v("setFocusRectangles() : rectangle = " + meteringRectangleArr[i].toString());
            }
        }
        this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_MODE, 1);
        this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_AF_MODE, numValueOf);
        this.mCaptureRequestHolder.set(CaptureRequest.LENS_FOCUS_DISTANCE, Float.valueOf(cameraParameters.getFocusRange()));
        this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_AF_REGION_MODE, numValueOf2);
        this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_AF_REGIONS, meteringRectangleArr);
    }

    private void applyIso(CameraParameters cameraParameters) {
        int iso = cameraParameters.getIso();
        android.util.Range<Integer> supportedRange =
            PlatformCapability.getSupportedIsoRange(
                cameraParameters.getCameraId(),
                Boolean.valueOf("auto".equals(cameraParameters.getHybridZoom())));
        if (supportedRange == null) {
            if (iso <= 0) {
                CamLog.m79e("Camera2 device does not expose a manual ISO range; retaining auto exposure.");
                return;
            }
        } else {
            if (iso <= 0) {
                iso = supportedRange.getLower().intValue();
            }
            iso = Math.max(supportedRange.getLower().intValue(),
                Math.min(iso, supportedRange.getUpper().intValue()));
        }
        this.mCaptureRequestHolder.set(
            CaptureRequest.SENSOR_SENSITIVITY, Integer.valueOf(iso));
    }

    private void applyHistogramMode(CameraParameters cameraParameters) {
        Integer api2Value;
        if (PlatformCapability.isHistogramSupported(cameraParameters.getCameraId()) && (api2Value = CameraParameterConverter.Histogram.getApi2Value(cameraParameters.getHistogram())) != null) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_HISTOGRAM_MODE, api2Value);
        }
    }

    private void applyAperture(CameraParameters cameraParameters) {
        this.mCaptureRequestHolder.set(CaptureRequest.LENS_APERTURE, Float.valueOf(cameraParameters.getAperture()));
    }

    private void applyMfHdrMode(CameraParameters cameraParameters) {
        if (PlatformCapability.isMultiFrameHdrModeSupported(cameraParameters.getCameraId())) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_VIDEO_MULTI_FRAME_HDR_MODE, Integer.valueOf(CameraParameterConverter.VideoMfHdrMode.getApi2Value(cameraParameters.getMfHdrMode().getValue())));
        }
    }

    private void applyVideoSensitivitySmoothingMode(CameraParameters cameraParameters) {
        if (PlatformCapability.isVideoSensitivitySmoothingModeSupported(cameraParameters.getCameraId())) {
            cameraParameters.setVideoSensitivitySmoothingMode("on");
            Integer api2Value = CameraParameterConverter.SensitivitySmoothingMode.getApi2Value(cameraParameters.getVideoSensitivitySmoothingMode());
            if (api2Value != null) {
                this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_VIDEO_SENSITIVITY_SMOOTHING_MODE, api2Value);
            }
        }
    }

    private void applyPeakingMode(CameraParameters cameraParameters) {
        Integer api2Value;
        if (PlatformCapability.isPeakingSupported(cameraParameters.getCameraId()) && (api2Value = CameraParameterConverter.PeakingMode.getApi2Value(cameraParameters.getPeaking(), cameraParameters.getPeakingColor())) != null) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_PEAKING_MODE, api2Value);
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_PEAKING_LEVEL, 1);
        }
    }

    private void applyHybridZoom(CameraParameters cameraParameters) {
        Integer api2Value;
        if (PlatformCapability.isHybridZoomSupported(cameraParameters.getCameraId()) && (api2Value = CameraParameterConverter.HybridZoomMode.getApi2Value(cameraParameters.getHybridZoom())) != null) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_HYBRID_ZOOM_MODE, api2Value);
        }
    }

    Rect getVideoPreviewSize(CameraInfo.CameraId cameraId, Rect rect) {
        return CommonPlatformDependencyResolver.getOptimalVideoPreviewRect(rect, new Rect(0, 0, VideoSize._2520_1080.getVideoRect().width(), VideoSize._2520_1080.getVideoRect().height()), PlatformCapability.getSupportedPreviewSizes(cameraId));
    }

    private void applyFps(CameraParameters cameraParameters) {
        this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, FpsUtil.INSTANCE.getConvertedFpsRange(cameraParameters.getPreviewFpsRange(), cameraParameters.getCameraId(), cameraParameters.getVideoSize(), this.mIsRecording.booleanValue()));
        this.mCaptureRequestHolder.set(CaptureRequest.SENSOR_FRAME_DURATION, Long.valueOf(FpsUtil.INSTANCE.getConvertedFrameDuration(cameraParameters.getFrameDuration(), this.mIsRecording.booleanValue())));
    }

    private void applyFocalLength(CameraParameters cameraParameters) {
        if (PlatformCapability.isSonyFocalLengthSupported(cameraParameters.getCameraId())) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_LENS_FOCAL_LENGTH, Float.valueOf(cameraParameters.getFocalLength()));
        } else if (PlatformCapability.isAndroidFocalLengthSupported(cameraParameters.getCameraId())) {
            this.mCaptureRequestHolder.set(CaptureRequest.LENS_FOCAL_LENGTH, Float.valueOf(cameraParameters.getFocalLength()));
        }
    }

    private void applyWhiteBalance(CameraParameters cameraParameters) {
        String whiteBalance = cameraParameters.getWhiteBalance();
        if (CameraParameterConverter.AwbMode.isWhiteBalanceCustomParameter(whiteBalance)) {
            this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_AWB_MODE, 1);
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_WB_MODE, 1);
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_COLOR_CORRECTION_WB_RATIO, cameraParameters.getWhiteBalanceRatio());
        } else if (CameraParameterConverter.AwbMode.isWhiteBalanceTemperatureParameter(whiteBalance)) {
            if (!PlatformCapability.isWbTemperatureSupported(cameraParameters.getCameraId())) {
                return;
            }
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_WB_MODE, 2);
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_COLOR_CORRECTION_WB_TEMPERATURE, Float.valueOf(cameraParameters.getWbTemperature()));
        } else {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_WB_MODE, 0);
            this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_AWB_MODE, Integer.valueOf(CameraParameterConverter.AwbMode.getApi2Value(cameraParameters.getWhiteBalance())));
        }
        this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_MODE, 1);
    }

    private void applyAwbLock(CameraParameters cameraParameters) {
        this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_AWB_LOCK, Boolean.valueOf(cameraParameters.getAwbLock()));
    }

    public void setOrientation(CameraParameters cameraParameters) {
        this.mCaptureRequestHolder.set(CaptureRequest.JPEG_ORIENTATION, Integer.valueOf(cameraParameters.getRotation()));
    }

    private void applySavingRequest(CameraParameters cameraParameters) {
        this.mCaptureRequestHolder.set(CaptureRequest.JPEG_ORIENTATION, Integer.valueOf(cameraParameters.getRotation()));
    }

    private void applyShutterSpeed(CameraParameters cameraParameters) {
        long shutterSpeed = cameraParameters.getShutterSpeed();
        if (shutterSpeed > 0) {
            if (PlatformCapability.getMinShutterSpeed(cameraParameters.getCameraId()) > shutterSpeed) {
                shutterSpeed = PlatformCapability.getMinShutterSpeed(cameraParameters.getCameraId());
            } else if (shutterSpeed > PlatformCapability.getMaxShutterSpeed(cameraParameters.getCameraId())) {
                shutterSpeed = PlatformCapability.getMaxShutterSpeed(cameraParameters.getCameraId());
            }
            this.mCaptureRequestHolder.set(CaptureRequest.SENSOR_EXPOSURE_TIME, Long.valueOf(shutterSpeed));
        }
    }

    private void applyUseCase(CameraParameters cameraParameters) {
        Integer api2Value;
        if (!PlatformCapability.isUsecaseAvailable(cameraParameters.getCameraId()) || (api2Value = CameraParameterConverter.Usecase.getApi2Value(cameraParameters.getUsecase())) == null) {
            return;
        }
        this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_USECASE, api2Value);
    }

    private void applyVagueControlMode(CameraParameters cameraParameters) {
        Integer api2Value;
        if (!PlatformCapability.isVagueControlModeAvailable(cameraParameters.getCameraId()) || (api2Value = CameraParameterConverter.VagueControlMode.getApi2Value(cameraParameters.getVagueControlMode())) == null) {
            return;
        }
        this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_VAGUE_CONTROL_MODE, api2Value);
    }

    private void applyVideoStabilizationMode(CameraParameters cameraParameters) {
        if (PlatformCapability.isVideoStabilizationModeAvailable(cameraParameters.getCameraId())) {
            Integer vanillaValue = CameraParameterConverter.VideoStabilizationMode.getVanillaValue(cameraParameters.getVideoStabilizationMode());
            Integer vendorValue = CameraParameterConverter.VideoStabilizationMode.getVendorValue(cameraParameters.getVideoStabilizationMode());
            if (vanillaValue != null) {
                this.mCaptureRequestHolder.set(CaptureRequest.CONTROL_VIDEO_STABILIZATION_MODE, vanillaValue);
            }
            if (vendorValue != null) {
                this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_VIDEO_STABILIZATION_MODE, vendorValue);
            }
        }
    }

    private void applyOpticalStabilization(CameraParameters cameraParameters) {
        int i;
        if (cameraParameters.getOpticalStabilizationMode().equals("on")) {
            i = 1;
        } else {
            i = 0;
        }
        if (i != null) {
            this.mCaptureRequestHolder.set(CaptureRequest.LENS_OPTICAL_STABILIZATION_MODE, i);
        }
    }

    private void applyLook(CameraParameters cameraParameters) {
        Integer api2Value = CameraParameterConverter.Look.getApi2Value(cameraParameters.getLook());
        if (api2Value != null) {
            this.mCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_CINEMA_PROFILE, api2Value);
        }
    }

    private void applyDistortionCorrection(CameraParameters cameraParameters) {
        if (PlatformCapability.isDistortionCorrectionSupported(cameraParameters.getCameraId())) {
            cameraParameters.setDistortionCorrection(CameraParameters.DISTORTION_CORRECTION_FAST);
            Integer api2Value = CameraParameterConverter.DistortionCorrection.getApi2Value(cameraParameters.getDistortionCorrection());
            if (api2Value != null) {
                this.mCaptureRequestHolder.set(CaptureRequest.DISTORTION_CORRECTION_MODE, api2Value);
            }
        }
    }

    public void setCapturingMode(CapturingMode capturingMode) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked value:" + capturingMode);
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
            }
        } else {
            if (CameraInfoUtil.isHybridZoomSupported(capturingMode).booleanValue()) {
                parameters.setHybridZoom("auto");
            } else {
                parameters.setHybridZoom("off");
            }
            triggerRestartPreview(this.mCameraSessionId, true);
        }
    }

    public void setShutterSpeed(ShutterSpeed shutterSpeed, float f) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked value:" + shutterSpeed + "iso:" + parameters.getIso());
        }
        parameters.setShutterSpeed(shutterSpeed.getShutterSpeedInNanos(f));
        if (shutterSpeed == ShutterSpeed.AUTO) {
            parameters.setAeMode("auto");
            return;
        }
        if (Iso.ISO_AUTO.getIsoValue() == parameters.getIso()) {
            parameters.setAeMode("auto");
        } else if (PlatformCapability.getSupportedAeModes(parameters.getCameraId()).contains("off")) {
            parameters.setAeMode("off");
        } else {
            parameters.setAeMode("auto");
        }
    }

    public void setFocusRange(FocusRange focusRange, int i) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked value:" + focusRange + " focus-mode:" + parameters.getFocusMode() + " FocusRange:" + parameters.getFocusRange());
        }
        parameters.setFocusRectangles(null);
        parameters.setFocusArea(CameraParameters.FOCUS_AREA_CENTER);
        if (focusRange == FocusRange.AF) {
            if (PlatformCapability.isFocusSupported(parameters.getCameraId())) {
                parameters.setFocusMode(CameraParameters.FOCUS_MODE_CONTINUOUS_VIDEO);
                return;
            } else {
                parameters.setFocusMode(CameraParameters.FOCUS_MODE_FIXED);
                return;
            }
        }
        parameters.setFocusMode(CameraParameters.FOCUS_MODE_MANUAL);
        if (FocusRange.DEFAULT == focusRange) {
            parameters.setFocusRange(CameraParameters.MANUAL_FOCUS_1M.floatValue());
        } else {
            parameters.setFocusRange(FocusRange.calculateFocusRange(parameters.getCameraId(), i));
        }
    }

    private void setFaceDetection() {
        if (getParameters(this.mCameraSessionId) == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        boolean z = CamLog.DEBUG;
    }

    private void setFaceDetectionAndCommit(boolean z) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked on:" + z);
        }
        setFaceDetection();
        commitParameters(this.mCameraSessionId);
    }

    public void setLook(Look look) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked value:" + look);
            }
            parameters.setLook(look.getValue());
        }
    }

    public void setPeaking(Peaking peaking) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else if (!PlatformCapability.isPeakingSupported(parameters.getCameraId())) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Peaking is not supported.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked value:" + peaking);
            }
            parameters.setPeaking(peaking.getValue());
        }
    }

    public void setPeakingColor(PeakingColor peakingColor) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else if (!PlatformCapability.isPeakingSupported(parameters.getCameraId())) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Peaking is not supported.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked value:" + peakingColor);
            }
            parameters.setPeakingColor(peakingColor.getValue());
        }
    }

    public void setActivityForeground(boolean z) {
        this.mActivityIsInForeground = z;
    }

    public void setIsInShutdownNow(boolean z) {
        this.mIsInShutdownNow = z;
    }

    public void setVideoHdr(VideoHdr videoHdr) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
            }
        } else {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked value:" + videoHdr + " prev:" + parameters.getVideoHdr());
            }
            if (parameters.getVideoHdr() != videoHdr) {
                parameters.setVideoHdr(videoHdr);
                triggerRestartPreview(this.mCameraSessionId, false);
            }
        }
    }

    public void setWhiteBalanceRatio(int[] iArr) {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("This session has been closed, so this request was refused.");
                return;
            }
            return;
        }
        parameters.setWhiteBalanceRatio(iArr);
    }

    public void startWbCustomTrigger() {
        DeviceStateMachine deviceStateMachine = this.mDeviceStateMachineSet.get();
        if (deviceStateMachine != null) {
            deviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_START_WB_CUSTOM, new Object[0]);
        }
    }

    public void stopWbCustomTrigger() {
        DeviceStateMachine deviceStateMachine = this.mDeviceStateMachineSet.get();
        if (deviceStateMachine != null) {
            deviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_STOP_WB_CUSTOM, new Object[0]);
        }
    }

    public void startHistogramMonitoring() {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
            }
        } else {
            if (PlatformCapability.isHistogramSupported(parameters.getCameraId())) {
                parameters.setHistogram(CameraParameters.HISTOGRAM_LUMINANCE);
                commitParameters(this.mCameraSessionId);
            }
            if (this.mDeviceStateMachineSet.get() != null) {
                this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_START_HISTOGRAM_MONITORING, new Object[0]);
            }
        }
    }

    public void stopHistogramMonitoring() {
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
            }
        } else {
            if (PlatformCapability.isHistogramSupported(parameters.getCameraId())) {
                parameters.setHistogram("off");
                commitParameters(this.mCameraSessionId);
            }
            if (this.mDeviceStateMachineSet.get() != null) {
                this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_STOP_HISTOGRAM_MONITORING, new Object[0]);
            }
        }
    }

    public void startObjectTracking(Rect rect) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked position:" + rect);
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
            }
        } else if (PlatformCapability.isObjectTrackingSupported(parameters.getCameraId())) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_START_OBJECT_TRACKING, Integer.valueOf(rect.centerX()), Integer.valueOf(rect.centerY()));
        }
    }

    public void stopObjectTracking() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked");
        }
        if (getParameters(this.mCameraSessionId) == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
            }
        } else if (!isObjectTrackingRunning()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Object tracking is not running.");
            }
        } else {
            DeviceStateMachine deviceStateMachine = this.mDeviceStateMachineSet.get();
            if (deviceStateMachine != null) {
                deviceStateMachine.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_STOP_OBJECT_TRACKING, new Object[0]);
            }
        }
    }

    public void notifyObjectTracked(CaptureResultNotifier.ObjectTrackingResult objectTrackingResult) {
        this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_OBJECT_TRACKED, objectTrackingResult);
    }

    public void notifyObjectTrackingLost() {
        this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_ON_OBJECT_TRACKING_LOST, new Object[0]);
    }

    public boolean isObjectTrackingRunning() {
        return this.mIsObjectTrackingRunning;
    }

    public boolean isFaceDetectionRunning() {
        return this.mIsFaceDetectionRunning;
    }

    public void startFaceDetection() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked");
        }
        CameraParameters parameters = getParameters(this.mCameraSessionId);
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
            }
        } else if (isFaceDetectionRunning()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Face detection is already running.");
            }
        } else {
            if (PlatformCapability.isFaceDetectionAvailable(parameters.getCameraId()) && this.mDeviceStateMachineSet.get() != null) {
                this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_START_FACE_DETECTION, new Object[0]);
            }
            setFaceDetectionAndCommit(true);
        }
    }

    public void stopFaceDetection() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked");
        }
        stopFaceDetection(this.mCameraSessionId);
        setFaceDetectionAndCommit(false);
    }

    private void stopFaceDetection(CameraSessionId cameraSessionId) {
        if (getParameters(cameraSessionId) == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
            }
        } else if (!isFaceDetectionRunning()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Face detection is not running.");
            }
        } else if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_STOP_FACE_DETECTION, true);
        }
    }

    public void startZoomMonitoring() {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_START_MONITOR_ZOOM, new Object[0]);
        }
    }

    public void stopZoomMonitoring() {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_STOP_MONITOR_ZOOM, new Object[0]);
        }
    }

    public void changeZoomRatio(float[] fArr, boolean z) {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_CHANGE_ZOOM_RATIO, fArr, Boolean.valueOf(z));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setRepeatingRequestForStopRecording() {
        if (this.mDeviceStateMachineSet.get() != null) {
            this.mDeviceStateMachineSet.get().sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_START_PREVIEW, new Object[0]);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onPreviewThumbnailCreated(Bitmap bitmap, CaptureSavingRequestHolder captureSavingRequestHolder) {
        CameraDeviceHandlerCallback cameraDeviceHandlerCallback = this.mCallbackForCaptureRequest;
        if (cameraDeviceHandlerCallback != null) {
            cameraDeviceHandlerCallback.onTakePictureDone(bitmap, captureSavingRequestHolder);
        }
    }

    private class DeviceStateMachineCallbackImpl implements IDeviceStateMachineCallback {
        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onFaceDetected(CaptureResultNotifier.FaceDetectionResult faceDetectionResult, boolean z, boolean z2, boolean z3, boolean z4) {
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onObjectTracked(CaptureResultNotifier.ObjectTrackingResult objectTrackingResult) {
        }

        private DeviceStateMachineCallbackImpl() {
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onError(CameraSessionId cameraSessionId, int i) {
            CameraSessionInfo openCloseStatusInfo = CameraSessionInfo.getOpenCloseStatusInfo(cameraSessionId);
            if (openCloseStatusInfo != null) {
                openCloseStatusInfo.setCameraError();
                if (CamLog.DEBUG) {
                    CamLog.m77d("invoked sessionId:" + cameraSessionId + " error:" + i);
                }
                CameraSessionInfo.removeOpenCloseStatusInfo(cameraSessionId);
            }
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onDeviceError();
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onDisconnected(CameraSessionId cameraSessionId) {
            CameraSessionInfo openCloseStatusInfo = CameraSessionInfo.getOpenCloseStatusInfo(cameraSessionId);
            if (openCloseStatusInfo == null) {
                return;
            }
            openCloseStatusInfo.setCameraEvicted();
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked sessionId:" + cameraSessionId);
            }
            CameraDeviceHandler.this.mUiThreadHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.2
                @Override // java.lang.Runnable
                public void run() {
                    CameraDeviceHandler.this.closeCamera();
                }
            });
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.3
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onDeviceError();
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onOpening(CameraSessionId cameraSessionId) {
            CameraDeviceHandler.this.createCameraActionSound();
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onOpened(final CameraSessionId cameraSessionId) {
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.4
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onCameraOpened(cameraSessionId);
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onClosing(CameraSessionId cameraSessionId) {
            CameraSessionInfo openCloseStatusInfo = CameraSessionInfo.getOpenCloseStatusInfo(cameraSessionId);
            if (openCloseStatusInfo != null) {
                openCloseStatusInfo.setPerformed(OpenClosePerformStatus.CAMERA_CLOSED);
            } else if (CamLog.DEBUG) {
                CamLog.m77d("Camera session was already closed.");
            }
            CameraSessionInfo.removeOpenCloseStatusInfo(cameraSessionId);
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onClosed(final CameraSessionId cameraSessionId) {
            CameraDeviceHandler.this.releaseCameraActionSound();
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.5
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onCameraClosed(cameraSessionId);
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onCaptureRequested() {
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.6
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onCaptureRequested();
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onCaptureStarted() {
            if (CamLog.VERBOSE) {
                CamLog.m77d("T2 onCaptureStarted uptimeMillis:" + SystemClock.uptimeMillis());
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("onCaptureStarted");
            }
            try {
                if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                    CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.7
                        @Override // java.lang.Runnable
                        public void run() {
                            if (CameraDeviceHandler.this.mCallbackForCaptureRequest != null) {
                                CameraDeviceHandler.this.mCallbackForCaptureRequest.onRecordingStarted(true);
                            }
                        }
                    });
                }
            } catch (RuntimeException e) {
                CamLog.m84w("Start recording failed.", e);
                if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                    CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.8
                        @Override // java.lang.Runnable
                        public void run() {
                            if (CameraDeviceHandler.this.mCallbackForCaptureRequest != null) {
                                CameraDeviceHandler.this.mCallbackForCaptureRequest.onRecordingStarted(false);
                            }
                        }
                    });
                }
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onStartRecordingFailed() {
            if (CamLog.DEBUG) {
                CamLog.m77d("onStartRecordingFailed");
            }
            CameraDeviceHandler.this.setRepeatingRequestForStopRecording();
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.9
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallbackForCaptureRequest != null) {
                            CameraDeviceHandler.this.mCallbackForCaptureRequest.onStartRecordingFailed();
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onRecordError(final int i, final int i2) {
            CamLog.m79e("ERROR:MediaRecorder (" + i + ", " + i2 + ")");
            CameraDeviceHandler.this.setRepeatingRequestForStopRecording();
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.10
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallbackForCaptureRequest != null) {
                            CameraDeviceHandler.this.mCallbackForCaptureRequest.onRecordError(i, i2);
                        }
                        CameraDeviceHandler.this.mIsRecording = false;
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onRecordProgress(final long j) {
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.11
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallbackForCaptureRequest != null) {
                            CameraDeviceHandler.this.mCallbackForCaptureRequest.onRecordProgress(j);
                        }
                    }
                });
            }
            CameraDeviceHandler.this.mRecordingTime = j;
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onRecordFinished(final RecorderController.Result result, final RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder) {
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.12
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallbackForCaptureRequest != null) {
                            CameraDeviceHandler.this.mCallbackForCaptureRequest.onRecordFinished(result, videoSavingRequestBuilder);
                        }
                    }
                });
            }
            if (result == RecorderController.Result.FAIL) {
                CameraDeviceHandler.this.setRepeatingRequestForStopRecording();
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onConfigured(final CameraSessionId cameraSessionId, CameraCaptureSession cameraCaptureSession) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked sessionId:" + cameraSessionId);
            }
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.13
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onCameraActivated(cameraSessionId);
                        }
                    }
                });
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("onConfigured");
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onPreviewStarted(CameraSessionId cameraSessionId) {
            synchronized (CameraDeviceHandler.this.mOnPreviewStartedListenerLock) {
                Iterator it = CameraDeviceHandler.this.mOnPreviewStartedListenerSet.iterator();
                while (it.hasNext()) {
                    ((OnPreviewStartedListener) it.next()).onPreviewStarted(cameraSessionId);
                }
                CameraDeviceHandler.this.mOnPreviewStartedListenerSet.clear();
            }
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.14
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onPreviewStarted();
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onProperExposureGapChanged(final CaptureResultNotifier.ProperExposureGapResult properExposureGapResult) {
            CameraDeviceHandler.this.mLastProperExposureGapResult = properExposureGapResult;
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.15
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onProperExposureGapChanged(properExposureGapResult);
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onFocusRangeChanged(final CaptureResultNotifier.FocusRangeResult focusRangeResult) {
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.16
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onFocusRangeChanged(focusRangeResult);
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onPoseRotationChanged(final CaptureResultNotifier.PoseRotationResult poseRotationResult) {
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.17
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraParameters parameters = CameraDeviceHandler.this.getParameters(CameraDeviceHandler.this.mCameraSessionId);
                            if (parameters == null) {
                                if (CamLog.DEBUG) {
                                    CamLog.m77d("This session has been closed,so this request was refused.");
                                    return;
                                }
                                return;
                            }
                            CameraDeviceHandler.this.mCallback.onPoseRotationChanged(poseRotationResult, parameters.getCameraId());
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onWbStatusChanged(final CaptureResultNotifier.WbCustomStatusResult wbCustomStatusResult) {
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.18
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onWbStatusChanged(wbCustomStatusResult);
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onObjectTrackingRunning(boolean z) {
            CameraDeviceHandler.this.mIsObjectTrackingRunning = z;
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onFaceDetectionStarted() {
            CameraDeviceHandler.this.mIsFaceDetectionRunning = true;
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onFaceDetectionStopped() {
            CameraDeviceHandler.this.mIsFaceDetectionRunning = false;
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onHistogramChanged(final CaptureResultNotifier.HistogramResult histogramResult) {
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.19
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onHistogramChanged(histogramResult);
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onZoomRatioChanged(final float f) {
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.20
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onZoomRatioChanged(f);
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public void onCameraOtherErrorDetected(CameraSessionId cameraSessionId, ErrorCode errorCode) {
            if (CameraSessionInfo.getOpenCloseStatusInfo(cameraSessionId) != null) {
                CameraSessionInfo.getOpenCloseStatusInfo(cameraSessionId).setOtherError();
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked sessionId:" + cameraSessionId + " error:" + errorCode);
            }
            if (errorCode == ErrorCode.ERROR_ON_CAMERA_OPEN) {
                CameraSessionInfo.removeOpenCloseStatusInfo(cameraSessionId);
                CameraDeviceHandler.this.mDeviceStateMachineManager.removeActiveCameraSession(cameraSessionId);
                DeviceStateMachine deviceStateMachineRemove = CameraDeviceHandler.this.mDeviceStateMachineSet.remove(cameraSessionId);
                if (deviceStateMachineRemove != null) {
                    deviceStateMachineRemove.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_FINALIZE, cameraSessionId);
                }
            } else {
                CameraDeviceHandler.this.mUiThreadHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.21
                    @Override // java.lang.Runnable
                    public void run() {
                        CameraDeviceHandler.this.closeCamera();
                    }
                });
            }
            if (CameraDeviceHandler.this.mExternalNotificationHandler != null) {
                CameraDeviceHandler.this.mExternalNotificationHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraDeviceHandler.DeviceStateMachineCallbackImpl.22
                    @Override // java.lang.Runnable
                    public void run() {
                        if (CameraDeviceHandler.this.mCallback != null) {
                            CameraDeviceHandler.this.mCallback.onDeviceError();
                        }
                    }
                });
            }
        }

        @Override // com.sonymobile.cinemapro.device.state.IDeviceStateMachineCallback
        public <T> void onUpdatedCaptureRequestHolder(CaptureRequest.Key<T> key, T t) {
            CameraDeviceHandler.this.mCaptureRequestHolder.set(key, t);
        }
    }

    public class CameraDeviceHandlerInquirer {
        public CameraDeviceHandlerInquirer() {
        }

        public CameraParameters getParameters(CameraSessionId cameraSessionId) {
            return CameraDeviceHandler.this.getParameters(cameraSessionId);
        }

        public boolean isIgnoreCameraError() {
            return CameraDeviceHandler.this.mActivityIsInForeground;
        }

        public CaptureRequestHolder getCaptureRequestHolder() {
            return CameraDeviceHandler.this.mCaptureRequestHolder;
        }
    }

    private class DeviceStateMachineLifeCycleCallback implements DeviceStateMachine.IDeviceStateMachineLifeCycle {
        private DeviceStateMachineLifeCycleCallback() {
        }

        @Override // com.sonymobile.cinemapro.device.DeviceStateMachine.IDeviceStateMachineLifeCycle
        public void onInvalid(CameraSessionId cameraSessionId) {
            if (CamLog.DEBUG) {
                CamLog.m77d("DeviceStateMachineLifeCycle#onInvalid is called. notice CameraSessionId:" + cameraSessionId);
            }
            DeviceStateMachine deviceStateMachineRemove = CameraDeviceHandler.this.mDeviceStateMachineSet.remove(cameraSessionId);
            if (deviceStateMachineRemove != null) {
                deviceStateMachineRemove.sendEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_FINALIZE, cameraSessionId);
            }
            if (CameraDeviceHandler.this.mCloseCameraLatchSet != null && CameraDeviceHandler.this.mCloseCameraLatchSet.first == cameraSessionId) {
                ((CountDownLatch) CameraDeviceHandler.this.mCloseCameraLatchSet.second).countDown();
            }
            if (CameraDeviceHandler.this.mDeviceStateMachineSet.getActiveDeviceStateMachineCount() > 0) {
                CamLog.m77d("Need broadcast for release pending camera open.");
                CameraDeviceHandler.this.mDeviceStateMachineSet.broadcastEvent(DeviceStateMachine.DeviceTransitterEvent.EVENT_FINALIZE, cameraSessionId);
            }
        }
    }

    private String getOpticalStabilizationMode(CameraParameters cameraParameters, VideoStabilizer videoStabilizer) {
        return (PlatformCapability.isOpticalStabilizationSupported(cameraParameters.getCameraId()) && videoStabilizer == VideoStabilizer.ON) ? "on" : "off";
    }

    private String getVideoStabilizationMode(CameraParameters cameraParameters, VideoStabilizer videoStabilizer) {
        if (PlatformCapability.isVideoStabilizationModeAvailable(cameraParameters.getCameraId())) {
            return (!PlatformCapability.isOpticalStabilizationSupported(cameraParameters.getCameraId()) || PlatformCapability.isOisEisSyncSupported(cameraParameters.getCameraId())) ? getVideoStabilizerDeviceValue(getCameraId(), videoStabilizer, cameraParameters.getVideoSize(), cameraParameters.getVideoHdr(), ((Integer) cameraParameters.getPreviewFpsRange().getUpper()).intValue(), cameraParameters.getMfHdrMode()) : "off";
        }
        return "off";
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0016  */
    private String getVideoStabilizerDeviceValue(CameraInfo.CameraId cameraId, VideoStabilizer videoStabilizer, VideoSize videoSize, VideoHdr videoHdr, int i, MfHdrMode mfHdrMode) {
        String str;
        if (videoStabilizer == VideoStabilizer.ON) {
            if (PlatformCapability.isIntelligentActiveSupported(cameraId, videoSize, videoHdr, i, mfHdrMode)) {
                str = CameraParameters.VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE;
            } else if (PlatformCapability.isSteadyShotSupported(cameraId, videoSize, videoHdr, i, mfHdrMode)) {
                str = "on";
            } else {
                str = "off";
            }
        } else {
            str = "off";
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("getVideoStabilizerDeviceValue() videoStabilizer: " + videoStabilizer + " deviceValue: " + str);
        }
        return str;
    }

    private MfHdrMode getMfHdrMode(CameraParameters cameraParameters, MfHdrMode mfHdrMode) {
        return !PlatformCapability.isMultiFrameHdrModeSupported(cameraParameters.getCameraId(), cameraParameters.getVideoSize(), ((Integer) cameraParameters.getPreviewFpsRange().getUpper()).intValue(), "auto".equals(cameraParameters.getHybridZoom())) ? MfHdrMode.OFF : mfHdrMode;
    }

    private static class CaptureResultCallbackImpl implements SurfaceCapture.ResultCallback {
        private CameraDeviceHandler mCameraDeviceHandler;
        private CaptureSavingRequestHolder mHolder;

        CaptureResultCallbackImpl(CameraDeviceHandler cameraDeviceHandler, CaptureSavingRequestHolder captureSavingRequestHolder) {
            CaptureSavingRequestHolder captureSavingRequestHolder2 = new CaptureSavingRequestHolder();
            this.mHolder = captureSavingRequestHolder2;
            this.mCameraDeviceHandler = cameraDeviceHandler;
            captureSavingRequestHolder2.copy(captureSavingRequestHolder);
        }

        @Override // com.sonymobile.cinemapro.device.SurfaceCapture.ResultCallback
        public void onPreviewThumbnailCreated(Bitmap bitmap) {
            CameraDeviceHandler cameraDeviceHandler = this.mCameraDeviceHandler;
            if (cameraDeviceHandler != null) {
                cameraDeviceHandler.onPreviewThumbnailCreated(bitmap, this.mHolder);
            }
        }
    }

    public static class PreviewSessionRequest {
        private boolean mIsVideoHdr;
        private final String mSessionIdTag;

        private PreviewSessionRequest(CameraSessionId cameraSessionId) {
            this.mSessionIdTag = cameraSessionId.toString();
            clear();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void needVideoHdr(boolean z) {
            this.mIsVideoHdr = z;
        }

        public boolean isVideoHdr() {
            return this.mIsVideoHdr;
        }

        private void clear() {
            this.mIsVideoHdr = false;
        }

        public String toString() {
            return getClass().getSimpleName() + "{sessionId=" + this.mSessionIdTag + ", isVideoHdr=" + this.mIsVideoHdr + "}";
        }

        public boolean equals(Object obj) {
            return (obj instanceof PreviewSessionRequest) && toString().equals(obj.toString());
        }

        public int hashCode() {
            return toString().hashCode();
        }
    }
}
