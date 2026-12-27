.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$ConfigStateCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnObjectTrackingCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnWbStateChangedCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnZoomChangedCallbackImpl;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFocusCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnHistogramChangedCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;,
        Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnZoomRatioCallback;
    }
.end annotation


# static fields
.field private static final CAPTURE_REQUEST_DUMP_TYPE:Lcom/sonymobile/cinemapro/device/CaptureRequestDumper$Type;


# instance fields
.field private mApplicationContext:Landroid/content/Context;

.field private mCameraDeviceHandlerCallback:Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

.field private mCameraDeviceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

.field private final mCameraDeviceStatusThreadHandler:Landroid/os/Handler;

.field private mCameraErrorStatus:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

.field private mCameraManager:Landroid/hardware/camera2/CameraManager;

.field private mCameraStateCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

.field private mCaptureRequestDumper:Lcom/sonymobile/cinemapro/device/CaptureRequestDumper;

.field private mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

.field private final mCaptureResultCheckerLock:Ljava/lang/Object;

.field private final mCaptureResultCheckerSet:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;",
            ">;"
        }
    .end annotation
.end field

.field private mCaptureResultHolder:Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

.field private mCaptureSessionCallbackExecutor:Ljava/util/concurrent/ExecutorService;

.field private mCaptureSessionInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

.field private mConfigStateCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$ConfigStateCallback;

.field private mDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

.field private mDeviceStateMachine:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

.field private final mDeviceThreadHandler:Landroid/os/Handler;

.field private mFaceDetectionResultChecker:Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;

.field private mFocusResultChecker:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

.field private mHistogramResultChecker:Lcom/sonymobile/cinemapro/device/HistogramChecker;

.field private mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

.field private mLifeCycleCallback:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

.field private mNeedCheckRepeatingRequest:Z

.field private final mObjectTrackingCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnObjectTrackingCallback;

.field private mObjectTrackingResultChecker:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

.field private final mOnFaceDetectionCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;

.field private final mOnPoseRotationCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;

.field private final mOnProperExposureGapChangedCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;

.field private final mOnWbStatusResultChangedCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnWbStateChangedCallback;

.field private final mOnZoomChangedCallBack:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnZoomChangedCallbackImpl;

.field private mPoseRotationResultChecker:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

.field private mProperExposureGapResultChecker:Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;

.field private final mRecorderListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

.field private mSavingSurfaceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

.field private final mTimeoutEvfPreparedCallback:Ljava/lang/Runnable;

.field private final mUiThreadHandler:Landroid/os/Handler;

.field private mVideoRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderController;

.field private mWbResultChecker:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

.field private mZoomRatioChecker:Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCameraDeviceInfo(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCameraErrorStatus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraErrorStatus:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCaptureResultCheckerLock(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCaptureResultCheckerSet(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/util/HashSet;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCaptureResultHolder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/CaptureResultHolder;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultHolder:Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceStateMachine(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceStateMachine:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHistogramResultChecker(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/HistogramChecker;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mHistogramResultChecker:Lcom/sonymobile/cinemapro/device/HistogramChecker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLifeCycleCallback(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mLifeCycleCallback:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPoseRotationResultChecker(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mPoseRotationResultChecker:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideoRecorder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/recorder/RecorderController;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mVideoRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderController;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 76
    sget-object v0, Lcom/sonymobile/cinemapro/device/CaptureRequestDumper$Type;->DIFF:Lcom/sonymobile/cinemapro/device/CaptureRequestDumper$Type;

    sput-object v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->CAPTURE_REQUEST_DUMP_TYPE:Lcom/sonymobile/cinemapro/device/CaptureRequestDumper$Type;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;Landroid/os/Handler;Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/DeviceStateMachine;Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;)V
    .locals 2

    .line 306
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 90
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceHandlerCallback:Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    .line 92
    new-instance v1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraStateCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

    .line 93
    new-instance v1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$ConfigStateCallback;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$ConfigStateCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$ConfigStateCallback-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mConfigStateCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$ConfigStateCallback;

    .line 105
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mObjectTrackingResultChecker:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

    .line 106
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFaceDetectionResultChecker:Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;

    .line 107
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mPoseRotationResultChecker:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    .line 108
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mProperExposureGapResultChecker:Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;

    .line 109
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mWbResultChecker:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    .line 110
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mHistogramResultChecker:Lcom/sonymobile/cinemapro/device/HistogramChecker;

    .line 111
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFocusResultChecker:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    .line 112
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mZoomRatioChecker:Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;

    .line 114
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    .line 115
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraErrorStatus:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    .line 116
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureSessionInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    .line 117
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mSavingSurfaceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    const/4 v1, 0x0

    .line 120
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mNeedCheckRepeatingRequest:Z

    .line 123
    new-instance v1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$1;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mTimeoutEvfPreparedCallback:Ljava/lang/Runnable;

    .line 1316
    new-instance v1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mRecorderListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    .line 307
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mApplicationContext:Landroid/content/Context;

    .line 308
    const-string v1, "camera"

    .line 309
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CameraManager;

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    .line 311
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    .line 312
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object p2

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    .line 313
    iput-object p3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceThreadHandler:Landroid/os/Handler;

    .line 314
    iput-object p4, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mUiThreadHandler:Landroid/os/Handler;

    .line 316
    iput-object p5, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceStateMachine:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    .line 317
    iput-object p6, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mLifeCycleCallback:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

    .line 319
    new-instance p2, Landroid/os/HandlerThread;

    const-string p3, "StatusCallback"

    const/16 p4, 0xa

    invoke-direct {p2, p3, p4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 321
    invoke-virtual {p2}, Landroid/os/HandlerThread;->start()V

    .line 322
    new-instance p3, Landroid/os/Handler;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p3, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceStatusThreadHandler:Landroid/os/Handler;

    .line 324
    const-string p2, "CameraCaptureSessionCallback"

    invoke-static {p1, p2, p4}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureSessionCallbackExecutor:Ljava/util/concurrent/ExecutorService;

    .line 327
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    .line 328
    new-instance p1, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultHolder:Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

    .line 329
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    .line 332
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnFaceDetectionCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;

    .line 333
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnObjectTrackingCallback;

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnObjectTrackingCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnObjectTrackingCallback-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mObjectTrackingCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnObjectTrackingCallback;

    .line 334
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnPoseRotationCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;

    .line 335
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnProperExposureGapChangedCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;

    .line 336
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnWbStateChangedCallback;

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnWbStateChangedCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnWbStateChangedCallback-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnWbStatusResultChangedCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnWbStateChangedCallback;

    .line 337
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnZoomChangedCallbackImpl;

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnZoomChangedCallbackImpl;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnZoomChangedCallbackImpl-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnZoomChangedCallBack:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnZoomChangedCallbackImpl;

    return-void
.end method


# virtual methods
.method clearCaptureRequestDumper()V
    .locals 1

    const/4 v0, 0x0

    .line 564
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureRequestDumper:Lcom/sonymobile/cinemapro/device/CaptureRequestDumper;

    return-void
.end method

.method clearCaptureResultHolder()V
    .locals 0

    .line 887
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultHolder:Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->clear()V

    return-void
.end method

.method clearCaptureSessionInfo()V
    .locals 1

    .line 519
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureSessionInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    if-eqz v0, :cond_0

    .line 520
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->clearAll()V

    const/4 v0, 0x0

    .line 521
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureSessionInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    :cond_0
    return-void
.end method

.method clearResultCheckersForCameraClose()V
    .locals 2

    .line 866
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeFaceDetectionResultChecker()Z

    .line 867
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeObjectTrackingResultChecker()Z

    .line 868
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeCustomWbResultChecker()Z

    .line 869
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeZoomChecker()Z

    .line 870
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeFocusResultChecker()Z

    .line 873
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 874
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    const/4 v1, 0x0

    .line 875
    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mProperExposureGapResultChecker:Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;

    .line 876
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method clearSurfaceInfo()V
    .locals 1

    const/4 v0, 0x0

    .line 538
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mSavingSurfaceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    return-void
.end method

.method copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;
    .locals 0

    .line 626
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->copy()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object p0

    return-object p0
.end method

.method createCameraInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 2

    .line 476
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    .line 477
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraErrorStatus:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    .line 478
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mSavingSurfaceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    return-void
.end method

.method createCaptureRequestDumper(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    .line 546
    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureRequestDumper;

    sget-object v1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->CAPTURE_REQUEST_DUMP_TYPE:Lcom/sonymobile/cinemapro/device/CaptureRequestDumper$Type;

    invoke-direct {v0, v1, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestDumper;-><init>(Lcom/sonymobile/cinemapro/device/CaptureRequestDumper$Type;Landroid/hardware/camera2/CameraCaptureSession;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureRequestDumper:Lcom/sonymobile/cinemapro/device/CaptureRequestDumper;

    return-void
.end method

.method varargs createCaptureRequestHolder(I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;
    .locals 1

    .line 575
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    .line 576
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->-$$Nest$fgetdevice(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;)Landroid/hardware/camera2/CameraDevice;

    move-result-object p0

    .line 575
    invoke-virtual {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object p0

    return-object p0
.end method

.method createCaptureSessionInfo()V
    .locals 1

    .line 503
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureSessionInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    return-void
.end method

.method getApplicationContext()Landroid/content/Context;
    .locals 0

    .line 346
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mApplicationContext:Landroid/content/Context;

    return-object p0
.end method

.method getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;
    .locals 0

    .line 896
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceHandlerCallback:Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    return-object p0
.end method

.method getCameraDeviceStatusThreadHandler()Landroid/os/Handler;
    .locals 0

    .line 401
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceStatusThreadHandler:Landroid/os/Handler;

    return-object p0
.end method

.method getCameraErrorStatus()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;
    .locals 0

    .line 496
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraErrorStatus:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    return-object p0
.end method

.method getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;
    .locals 0

    .line 487
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    return-object p0
.end method

.method getCameraManager()Landroid/hardware/camera2/CameraManager;
    .locals 0

    .line 355
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    return-object p0
.end method

.method getCameraStateCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;
    .locals 0

    .line 905
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraStateCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

    return-object p0
.end method

.method public getCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;
    .locals 0

    .line 608
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    return-object p0
.end method

.method public getCaptureResultHolder()Lcom/sonymobile/cinemapro/device/CaptureResultHolder;
    .locals 0

    .line 880
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultHolder:Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

    return-object p0
.end method

.method getCaptureSessionCallback(ZZ)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
    .locals 2

    .line 933
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;ZZLcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback-IA;)V

    return-object v0
.end method

.method getCaptureSessionCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;
    .locals 3

    .line 923
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;ZLcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback-IA;)V

    return-object v0
.end method

.method getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 410
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureSessionCallbackExecutor:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;
    .locals 0

    .line 512
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureSessionInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    return-object p0
.end method

.method getConfigStateCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$ConfigStateCallback;
    .locals 0

    .line 914
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mConfigStateCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$ConfigStateCallback;

    return-object p0
.end method

.method getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;
    .locals 0

    .line 364
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    return-object p0
.end method

.method public getDeviceThreadHandler()Landroid/os/Handler;
    .locals 0

    .line 383
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceThreadHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public getLastVideoSavingRequest()Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;
    .locals 0

    .line 1412
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    return-object p0
.end method

.method public getRecorderListener()Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;
    .locals 0

    .line 1361
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mRecorderListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    return-object p0
.end method

.method getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;
    .locals 0

    .line 531
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mSavingSurfaceInfo:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    return-object p0
.end method

.method getUiThreadHandler()Landroid/os/Handler;
    .locals 0

    .line 392
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mUiThreadHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public getVideoRecorder()Lcom/sonymobile/cinemapro/recorder/RecorderController;
    .locals 0

    .line 1386
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mVideoRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderController;

    return-object p0
.end method

.method public needCheckRepeatingRequest()Z
    .locals 0

    .line 458
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mNeedCheckRepeatingRequest:Z

    return p0
.end method

.method quitDeviceThread()V
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceThreadHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quitSafely()V

    .line 418
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceStatusThreadHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quitSafely()V

    .line 419
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureSessionCallbackExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method public releaseRecorder()V
    .locals 1

    .line 1393
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mVideoRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderController;

    if-eqz v0, :cond_0

    .line 1394
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->release()Z

    const/4 v0, 0x0

    .line 1395
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mVideoRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderController;

    :cond_0
    return-void
.end method

.method removeCustomWbResultChecker()Z
    .locals 5

    .line 850
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 851
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mWbResultChecker:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 852
    monitor-exit v0

    return v2

    .line 855
    :cond_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v3, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 856
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    new-array v1, v3, [Ljava/lang/String;

    const-string v4, "remove custom wb status checker."

    aput-object v4, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    const/4 v1, 0x0

    .line 857
    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mWbResultChecker:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    .line 858
    monitor-exit v0

    return v3

    :catchall_0
    move-exception p0

    .line 859
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method removeFaceDetectionResultChecker()Z
    .locals 3

    .line 795
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 796
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFaceDetectionResultChecker:Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;

    if-nez v1, :cond_0

    .line 797
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 800
    :cond_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 801
    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFaceDetectionResultChecker:Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;

    .line 802
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 804
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onFaceDetectionStopped()V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 802
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method removeFocusResultChecker()Z
    .locals 3

    .line 696
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 697
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFocusResultChecker:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    if-nez v1, :cond_0

    .line 698
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 701
    :cond_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 702
    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFocusResultChecker:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    .line 703
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 704
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method removeHistogramResultChecker()Z
    .locals 3

    .line 728
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 729
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mHistogramResultChecker:Lcom/sonymobile/cinemapro/device/HistogramChecker;

    if-nez v1, :cond_0

    .line 730
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 733
    :cond_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 734
    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mHistogramResultChecker:Lcom/sonymobile/cinemapro/device/HistogramChecker;

    .line 735
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 736
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method removeObjectTrackingResultChecker()Z
    .locals 4

    .line 765
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 766
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mObjectTrackingResultChecker:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 767
    monitor-exit v0

    return v2

    .line 770
    :cond_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v3, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 771
    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mObjectTrackingResultChecker:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

    .line 772
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 774
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, v2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onObjectTrackingRunning(Z)V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 772
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method removePoseRotationResultChecker()Z
    .locals 3

    .line 823
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 824
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mPoseRotationResultChecker:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    if-nez v1, :cond_0

    .line 825
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 828
    :cond_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 829
    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mPoseRotationResultChecker:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    .line 830
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 831
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method removeZoomChecker()Z
    .locals 3

    .line 664
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 665
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mZoomRatioChecker:Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;

    if-nez v1, :cond_0

    .line 666
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 669
    :cond_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    .line 670
    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mZoomRatioChecker:Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;

    .line 671
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 672
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public runOnDeviceThread(Ljava/lang/Runnable;)V
    .locals 1

    .line 428
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceThreadHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 429
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 431
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceThreadHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method setCallback(Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;)V
    .locals 0

    .line 373
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCameraDeviceHandlerCallback:Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    return-void
.end method

.method public setCaptureRequestHolder(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V
    .locals 0

    .line 617
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    return-void
.end method

.method setCustomWbResultChecker()Z
    .locals 6

    .line 835
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 836
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mWbResultChecker:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 837
    monitor-exit v0

    return v2

    .line 840
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceThreadHandler()Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnWbStatusResultChangedCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnWbStateChangedCallback;

    .line 841
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v5

    invoke-static {v5}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->-$$Nest$fgetcameraId(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v5

    invoke-direct {v1, v3, v4, v5}, Lcom/sonymobile/cinemapro/device/WbStatusChecker;-><init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbStateChangedCallback;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mWbResultChecker:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    .line 843
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 844
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const/4 v1, 0x1

    if-eqz p0, :cond_1

    new-array p0, v1, [Ljava/lang/String;

    const-string v3, "add wb status checker."

    aput-object v3, p0, v2

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 845
    :cond_1
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    .line 846
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method setFaceDetectionResultChecker()Z
    .locals 5

    .line 779
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 780
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFaceDetectionResultChecker:Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;

    if-eqz v1, :cond_0

    .line 781
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 784
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;

    .line 785
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceThreadHandler()Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnFaceDetectionCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;-><init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionCallback;Z)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFaceDetectionResultChecker:Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;

    .line 787
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 788
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 790
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onFaceDetectionStarted()V

    return v4

    :catchall_0
    move-exception p0

    .line 788
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method setFocusResultChecker()Z
    .locals 5

    .line 679
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 680
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFocusResultChecker:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    if-eqz v1, :cond_0

    .line 681
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 684
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceThreadHandler()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFocusCallback;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFocusCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFocusCallback-IA;)V

    invoke-direct {v1, v2, v3}, Lcom/sonymobile/cinemapro/device/FocusResultChecker;-><init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mFocusResultChecker:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    .line 687
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 688
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 689
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method setHistogramResultChecker()Z
    .locals 5

    .line 711
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 712
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mHistogramResultChecker:Lcom/sonymobile/cinemapro/device/HistogramChecker;

    if-eqz v1, :cond_0

    .line 713
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 716
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/device/HistogramChecker;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceThreadHandler()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnHistogramChangedCallback;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnHistogramChangedCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnHistogramChangedCallback-IA;)V

    .line 717
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->-$$Nest$fgetcameraId(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/device/HistogramChecker;-><init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mHistogramResultChecker:Lcom/sonymobile/cinemapro/device/HistogramChecker;

    .line 719
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 720
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 721
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public setLastVideoSavingRequest(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
    .locals 0

    .line 1404
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    return-void
.end method

.method public setNeedCheckRepeatingRequest(Z)V
    .locals 0

    .line 451
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mNeedCheckRepeatingRequest:Z

    return-void
.end method

.method setObjectTrackingResultChecker()Z
    .locals 5

    .line 744
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 745
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mObjectTrackingResultChecker:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 746
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_0

    new-array v1, v2, [Ljava/lang/String;

    const-string v3, "Object tracking is already running."

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 747
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeObjectTrackingResultChecker()Z

    .line 750
    :cond_1
    new-instance v1, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

    .line 751
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mObjectTrackingCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnObjectTrackingCallback;

    invoke-direct {v1, v3, v4}, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;-><init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingCallback;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mObjectTrackingResultChecker:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

    .line 754
    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {v3, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 755
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 757
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, v2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onObjectTrackingRunning(Z)V

    return v2

    :catchall_0
    move-exception p0

    .line 755
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method setPoseRotationResultChecker()Z
    .locals 4

    .line 809
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 810
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mPoseRotationResultChecker:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    if-eqz v1, :cond_0

    .line 811
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 814
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    .line 815
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceThreadHandler()Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnPoseRotationCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;

    invoke-direct {v1, v2, v3}, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;-><init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mPoseRotationResultChecker:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    .line 817
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 818
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 819
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method setProperExposureGapResultChecker()Z
    .locals 4

    .line 630
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 631
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mProperExposureGapResultChecker:Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;

    if-eqz v1, :cond_0

    .line 632
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 635
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;

    .line 636
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceThreadHandler()Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnProperExposureGapChangedCallback:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;

    invoke-direct {v1, v2, v3}, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;-><init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapChangedCallback;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mProperExposureGapResultChecker:Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;

    .line 638
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 639
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 640
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public setSavingRequestBuilder()V
    .locals 1

    .line 1370
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mRecorderListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;->setSavingRequestBuilder(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V

    return-void
.end method

.method public setVideoRecorder(Lcom/sonymobile/cinemapro/recorder/RecorderController;)V
    .locals 0

    .line 1378
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mVideoRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderController;

    return-void
.end method

.method setZoomChecker()Z
    .locals 4

    .line 647
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 648
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mZoomRatioChecker:Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;

    if-eqz v1, :cond_0

    .line 649
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 652
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;

    .line 653
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceThreadHandler()Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mOnZoomChangedCallBack:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnZoomChangedCallbackImpl;

    invoke-direct {v1, v2, v3}, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;-><init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ZoomRatioCallback;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mZoomRatioChecker:Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;

    .line 655
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureResultCheckerSet:Ljava/util/HashSet;

    invoke-virtual {p0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 656
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 657
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method startDeferredSurfaceTimeout(I)V
    .locals 3

    .line 441
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "start timeout. Delay time[ms] : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 442
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceThreadHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mTimeoutEvfPreparedCallback:Ljava/lang/Runnable;

    int-to-long v1, p1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method stopDeferredSurfaceTimeout()V
    .locals 1

    .line 465
    const-string v0, "stop timeout."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 466
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mDeviceThreadHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mTimeoutEvfPreparedCallback:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method updateCaptureRequestDumper(Landroid/hardware/camera2/CaptureRequest;)V
    .locals 1

    .line 554
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureRequestDumper:Lcom/sonymobile/cinemapro/device/CaptureRequestDumper;

    if-eqz v0, :cond_0

    .line 555
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestDumper;->update(Landroid/hardware/camera2/CaptureRequest;)V

    .line 556
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->mCaptureRequestDumper:Lcom/sonymobile/cinemapro/device/CaptureRequestDumper;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CaptureRequestDumper;->dump()V

    :cond_0
    return-void
.end method

.method validateParameter(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V
    .locals 1

    .line 587
    :try_start_0
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraParameterValidator;->canValidation()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 590
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->getCameraDeviceId()Ljava/lang/String;

    move-result-object p0

    .line 589
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameterValidator;->validate(Ljava/lang/String;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 594
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-nez p1, :cond_1

    .line 597
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Fail to valid camera parameter. : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void

    .line 595
    :cond_1
    throw p0
.end method
