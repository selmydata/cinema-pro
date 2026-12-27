.class public Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CaptureResultCallbackImpl;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OnPreviewStartedListener;,
        Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;
    }
.end annotation


# static fields
.field private static final TIMEOUT_WAIT_FOR_CAMERA_CLOSED:J = 0x1388L

.field private static final sCameraSessionInfoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;",
            "Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mActivityIsInForeground:Z

.field private mApplicationContext:Landroid/content/Context;

.field private mCallback:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

.field private mCallbackForCaptureRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

.field private mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

.field private mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

.field private mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

.field private mCloseCameraLatchSet:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;",
            "Ljava/util/concurrent/CountDownLatch;",
            ">;"
        }
    .end annotation
.end field

.field private mDeviceStateMachineManager:Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;

.field private mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

.field private mExternalNotificationHandler:Landroid/os/Handler;

.field private mIsFaceDetectionRunning:Z

.field private mIsFpsLimitationEnabled:Z

.field private mIsInShutdownNow:Z

.field private mIsObjectTrackingRunning:Z

.field private mIsRecording:Ljava/lang/Boolean;

.field private mLastProperExposureGapResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

.field private final mOnPreviewStartedListenerLock:Ljava/lang/Object;

.field private final mOnPreviewStartedListenerSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OnPreviewStartedListener;",
            ">;"
        }
    .end annotation
.end field

.field private mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

.field private mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

.field private mRecordingTime:J

.field private mSurfaceCapture:Lcom/sonymobile/cinemapro/device/SurfaceCapture;

.field private mUiThreadHandler:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActivityIsInForeground(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mActivityIsInForeground:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCallback:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCallbackForCaptureRequest(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCallbackForCaptureRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCameraActionSound(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraActionSound;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCameraSessionId(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCaptureRequestHolder(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCloseCameraLatchSet(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Landroid/util/Pair;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCloseCameraLatchSet:Landroid/util/Pair;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceStateMachineManager(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineManager:Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceStateMachineSet(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmExternalNotificationHandler(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mExternalNotificationHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnPreviewStartedListenerLock(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mOnPreviewStartedListenerLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnPreviewStartedListenerSet(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mOnPreviewStartedListenerSet:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUiThreadHandler(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mUiThreadHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsFaceDetectionRunning(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsFaceDetectionRunning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsObjectTrackingRunning(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsObjectTrackingRunning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsRecording(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Ljava/lang/Boolean;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsRecording:Ljava/lang/Boolean;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastProperExposureGapResult(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mLastProperExposureGapResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRecordingTime(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;J)V
    .locals 0

    iput-wide p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mRecordingTime:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateCameraActionSound(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->createCameraActionSound()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monPreviewThumbnailCreated(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->onPreviewThumbnailCreated(Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreleaseCameraActionSound(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->releaseCameraActionSound()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRepeatingRequestForStopRecording(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setRepeatingRequestForStopRecording()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsCameraSessionInfoMap()Ljava/util/Map;
    .locals 1

    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->sCameraSessionInfoMap:Ljava/util/Map;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 483
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->sCameraSessionInfoMap:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 528
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mUiThreadHandler:Landroid/os/Handler;

    .line 119
    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    const/4 v0, 0x0

    .line 128
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCloseCameraLatchSet:Landroid/util/Pair;

    const/4 v1, 0x0

    .line 130
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsObjectTrackingRunning:Z

    .line 132
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsFaceDetectionRunning:Z

    .line 138
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mOnPreviewStartedListenerSet:Ljava/util/Set;

    .line 139
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mOnPreviewStartedListenerLock:Ljava/lang/Object;

    const-wide/16 v2, 0x0

    .line 145
    iput-wide v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mRecordingTime:J

    .line 148
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsRecording:Ljava/lang/Boolean;

    .line 150
    new-instance v2, Lcom/sonymobile/cinemapro/device/SurfaceCapture;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/device/SurfaceCapture;-><init>()V

    iput-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mSurfaceCapture:Lcom/sonymobile/cinemapro/device/SurfaceCapture;

    .line 164
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsFpsLimitationEnabled:Z

    const/4 v2, 0x1

    .line 173
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mActivityIsInForeground:Z

    .line 175
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsInShutdownNow:Z

    .line 230
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 529
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mApplicationContext:Landroid/content/Context;

    .line 532
    new-instance p1, Landroid/os/HandlerThread;

    const-string v1, "CameraAccess"

    const/16 v2, 0xa

    invoke-direct {p1, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 534
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 535
    new-instance p1, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mApplicationContext:Landroid/content/Context;

    new-instance v2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V

    new-instance v3, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;

    invoke-direct {v3, p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback-IA;)V

    invoke-direct {p1, v1, v2, v3}, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineManager:Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;

    .line 539
    new-instance p1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    .line 541
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mSurfaceCapture:Lcom/sonymobile/cinemapro/device/SurfaceCapture;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->initialize()V

    return-void
.end method

.method private applyAeMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 3

    .line 1738
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getAeMode()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$AeMode;->getApi2Value(Ljava/lang/String;)I

    move-result p1

    .line 1740
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    if-nez p1, :cond_0

    .line 1742
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x0

    .line 1743
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1742
    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 1745
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1748
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applyAeRegionMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1753
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getAeRegionMode()Ljava/lang/String;

    move-result-object p1

    .line 1752
    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$AeRegionMode;->getApi2Value(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 1755
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object p1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_AE_REGION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 1756
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1755
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 1758
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object p1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_AE_REGION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x3

    .line 1759
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1758
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private applyAperture(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1868
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->LENS_APERTURE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getAperture()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applyAwbColorCompensation(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 5

    .line 1715
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1716
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getAwbColorCompensationAb()F

    move-result v0

    .line 1717
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getAwbColorCompensationGm()F

    move-result v1

    .line 1719
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getWhiteBalance()Ljava/lang/String;

    move-result-object v3

    .line 1718
    invoke-static {v3}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$AwbMode;->isWhiteBalanceCustomParameter(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1720
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getAwbColorCompensationCustomGm()F

    move-result v3

    sub-float/2addr v1, v3

    .line 1722
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isAwbAbGmCompensationFloatSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1723
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object p1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_AB_GM:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v0, v3, v4

    aput v1, v3, v2

    invoke-virtual {p0, p1, v3}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 1726
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isAwbAbCompensationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1727
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v3, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_AB:Landroid/hardware/camera2/CaptureRequest$Key;

    float-to-int v0, v0

    .line 1728
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1727
    invoke-virtual {v2, v3, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1730
    :cond_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isAwbGmCompensationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1731
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object p1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_GM:Landroid/hardware/camera2/CaptureRequest$Key;

    float-to-int v0, v1

    .line 1732
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1731
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private applyAwbLock(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1997
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getAwbLock()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applyDistortionCorrection(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 2090
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isDistortionCorrectionSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2091
    const-string v0, "fast"

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setDistortionCorrection(Ljava/lang/String;)V

    .line 2093
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getDistortionCorrection()Ljava/lang/String;

    move-result-object p1

    .line 2092
    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$DistortionCorrection;->getApi2Value(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2095
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->DISTORTION_CORRECTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private applyExposureTimeLimit(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 3

    .line 1784
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_EXPOSURE_TIME_LIMIT:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 1786
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getExposureTimeLimit()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 1784
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applyFocalLength(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1960
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSonyFocalLengthSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1961
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 1962
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocalLength()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    .line 1961
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 1963
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isAndroidFocalLengthSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1964
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 1965
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocalLength()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    .line 1964
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private applyFocusMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 14

    .line 1791
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusMode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$FocusMode;->getApi2Value(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1794
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusArea()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$FocusArea;->getApi2Value(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1797
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusRectangles()Ljava/util/List;

    move-result-object v2

    .line 1798
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    .line 1799
    new-array v4, v3, [Landroid/hardware/camera2/params/MeteringRectangle;

    .line 1800
    sget-boolean v5, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "setFocusRectangles() : rectangles = "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/CamLog;->v([Ljava/lang/String;)V

    :cond_0
    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x1

    if-ge v5, v3, :cond_5

    .line 1802
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Rect;

    .line 1803
    sget-boolean v8, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v8, :cond_1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "setFocusRectangles() : area.rect = "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sonymobile/cinemapro/common/util/CamLog;->v([Ljava/lang/String;)V

    .line 1804
    :cond_1
    invoke-virtual {v7}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1805
    new-instance v7, Landroid/hardware/camera2/params/MeteringRectangle;

    .line 1806
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v8

    invoke-static {v8}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getActiveArraySize(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/graphics/Rect;

    move-result-object v8

    invoke-direct {v7, v8, v6}, Landroid/hardware/camera2/params/MeteringRectangle;-><init>(Landroid/graphics/Rect;I)V

    aput-object v7, v4, v5

    goto/16 :goto_1

    .line 1809
    :cond_2
    const-string v7, "auto"

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusMode()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1810
    new-instance v7, Landroid/hardware/camera2/params/MeteringRectangle;

    new-instance v8, Landroid/graphics/Rect;

    .line 1812
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Rect;

    invoke-virtual {v9}, Landroid/graphics/Rect;->centerX()I

    move-result v9

    .line 1813
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Rect;

    invoke-virtual {v10}, Landroid/graphics/Rect;->centerY()I

    move-result v10

    .line 1814
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/Rect;

    invoke-virtual {v11}, Landroid/graphics/Rect;->centerX()I

    move-result v11

    add-int/2addr v11, v6

    .line 1815
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/Rect;

    invoke-virtual {v12}, Landroid/graphics/Rect;->centerY()I

    move-result v12

    add-int/2addr v12, v6

    invoke-direct {v8, v9, v10, v11, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v7, v8, v6}, Landroid/hardware/camera2/params/MeteringRectangle;-><init>(Landroid/graphics/Rect;I)V

    aput-object v7, v4, v5

    goto :goto_1

    .line 1819
    :cond_3
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Rect;->right:I

    div-int/lit8 v7, v7, 0x6

    div-int/lit8 v7, v7, 0x2

    .line 1821
    new-instance v8, Landroid/hardware/camera2/params/MeteringRectangle;

    new-instance v9, Landroid/graphics/Rect;

    .line 1823
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Rect;

    invoke-virtual {v10}, Landroid/graphics/Rect;->centerX()I

    move-result v10

    sub-int/2addr v10, v7

    .line 1824
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/Rect;

    invoke-virtual {v11}, Landroid/graphics/Rect;->centerY()I

    move-result v11

    sub-int/2addr v11, v7

    .line 1825
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/Rect;

    invoke-virtual {v12}, Landroid/graphics/Rect;->centerX()I

    move-result v12

    add-int/2addr v12, v7

    .line 1826
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/Rect;

    invoke-virtual {v13}, Landroid/graphics/Rect;->centerY()I

    move-result v13

    add-int/2addr v13, v7

    invoke-direct {v9, v10, v11, v12, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v8, v9, v6}, Landroid/hardware/camera2/params/MeteringRectangle;-><init>(Landroid/graphics/Rect;I)V

    aput-object v8, v4, v5

    .line 1832
    :goto_1
    sget-boolean v6, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v6, :cond_4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "setFocusRectangles() : rectangle = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v7, v4, v5

    .line 1833
    invoke-virtual {v7}, Landroid/hardware/camera2/params/MeteringRectangle;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    .line 1832
    invoke-static {v6}, Lcom/sonymobile/cinemapro/common/util/CamLog;->v([Ljava/lang/String;)V

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 1836
    :cond_5
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1837
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v2, v3, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1838
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusRange()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1839
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_AF_REGION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1841
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, p1, v4}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applyFps(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 7

    .line 1947
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 1948
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewFpsRange()Landroid/util/Range;

    move-result-object v3

    .line 1949
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v4

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v5

    iget-object v6, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsRecording:Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    .line 1948
    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFpsRange(Landroid/util/Range;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Z)Landroid/util/Range;

    move-result-object v2

    .line 1947
    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1955
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->SENSOR_FRAME_DURATION:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v2, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 1956
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFrameDuration()J

    move-result-wide v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsRecording:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v2, v3, v4, p0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFrameDuration(JZ)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    .line 1955
    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applyHistogramMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1856
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHistogramSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1860
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getHistogram()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$Histogram;->getApi2Value(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1862
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_HISTOGRAM_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private applyHybridZoom(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1909
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHybridZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1914
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getHybridZoom()Ljava/lang/String;

    move-result-object p1

    .line 1913
    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$HybridZoomMode;->getApi2Value(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1916
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_HYBRID_ZOOM_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private applyIso(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 2

    .line 1846
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getIso()I

    move-result v0

    if-gtz v0, :cond_0

    .line 1848
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    const-string v1, "auto"

    .line 1849
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getHybridZoom()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 1848
    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedIsoRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Ljava/lang/Boolean;)Landroid/util/Range;

    move-result-object p1

    .line 1850
    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1852
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applyLook(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 2082
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getLook()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$Look;->getApi2Value(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2084
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_CINEMA_PROFILE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private applyMfHdrMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1872
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isMultiFrameHdrModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1874
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getMfHdrMode()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->getValue()Ljava/lang/String;

    move-result-object p1

    .line 1873
    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->getApi2Value(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 1875
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_VIDEO_MULTI_FRAME_HDR_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private applyOpticalStabilization(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 2070
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getOpticalStabilizationMode()Ljava/lang/String;

    move-result-object p1

    const-string v0, "on"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 2071
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2073
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 2077
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private applyParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Z
    .locals 2

    .line 1669
    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 1670
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->isCloseCameraTaskRequested()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1675
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getParameters()Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p1

    if-nez p1, :cond_1

    .line 1677
    const-string p0, "Parameters not ready."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return v0

    .line 1681
    :cond_1
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyFocusMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1682
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyHybridZoom(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1683
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyIso(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1684
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1685
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyAeMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1686
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyAeRegionMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1687
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyExposureTimeLimit(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1688
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyWhiteBalance(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1689
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyAwbLock(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1690
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyAwbColorCompensation(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1691
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyFps(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1692
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyFocalLength(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1693
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyLook(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1695
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyPowerSaveMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1697
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyZoom(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1698
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applySavingRequest(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1700
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyUseCase(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1701
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyVagueControlMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1702
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyVideoStabilizationMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1703
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyOpticalStabilization(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1704
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyHistogramMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1705
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyAperture(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1706
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyMfHdrMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1707
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyDistortionCorrection(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1708
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyVideoSensitivitySmoothingMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1709
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyPeakingMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1711
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->needCreatePreviewSession()Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method private applyPeakingMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 2

    .line 1894
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPeakingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1899
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPeaking()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPeakingColor()Ljava/lang/String;

    move-result-object p1

    .line 1898
    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$PeakingMode;->getApi2Value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1901
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_PEAKING_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1903
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object p1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_PEAKING_LEVEL:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v0, 0x1

    .line 1904
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1903
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private applyPowerSaveMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1768
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPowerMode()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$PowerSaveMode;->getApi2Value(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 1769
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_POWER_SAVE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applySavingRequest(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 2011
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->JPEG_ORIENTATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getRotation()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applyShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 4

    .line 2015
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getShutterSpeed()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_2

    .line 2018
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-lez v2, :cond_0

    .line 2019
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J

    move-result-wide v0

    goto :goto_0

    .line 2020
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J

    move-result-wide v2

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 2021
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J

    move-result-wide v0

    .line 2024
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method private applyUseCase(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 2029
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isUsecaseAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2030
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getUsecase()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$Usecase;->getApi2Value(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2032
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_USECASE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private applyVagueControlMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 2039
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isVagueControlModeAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2041
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVagueControlMode()Ljava/lang/String;

    move-result-object p1

    .line 2040
    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VagueControlMode;->getApi2Value(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 2043
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_VAGUE_CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private applyVideoSensitivitySmoothingMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1881
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isVideoSensitivitySmoothingModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1882
    const-string v0, "on"

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setVideoSensitivitySmoothingMode(Ljava/lang/String;)V

    .line 1885
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSensitivitySmoothingMode()Ljava/lang/String;

    move-result-object p1

    .line 1884
    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$SensitivitySmoothingMode;->getApi2Value(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1887
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_VIDEO_SENSITIVITY_SMOOTHING_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private applyVideoStabilizationMode(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 3

    .line 2050
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isVideoStabilizationModeAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2052
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoStabilizationMode()Ljava/lang/String;

    move-result-object v0

    .line 2051
    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoStabilizationMode;->getVanillaValue(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    .line 2054
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoStabilizationMode()Ljava/lang/String;

    move-result-object p1

    .line 2053
    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoStabilizationMode;->getVendorValue(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz v0, :cond_0

    .line 2057
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v2, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 2061
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_VIDEO_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private applyWhiteBalance(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 4

    .line 1970
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getWhiteBalance()Ljava/lang/String;

    move-result-object v0

    .line 1971
    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$AwbMode;->isWhiteBalanceCustomParameter(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    .line 1973
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v1, :cond_0

    .line 1972
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1974
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_WB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1976
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_COLOR_CORRECTION_WB_RATIO:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 1977
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getWhiteBalanceRatio()[I

    move-result-object p1

    .line 1976
    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 1978
    :cond_0
    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$AwbMode;->isWhiteBalanceTemperatureParameter(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1980
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isWbTemperatureSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 1983
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_WB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x2

    .line 1984
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1983
    invoke-virtual {v0, v1, v3}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1985
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_COLOR_CORRECTION_WB_TEMPERATURE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 1986
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getWbTemperature()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    .line 1985
    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 1988
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_WB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x0

    .line 1989
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 1988
    invoke-virtual {v0, v1, v3}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1990
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 1991
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getWhiteBalance()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$AwbMode;->getApi2Value(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 1990
    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 1993
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object p1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, p1, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private applyZoom(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 1764
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getZoomRatio()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private commit(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Z
    .locals 2

    .line 1520
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1521
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Z

    move-result v0

    .line 1522
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->updateCaptureRequestHolder()V

    if-eqz v0, :cond_1

    .line 1525
    invoke-direct {p0, p1, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->triggerRestartPreview(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Z)V

    .line 1526
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->createPreviewSession(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 1527
    const-string p0, "commit: preview trigger was fired."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    const/4 p0, 0x1

    move v1, p0

    goto :goto_0

    .line 1532
    :cond_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    :cond_1
    :goto_0
    return v1
.end method

.method private declared-synchronized commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 4

    monitor-enter p0

    .line 1593
    :try_start_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 1595
    new-array p1, v2, [Ljava/lang/String;

    const-string v0, "Cannot get Parameters."

    aput-object v0, p1, v1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1596
    monitor-exit p0

    return-void

    .line 1599
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->needApply()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1600
    new-array p1, v2, [Ljava/lang/String;

    const-string v0, "Parameters already applied."

    aput-object v0, p1, v1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1601
    monitor-exit p0

    return-void

    .line 1604
    :cond_1
    :try_start_2
    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    if-eqz v3, :cond_5

    .line 1605
    invoke-static {v3}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    move-result-object v3

    if-nez v3, :cond_3

    .line 1608
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_2

    new-array p1, v2, [Ljava/lang/String;

    const-string v0, "Camera was already closed"

    aput-object v0, p1, v1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1609
    :cond_2
    monitor-exit p0

    return-void

    .line 1610
    :cond_3
    :try_start_3
    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v3

    if-nez v3, :cond_5

    .line 1611
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_4

    new-array p1, v2, [Ljava/lang/String;

    const-string v0, "DeviceSateMachine was already closed, or not opened yet."

    aput-object v0, p1, v1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1612
    :cond_4
    monitor-exit p0

    return-void

    .line 1616
    :cond_5
    :try_start_4
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->applyParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Z

    .line 1617
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->updateCaptureRequestHolder()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1620
    :try_start_5
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->updateRepeatingRequest()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1622
    :try_start_6
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->applied()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1624
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 1622
    :try_start_7
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->applied()V

    .line 1623
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private createCameraActionSound()V
    .locals 2

    .line 732
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    if-nez v0, :cond_0

    .line 733
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraActionSound;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mApplicationContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraActionSound;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    .line 734
    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraActionSound;->load(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)V

    .line 735
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->START_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraActionSound;->load(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)V

    .line 736
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->STOP_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraActionSound;->load(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)V

    .line 737
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK_FIRST_HALF:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraActionSound;->load(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)V

    .line 738
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK_SECOND_HALF:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraActionSound;->load(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)V

    :cond_0
    return-void
.end method

.method private createPreviewSession(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Z
    .locals 4

    .line 1633
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    if-eqz v0, :cond_2

    .line 1634
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1635
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_CREATE_SESSION:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    const/4 v0, 0x0

    .line 1639
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 1640
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 1642
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->createPreviewSessionRequestDone()V

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private createSessionId(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 1

    .line 569
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 571
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    invoke-direct {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;-><init>(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    .line 572
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->addOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;)V

    return-void
.end method

.method private createSessionRequest(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraParameters;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;
    .locals 1

    const/4 p0, 0x0

    if-nez p2, :cond_0

    return-object p0

    .line 1583
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    invoke-direct {v0, p1, p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest-IA;)V

    .line 1584
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    if-ne p0, p1, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;->-$$Nest$mneedVideoHdr(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Z)V

    return-object v0
.end method

.method private getApplicationContext()Landroid/content/Context;
    .locals 0

    .line 105
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mApplicationContext:Landroid/content/Context;

    return-object p0
.end method

.method private getMfHdrMode(Lcom/sonymobile/cinemapro/device/CameraParameters;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;
    .locals 3

    .line 3201
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 3202
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewFpsRange()Landroid/util/Range;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-string v2, "auto"

    .line 3203
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getHybridZoom()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 3201
    invoke-static {p0, v0, v1, p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isMultiFrameHdrModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;IZ)Z

    move-result p0

    if-nez p0, :cond_0

    .line 3204
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    return-object p0

    :cond_0
    return-object p2
.end method

.method private getOpticalStabilizationMode(Lcom/sonymobile/cinemapro/device/CameraParameters;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)Ljava/lang/String;
    .locals 0

    .line 3153
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalStabilizationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    const-string p1, "off"

    if-nez p0, :cond_0

    return-object p1

    .line 3157
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    if-ne p2, p0, :cond_1

    .line 3158
    const-string p0, "on"

    return-object p0

    :cond_1
    return-object p1
.end method

.method private getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;
    .locals 0

    .line 636
    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 638
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getParameters()Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private getVideoStabilizationMode(Lcom/sonymobile/cinemapro/device/CameraParameters;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)Ljava/lang/String;
    .locals 9

    .line 3166
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isVideoStabilizationModeAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    const-string v1, "off"

    if-nez v0, :cond_0

    return-object v1

    .line 3171
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalStabilizationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3172
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOisEisSyncSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 3176
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v3

    .line 3177
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v5

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v6

    .line 3178
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewFpsRange()Landroid/util/Range;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getMfHdrMode()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object v8

    move-object v2, p0

    move-object v4, p2

    .line 3176
    invoke-direct/range {v2 .. v8}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getVideoStabilizerDeviceValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getVideoStabilizerDeviceValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Ljava/lang/String;
    .locals 0

    .line 3185
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    if-ne p2, p0, :cond_1

    .line 3186
    invoke-static {p1, p3, p4, p5, p6}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isIntelligentActiveSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 3188
    const-string p0, "intelligent_active"

    goto :goto_0

    .line 3189
    :cond_0
    invoke-static {p1, p3, p4, p5, p6}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSteadyShotSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 3191
    const-string p0, "on"

    goto :goto_0

    .line 3195
    :cond_1
    const-string p0, "off"

    :goto_0
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "getVideoStabilizerDeviceValue() videoStabilizer: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " deviceValue: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-object p0
.end method

.method private isCameraAvailable()Z
    .locals 1

    .line 487
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 488
    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 489
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->isCloseCameraTaskRequested()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method private needToUpdateSurface(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)Z
    .locals 1

    .line 984
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    const/4 v0, 0x1

    if-nez p0, :cond_0

    .line 985
    const-string p0, "RecordingProfile is initialized"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return v0

    .line 989
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->compare(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 993
    :cond_1
    const-string p0, "RecordingProfile is updated"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return v0
.end method

.method private onPreviewThumbnailCreated(Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V
    .locals 0

    .line 2527
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCallbackForCaptureRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    if-eqz p0, :cond_0

    .line 2528
    invoke-interface {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;->onTakePictureDone(Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V

    :cond_0
    return-void
.end method

.method private playCameraActionSound(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;Z)V
    .locals 0

    .line 200
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 201
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/CameraActionSound;->play(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;Z)V

    :cond_0
    return-void
.end method

.method private releaseCameraActionSound()V
    .locals 1

    .line 743
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    if-eqz v0, :cond_0

    .line 744
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraActionSound;->release()V

    const/4 v0, 0x0

    .line 745
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraActionSound:Lcom/sonymobile/cinemapro/device/CameraActionSound;

    :cond_0
    return-void
.end method

.method private setFaceDetection()V
    .locals 1

    .line 2183
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 2185
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    .line 2186
    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2190
    :cond_1
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    return-void
.end method

.method private setFaceDetectionAndCommit(Z)V
    .locals 2

    .line 2198
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked on:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2199
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFaceDetection()V

    .line 2200
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    return-void
.end method

.method private setFocusRect(Landroid/graphics/Rect;)V
    .locals 4

    .line 1154
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1156
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1160
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxNumFocusAreas(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_3

    .line 1161
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "Focus area change is not supported, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void

    .line 1166
    :cond_3
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked rect:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1168
    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    const-string v2, "user"

    if-eqz v1, :cond_6

    .line 1169
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusArea()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1170
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getActiveArraySize(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/graphics/Rect;

    move-result-object p0

    .line 1171
    invoke-virtual {p0}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    .line 1172
    invoke-virtual {p0}, Landroid/graphics/Rect;->centerY()I

    move-result p0

    add-int/lit8 v2, v1, 0x1

    add-int/lit8 v3, p0, 0x1

    .line 1173
    invoke-virtual {p1, v1, p0, v2, v3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 1175
    :cond_5
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    goto :goto_0

    .line 1178
    :cond_6
    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusArea(Ljava/lang/String;)V

    .line 1181
    :goto_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 1182
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1183
    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusRectangles(Ljava/util/List;)V

    return-void
.end method

.method private setPreviewFpsRange([I)V
    .locals 4

    .line 1286
    array-length v0, p1

    if-lez v0, :cond_3

    .line 1287
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 1289
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1293
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "invoked min:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v3, p1, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " max:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v3, p1, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1297
    :cond_2
    aget v0, p1, v2

    aget p1, p1, v1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setPreviewFpsRange(II)V

    goto :goto_0

    .line 1300
    :cond_3
    const-string p0, "Ilegal fps range is specified."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private setPreviewSize(Landroid/graphics/Rect;)V
    .locals 3

    .line 1222
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1224
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1227
    :cond_1
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked value:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1229
    :cond_2
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->triggerRestartPreview(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Z)V

    .line 1230
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setPreviewSize(Landroid/graphics/Rect;)V

    .line 1231
    invoke-static {}, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->getInstance()Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;

    move-result-object p0

    .line 1232
    invoke-virtual {p0, p1}, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->getRectAccordingToLayoutOrientation(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p0

    .line 1233
    invoke-static {}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->getInstance()Lcom/sonyericsson/cameracommon/utility/PositionConverter;

    move-result-object p1

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    invoke-virtual {p1, v0, p0}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->setPreviewSize(II)V

    return-void
.end method

.method private setRepeatingRequestForStopRecording()V
    .locals 2

    .line 2521
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2522
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_START_PREVIEW:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private stopFaceDetection(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 1

    .line 2479
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p1

    if-nez p1, :cond_1

    .line 2481
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2484
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isFaceDetectionRunning()Z

    move-result p1

    if-nez p1, :cond_3

    .line 2485
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "Face detection is not running."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void

    .line 2490
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 2491
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_STOP_FACE_DETECTION:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v0, 0x1

    .line 2492
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 2491
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_4
    return-void
.end method

.method private stopPreview(Ljava/lang/Object;)V
    .locals 1

    .line 847
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 852
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 854
    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_STOP_PREVIEW:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private triggerRestartPreview(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Z)V
    .locals 1

    .line 1553
    const-string v0, "triggerRestartPreview()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1555
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 1561
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->forceRequestCreatePreviewSession()V

    .line 1564
    :cond_1
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    if-nez p2, :cond_2

    .line 1565
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->createSessionRequest(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraParameters;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 1568
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    if-ne p1, p2, :cond_3

    const/4 p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;->-$$Nest$mneedVideoHdr(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Z)V

    return-void
.end method

.method private updateCaptureRequestHolder()V
    .locals 1

    .line 1538
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1539
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->updateCaptureRequestHolder(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V

    :cond_0
    return-void
.end method

.method private updateRepeatingRequest()V
    .locals 2

    .line 1654
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1655
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_UPDATE_REQUEST:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public changeZoomRatio([FZ)V
    .locals 1

    .line 2509
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2510
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_CHANGE_ZOOM_RATIO:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    .line 2513
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 2510
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public closeCamera()V
    .locals 1

    .line 725
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 726
    const-string v0, "invoke"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 727
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->closeCamera(Z)V

    :cond_0
    return-void
.end method

.method public closeCamera(Z)V
    .locals 4

    .line 670
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    move-result-object v0

    if-nez v0, :cond_1

    .line 672
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    .line 676
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mLastProperExposureGapResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

    .line 683
    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsInShutdownNow:Z

    or-int/2addr p1, v1

    .line 685
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked sync:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 687
    :cond_2
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 697
    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->CAMERA_CLOSING:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->setRequested(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;)V

    .line 698
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 699
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_CLOSE_CAMERA:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v3, 0x0

    .line 700
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 699
    invoke-virtual {v1, v2, v3}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_3
    if-eqz p1, :cond_4

    .line 706
    new-instance p1, Landroid/util/Pair;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    invoke-direct {p1, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCloseCameraLatchSet:Landroid/util/Pair;

    .line 708
    :try_start_0
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/util/concurrent/CountDownLatch;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1388

    invoke-virtual {p1, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 711
    :try_start_1
    const-string v1, "Failed to await onClosed."

    invoke-static {v1, p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 713
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCloseCameraLatchSet:Landroid/util/Pair;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 714
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCloseCameraLatchSet:Landroid/util/Pair;

    goto :goto_2

    .line 713
    :goto_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCloseCameraLatchSet:Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 714
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCloseCameraLatchSet:Landroid/util/Pair;

    .line 715
    throw p1

    :cond_4
    :goto_2
    return-void
.end method

.method public commit()V
    .locals 1

    .line 1513
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1515
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commit(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Z

    return-void
.end method

.method public disableFpsLimitation()V
    .locals 1

    .line 782
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 783
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsFpsLimitationEnabled:Z

    return-void
.end method

.method public enableFpsLimitation()V
    .locals 2

    .line 761
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 762
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_2

    .line 764
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 768
    :cond_2
    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsFpsLimitationEnabled:Z

    if-nez v1, :cond_3

    const/4 v1, 0x1

    .line 769
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsFpsLimitationEnabled:Z

    .line 772
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedPreviewFpsRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 774
    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/FpsProvider;->getFpsRangeForStillPreview(Ljava/util/List;)[I

    move-result-object v0

    .line 775
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setPreviewFpsRange([I)V

    .line 776
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    :cond_3
    return-void
.end method

.method public getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
    .locals 1

    .line 787
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 789
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getCameraInfo()Lcom/sonymobile/cinemapro/device/CameraInfo;
    .locals 0

    .line 644
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 648
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getCameraInfo()Lcom/sonymobile/cinemapro/device/CameraInfo;

    move-result-object p0

    return-object p0
.end method

.method public getLastProperExposureGapResult()Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;
    .locals 0

    .line 662
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mLastProperExposureGapResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

    return-object p0
.end method

.method public getPreviewRect(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 0

    .line 803
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getVideoPreviewSize(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method getVideoPreviewSize(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .locals 3

    .line 1930
    new-instance p0, Landroid/graphics/Rect;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_2520_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 1931
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_2520_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 1932
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, v2, v2, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1937
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedPreviewSizes(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p1

    .line 1934
    invoke-static {p2, p0, p1}, Lcom/sonyericsson/cameracommon/device/CommonPlatformDependencyResolver;->getOptimalVideoPreviewRect(Landroid/graphics/Rect;Landroid/graphics/Rect;Ljava/util/List;)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method public isCameraDisabled()Z
    .locals 1

    .line 751
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mApplicationContext:Landroid/content/Context;

    const-string v0, "device_policy"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/admin/DevicePolicyManager;

    const/4 v0, 0x0

    .line 753
    invoke-virtual {p0, v0}, Landroid/app/admin/DevicePolicyManager;->getCameraDisabled(Landroid/content/ComponentName;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 755
    const-string v0, "Use of Camera is prohibited by device policy."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->i([Ljava/lang/String;)V

    :cond_0
    return p0
.end method

.method public isFaceDetectionRunning()Z
    .locals 0

    .line 2435
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsFaceDetectionRunning:Z

    return p0
.end method

.method public isIntelligentActiveEnabled()Z
    .locals 2

    .line 1014
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1016
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CameraParameters is null, CameraSessionId:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 1019
    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoStabilizationMode()Ljava/lang/String;

    move-result-object p0

    const-string v0, "intelligent_active"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isObjectTrackingRunning()Z
    .locals 0

    .line 2431
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsObjectTrackingRunning:Z

    return p0
.end method

.method public notifyObjectTracked(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;)V
    .locals 1

    .line 2418
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_ON_OBJECT_TRACKED:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public notifyObjectTrackingLost()V
    .locals 2

    .line 2426
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_ON_OBJECT_TRACKING_LOST:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public declared-synchronized openCamera()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;
    .locals 8

    const-string v0, "invoked cameraId:"

    monitor-enter p0

    .line 606
    :try_start_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    new-array v1, v3, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 608
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->CAMERA_OPENING:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->setRequested(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;)V

    .line 611
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineManager:Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 612
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v4

    new-instance v5, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    const/4 v6, 0x0

    invoke-direct {v5, p0, v6}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl-IA;)V

    .line 611
    invoke-virtual {v0, v1, v4, v5}, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->createDeviceStateMachine(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    .line 615
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-virtual {v1, v4, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->put(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)V

    .line 618
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v1

    .line 619
    iget-object v4, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v4, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->createSessionRequest(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraParameters;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    move-result-object v4

    .line 620
    iget-object v5, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    .line 624
    sget-object v6, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_OPEN_CAMERA:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v4, v7, v2

    aput-object v5, v7, v3

    sget-object v2, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 625
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCaptureFps()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v1

    xor-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v7, v2

    .line 624
    invoke-virtual {v0, v6, v7}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 628
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public playSound(I)V
    .locals 2

    .line 188
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked type:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    goto :goto_0

    .line 194
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->START_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->playCameraActionSound(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;Z)V

    goto :goto_0

    .line 191
    :cond_2
    sget-object p1, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->playCameraActionSound(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;Z)V

    :goto_0
    return-void
.end method

.method public declared-synchronized preloadCamera(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;
    .locals 4

    const-string v0, "invoked cameraId:"

    monitor-enter p0

    .line 556
    :try_start_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isCameraAvailable()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    .line 557
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_0

    new-array p1, v3, [Ljava/lang/String;

    const-string v0, "Camera is already preloaded."

    aput-object v0, p1, v2

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 558
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 561
    :cond_1
    :try_start_1
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->createSessionId(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    .line 563
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    new-array v1, v3, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 565
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized prepareCamera(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 5

    const-string v0, "invoked cameraId:"

    monitor-enter p0

    .line 582
    :try_start_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    new-array v1, v3, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 584
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraParameterValidator;->loadCheckList(Landroid/content/Context;)V

    .line 586
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isCameraDisabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 587
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_1

    new-array p1, v3, [Ljava/lang/String;

    const-string v0, "Camera is disabled, so this request was refused."

    aput-object v0, p1, v2

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 588
    :cond_1
    monitor-exit p0

    return v2

    .line 591
    :cond_2
    :try_start_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isCameraAvailable()Z

    move-result v0

    if-nez v0, :cond_3

    .line 592
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->createSessionId(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    .line 595
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->setDefault(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 597
    monitor-exit p0

    return v3

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public prepareRecording(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;)V
    .locals 4

    .line 957
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$1;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V

    .line 963
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 964
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_PREPARE_RECORDING:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v3, 0x1

    .line 965
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {p1, v3, p2, p3, v0}, [Ljava/lang/Object;

    move-result-object p1

    .line 964
    invoke-virtual {v1, v2, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 968
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 970
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setOrientation(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    :cond_1
    return-void
.end method

.method public registerCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;Landroid/os/Handler;)V
    .locals 0

    .line 813
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCallback:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    .line 814
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCallbackForCaptureRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    .line 815
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mExternalNotificationHandler:Landroid/os/Handler;

    return-void
.end method

.method public release()V
    .locals 0

    .line 545
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mSurfaceCapture:Lcom/sonymobile/cinemapro/device/SurfaceCapture;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->release()V

    return-void
.end method

.method public removeOnPreviewStartedListener()V
    .locals 1

    .line 519
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mOnPreviewStartedListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 520
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mOnPreviewStartedListenerSet:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 521
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public requestCapture(ILcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V
    .locals 3

    .line 1056
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 1061
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->playSound(I)V

    .line 1062
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mSurfaceCapture:Lcom/sonymobile/cinemapro/device/SurfaceCapture;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewSize()Landroid/graphics/Rect;

    move-result-object v0

    new-instance v2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CaptureResultCallbackImpl;

    invoke-direct {v2, p0, p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CaptureResultCallbackImpl;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V

    invoke-virtual {v1, p1, v0, v2}, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->createThumbnail(ILandroid/graphics/Rect;Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;)V

    return-void
.end method

.method public requestStartRecording()V
    .locals 3

    .line 1001
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1002
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_START_RECORDING:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 1004
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsRecording:Ljava/lang/Boolean;

    :cond_0
    return-void
.end method

.method public resetFocusAreaAndRect(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V
    .locals 3

    .line 1136
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1138
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1141
    :cond_1
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked value:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    if-eqz p1, :cond_3

    .line 1143
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->getFocusArea()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusArea(Ljava/lang/String;)V

    .line 1145
    :cond_3
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFocusRect(Landroid/graphics/Rect;)V

    return-void
.end method

.method public resetFocusModeAndCommit()V
    .locals 3

    .line 902
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 904
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 909
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxNumFocusAreas(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_3

    .line 911
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "Focus position change is not supported, so this request is refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void

    .line 915
    :cond_3
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked current-focus-mode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusMode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 917
    :cond_4
    const-string v1, "manual"

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusMode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 920
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    .line 919
    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/device/PlatformDependencyResolver;->getDefaultFocusModeForVideo(Lcom/sonymobile/cinemapro/device/CameraParameters;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusMode(Ljava/lang/String;)V

    .line 924
    :cond_5
    const-string v1, "center"

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusArea(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 925
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusRectangles(Ljava/util/List;)V

    .line 927
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 928
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_STOP_FOCUS:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 930
    :cond_6
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    return-void
.end method

.method public setActivityForeground(Z)V
    .locals 0

    .line 2269
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mActivityIsInForeground:Z

    return-void
.end method

.method public setAwbLock(Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;)V
    .locals 1

    .line 1416
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 1418
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1421
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->getBooleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAwbLock(Z)V

    .line 1422
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->getBooleanValue()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1423
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendAwbLockEvent()V

    .line 1425
    :cond_2
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->getBooleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->updateAwbLockStatus(Z)V

    return-void
.end method

.method public setCaptureFps(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V
    .locals 3

    .line 1310
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1312
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1318
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v2

    filled-new-array {v1, v2}, [I

    move-result-object v1

    .line 1317
    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setPreviewFpsRange([I)V

    .line 1319
    sget-object v1, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFrameDuration(F)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFrameDuration(J)V

    .line 1320
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setCaptureFps(I)V

    .line 1321
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->triggerRestartPreview(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Z)V

    return-void
.end method

.method public setCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 2

    .line 2101
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2103
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_2

    .line 2105
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 2109
    :cond_2
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isHybridZoomSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2110
    const-string p1, "auto"

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setHybridZoom(Ljava/lang/String;)V

    goto :goto_0

    .line 2112
    :cond_3
    const-string p1, "off"

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setHybridZoom(Ljava/lang/String;)V

    .line 2118
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->triggerRestartPreview(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Z)V

    return-void
.end method

.method public setCustomGm(F)V
    .locals 2

    .line 1366
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 1368
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    .line 1369
    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1372
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_2

    .line 1373
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked CustomGm value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1376
    :cond_2
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAwbColorCompensationCustomGm(F)V

    return-void
.end method

.method public setFocalLength(Ljava/lang/Float;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 1334
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_2

    .line 1336
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "invoked focalLength:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 1340
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocalLength(F)V

    return-void
.end method

.method public setFocusMode(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V
    .locals 3

    .line 1117
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1119
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1122
    :cond_1
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked value:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1124
    :cond_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->getValueForVideo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusMode(Ljava/lang/String;)V

    .line 1127
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isFocusSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1128
    const-string p0, "Camera focus isn\'t supported. FocusArea is not set."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 1131
    :cond_3
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->resetFocusAreaAndRect(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V

    :goto_0
    return-void
.end method

.method public setFocusPositionAndCommit(Landroid/graphics/Rect;)V
    .locals 4

    .line 868
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 870
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 875
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxNumFocusAreas(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_3

    .line 877
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "Focus position change is not supported, so this request is refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void

    .line 882
    :cond_3
    new-instance v1, Landroid/graphics/Rect;

    invoke-static {}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->getInstance()Lcom/sonyericsson/cameracommon/utility/PositionConverter;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->convertFromViewToActiveArray(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 885
    const-string v2, "user"

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusArea(Ljava/lang/String;)V

    .line 886
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "invoked:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " -> "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 887
    invoke-virtual {v1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 886
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 889
    :cond_4
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 890
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 891
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusRectangles(Ljava/util/List;)V

    .line 893
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    .line 894
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusMode()Ljava/lang/String;

    move-result-object p1

    const-string v0, "auto"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 895
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 896
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_START_FOCUS:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public setFocusRange(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;I)V
    .locals 2

    .line 2152
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 2154
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2157
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " focus-mode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2158
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusMode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " FocusRange:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusRange()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 2157
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x0

    .line 2160
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusRectangles(Ljava/util/List;)V

    .line 2161
    const-string v0, "center"

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusArea(Ljava/lang/String;)V

    .line 2163
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne p1, v0, :cond_4

    .line 2164
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isFocusSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2165
    const-string p1, "continuous-video"

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusMode(Ljava/lang/String;)V

    goto :goto_0

    .line 2167
    :cond_3
    const-string p1, "fixed"

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusMode(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 2172
    :cond_4
    const-string v0, "manual"

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusMode(Ljava/lang/String;)V

    .line 2173
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->DEFAULT:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne v0, p1, :cond_5

    .line 2175
    sget-object p1, Lcom/sonymobile/cinemapro/device/CameraParameters;->MANUAL_FOCUS_1M:Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusRange(F)V

    goto :goto_1

    .line 2177
    :cond_5
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->calculateFocusRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I)F

    move-result p1

    .line 2178
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setFocusRange(F)V

    :goto_1
    return-void
.end method

.method public setIris(Lcom/sonymobile/cinemapro/configuration/parameters/Iris;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 1456
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 1458
    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 1462
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->getApertureValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAperture(F)V

    return-void
.end method

.method public setIsInShutdownNow(Z)V
    .locals 0

    .line 2273
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsInShutdownNow:Z

    return-void
.end method

.method public setIso(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;F)V
    .locals 4

    .line 1187
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 1189
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1193
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " shutter-speed:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1194
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getShutterSpeed()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1193
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1195
    :cond_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getIsoValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setIso(I)V

    .line 1198
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    const-string v1, "auto"

    if-ne p1, v0, :cond_3

    .line 1199
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeMode(Ljava/lang/String;)V

    goto :goto_0

    .line 1201
    :cond_3
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->getShutterSpeedInNanos(F)J

    move-result-wide p1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getShutterSpeed()J

    move-result-wide v2

    cmp-long p1, p1, v2

    if-nez p1, :cond_4

    .line 1202
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeMode(Ljava/lang/String;)V

    goto :goto_0

    .line 1206
    :cond_4
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedAeModes(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p1

    .line 1207
    const-string p2, "off"

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1208
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeMode(Ljava/lang/String;)V

    goto :goto_0

    .line 1210
    :cond_5
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeMode(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setLook(Lcom/sonymobile/cinemapro/configuration/parameters/Look;)V
    .locals 2

    .line 2209
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 2211
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2214
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2216
    :cond_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setLook(Ljava/lang/String;)V

    return-void
.end method

.method public setLowPower()V
    .locals 2

    .line 1088
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1090
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1093
    :cond_1
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    const-string v1, "invoked"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1094
    :cond_2
    const-string v1, "low"

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setPowerMode(Ljava/lang/String;)V

    .line 1095
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    return-void
.end method

.method public setMfHdrMode(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V
    .locals 3

    .line 1259
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1261
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    .line 1262
    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1265
    :cond_1
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked value:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1267
    :cond_2
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getMfHdrMode(Lcom/sonymobile/cinemapro/device/CameraParameters;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object p1

    .line 1268
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getMfHdrMode()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object v1

    if-eq p1, v1, :cond_3

    .line 1269
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setMfHdrMode(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V

    .line 1270
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->triggerRestartPreview(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Z)V

    :cond_3
    return-void
.end method

.method public setOnPreviewStartedListener(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OnPreviewStartedListener;)V
    .locals 1

    .line 510
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mOnPreviewStartedListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 511
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mOnPreviewStartedListenerSet:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 512
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public setOrientation(I)V
    .locals 2

    .line 1072
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1074
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1078
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isCameraAvailable()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1079
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "Camera is not ready yet, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void

    .line 1082
    :cond_3
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setRotation(I)V

    .line 1083
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setOrientation(Lcom/sonymobile/cinemapro/device/CameraParameters;)V

    .line 1084
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->updateRepeatingRequest()V

    return-void
.end method

.method public setOrientation(Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    .line 2007
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->JPEG_ORIENTATION:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getRotation()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method public setPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)V
    .locals 2

    .line 2225
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 2227
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2231
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPeakingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2232
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "Peaking is not supported."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void

    .line 2236
    :cond_3
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2238
    :cond_4
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setPeaking(Ljava/lang/String;)V

    return-void
.end method

.method public setPeakingColor(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V
    .locals 2

    .line 2247
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 2249
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2253
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPeakingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2254
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "Peaking is not supported."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void

    .line 2258
    :cond_3
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2260
    :cond_4
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setPeakingColor(Ljava/lang/String;)V

    return-void
.end method

.method public setPreviewSizeForVideo(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V
    .locals 2

    .line 1275
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked cameraId:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " video-size:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1276
    :cond_0
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getVideoPreviewSize(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1279
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setPreviewSize(Landroid/graphics/Rect;)V

    return-void

    .line 1281
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public setPreviewSurface(Landroid/view/Surface;)V
    .locals 3

    .line 832
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked surface:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 833
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 835
    sget-object v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_ON_EVF_PREPARED:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 838
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mSurfaceCapture:Lcom/sonymobile/cinemapro/device/SurfaceCapture;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->setSurface(Landroid/view/Surface;)V

    return-void
.end method

.method public setSelectedFacePosition(II)V
    .locals 2

    .line 1472
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked x:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " y:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1473
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_2

    .line 1475
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 1479
    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isFaceDetectionAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1481
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_CHANGE_SELECTED_FACE:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    .line 1482
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 1481
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1484
    :cond_3
    const-string p0, "Face detection is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->i([Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setShutterSpeed(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;F)V
    .locals 2

    .line 2123
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 2125
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2128
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "iso:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getIso()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2130
    :cond_2
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->getShutterSpeedInNanos(F)J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setShutterSpeed(J)V

    .line 2133
    sget-object p2, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    const-string v0, "auto"

    if-ne p1, p2, :cond_3

    .line 2134
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeMode(Ljava/lang/String;)V

    goto :goto_0

    .line 2136
    :cond_3
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getIsoValue()I

    move-result p1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getIso()I

    move-result p2

    if-ne p1, p2, :cond_4

    .line 2137
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeMode(Ljava/lang/String;)V

    goto :goto_0

    .line 2141
    :cond_4
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedAeModes(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p1

    .line 2142
    const-string p2, "off"

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2143
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeMode(Ljava/lang/String;)V

    goto :goto_0

    .line 2145
    :cond_5
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeMode(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setSpotAe(Z)V
    .locals 2

    .line 1434
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1436
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 1440
    const-string v1, "auto"

    goto :goto_0

    :cond_2
    const-string v1, "off"

    .line 1439
    :goto_0
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeMode(Ljava/lang/String;)V

    if-eqz p1, :cond_3

    .line 1442
    const-string p1, "spot"

    goto :goto_1

    :cond_3
    const-string p1, "multi"

    .line 1441
    :goto_1
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAeRegionMode(Ljava/lang/String;)V

    .line 1443
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    return-void
.end method

.method public setUltraLowPower()V
    .locals 2

    .line 1099
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1101
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1104
    :cond_1
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    const-string v1, "invoked"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1105
    :cond_2
    const-string v1, "ultra-low"

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setPowerMode(Ljava/lang/String;)V

    .line 1106
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    return-void
.end method

.method public setVideoHdr(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)V
    .locals 3

    .line 2277
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 2279
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2282
    :cond_1
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked value:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " prev:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2284
    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v1

    if-eq v1, p1, :cond_3

    .line 2285
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setVideoHdr(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)V

    .line 2286
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->triggerRestartPreview(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Z)V

    :cond_3
    return-void
.end method

.method public setVideoSize(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V
    .locals 3

    if-nez p1, :cond_0

    .line 1350
    const-string p0, "Illegal video size is specified."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 1354
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_2

    .line 1356
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 1359
    :cond_2
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked value:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " prev:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1361
    :cond_3
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setVideoSize(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V

    .line 1362
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setPreviewSizeForVideo(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V

    return-void
.end method

.method public setVideoStabilizer(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V
    .locals 4

    .line 1237
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1239
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    .line 1240
    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1244
    :cond_1
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getVideoStabilizationMode(Lcom/sonymobile/cinemapro/device/CameraParameters;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)Ljava/lang/String;

    move-result-object v1

    .line 1245
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getOpticalStabilizationMode(Lcom/sonymobile/cinemapro/device/CameraParameters;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)Ljava/lang/String;

    move-result-object p0

    .line 1246
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "invoked value:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " videoStabilizationMode:"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " opticalStabilizationMode:"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1250
    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoStabilizationMode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 1251
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setVideoStabilizationMode(Ljava/lang/String;)V

    .line 1253
    :cond_3
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getOpticalStabilizationMode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 1254
    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setOpticalStabilizationMode(Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public setWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;FF)V
    .locals 2

    .line 1394
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 1396
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    .line 1397
    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1400
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_2

    .line 1401
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked WB value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " AB Value:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " GM Value:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1405
    :cond_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setWhiteBalance(Ljava/lang/String;)V

    .line 1406
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAwbColorCompensationAb(F)V

    .line 1407
    invoke-virtual {p0, p3}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setAwbColorCompensationGm(F)V

    return-void
.end method

.method public setWhiteBalanceRatio([I)V
    .locals 1

    .line 2296
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 2298
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2301
    :cond_1
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setWhiteBalanceRatio([I)V

    return-void
.end method

.method public setWhiteBalanceTemperature(F)V
    .locals 2

    .line 1380
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 1382
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    .line 1383
    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 1386
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_2

    .line 1387
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked Temperature value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1390
    :cond_2
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setWbTemperature(F)V

    return-void
.end method

.method public setZoomRatio(Ljava/lang/Float;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 1498
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_1

    .line 1500
    const-string p0, "This session has been closed, so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 1504
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setZoomRatio(F)V

    .line 1505
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setZoomRatio(Ljava/lang/Float;)V

    return-void
.end method

.method public startFaceDetection()V
    .locals 3

    .line 2442
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2444
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_2

    .line 2446
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 2450
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isFaceDetectionRunning()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 2451
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_3

    const-string p0, "Face detection is already running."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_3
    return-void

    .line 2456
    :cond_4
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isFaceDetectionAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2457
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 2458
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_START_FACE_DETECTION:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_5
    const/4 v0, 0x1

    .line 2462
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFaceDetectionAndCommit(Z)V

    return-void
.end method

.method public startHistogramMonitoring()V
    .locals 2

    .line 2328
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 2330
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2334
    :cond_1
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHistogramSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2335
    const-string v1, "luminance"

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setHistogram(Ljava/lang/String;)V

    .line 2336
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    .line 2339
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 2340
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_START_HISTOGRAM_MONITORING:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method public startObjectTracking(Landroid/graphics/Rect;)V
    .locals 2

    .line 2372
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked position:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2374
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_2

    .line 2376
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 2380
    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isObjectTrackingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2381
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_START_OBJECT_TRACKING:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    .line 2383
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 2381
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method public startPoseRotationMonitoring()V
    .locals 2

    .line 934
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 935
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_POSE_ROTATION_START:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public startWbCustomTrigger()V
    .locals 2

    .line 2308
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2310
    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_START_WB_CUSTOM:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public startZoomMonitoring()V
    .locals 2

    .line 2497
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2498
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_START_MONITOR_ZOOM:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public stopAudioRecording()V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 183
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_STOP_AUDIO_RECORDING:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public stopFaceDetection()V
    .locals 1

    .line 2469
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2471
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopFaceDetection(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    const/4 v0, 0x0

    .line 2472
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFaceDetectionAndCommit(Z)V

    return-void
.end method

.method public stopHistogramMonitoring()V
    .locals 2

    .line 2349
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 2351
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2355
    :cond_1
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHistogramSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2356
    const-string v1, "off"

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setHistogram(Ljava/lang/String;)V

    .line 2357
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commitParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    .line 2360
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 2361
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_STOP_HISTOGRAM_MONITORING:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method public stopObjectTracking()V
    .locals 2

    .line 2391
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2393
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_2

    .line 2395
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 2401
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isObjectTrackingRunning()Z

    move-result v0

    if-nez v0, :cond_4

    .line 2402
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_3

    const-string p0, "Object tracking is not running."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_3
    return-void

    .line 2406
    :cond_4
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 2408
    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_STOP_OBJECT_TRACKING:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public stopPoseRotationMonitoring()V
    .locals 2

    .line 940
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 941
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_POSE_ROTATION_STOP:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public stopPreview()V
    .locals 1

    const/4 v0, 0x0

    .line 859
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopPreview(Ljava/lang/Object;)V

    return-void
.end method

.method public stopRecording(Z)Ljava/util/Optional;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/Optional<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1034
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCameraSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1036
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isIntelligentActiveEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 1041
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1042
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_STOP_RECORDING:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    .line 1043
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 1042
    invoke-virtual {v1, v2, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 1044
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mIsRecording:Ljava/lang/Boolean;

    .line 1046
    :cond_1
    iget-wide p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mRecordingTime:J

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method public stopWbCustomTrigger()V
    .locals 2

    .line 2318
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2320
    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_STOP_WB_CUSTOM:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public stopZoomMonitoring()V
    .locals 2

    .line 2503
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2504
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mDeviceStateMachineSet:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->get()Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_STOP_MONITOR_ZOOM:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public unregisterCallback()V
    .locals 1

    const/4 v0, 0x0

    .line 822
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mCallback:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    return-void
.end method

.method public updateRecordingProfile(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V
    .locals 1

    .line 978
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->needToUpdateSurface(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 979
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    :cond_0
    return-void
.end method
