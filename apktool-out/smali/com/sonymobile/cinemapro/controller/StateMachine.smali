.class public Lcom/sonymobile/cinemapro/controller/StateMachine;
.super Ljava/lang/Object;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$State;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$OnStateChangedListener;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$OnPreviewStartedListenerImpl;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;,
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateInitialize;
    }
.end annotation


# static fields
.field private static final RESUME_TIMEOUT:I = 0x1b58

.field private static final TAG:Ljava/lang/String; = "StateMachine"

.field private static final TERMINATE_WAIT_TIME:I = 0xfa0

.field private static final THREAD_NAME:Ljava/lang/String; = "RequestStore"

.field private static final USE_PROGRESS_ON_PHOTO_THUMBNAIL:Z = false

.field private static final USE_PROGRESS_ON_VIDEO_THUMBNAIL:Z = false


# instance fields
.field private final mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

.field private mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

.field private mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

.field private mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

.field private final mExecService:Ljava/util/concurrent/ExecutorService;

.field private mGrabState:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

.field private final mHandler:Landroid/os/Handler;

.field private mIsSavingServiceRunning:Z

.field private mIsVideoRecording:Z

.field private mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

.field private mMarkInFlag:Z

.field private final mNotifyResumeTimeoutTask:Ljava/lang/Runnable;

.field private final mOnStateChangedListenerSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sonymobile/cinemapro/controller/StateMachine$OnStateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private mOnStoreCompletedListener:Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;

.field private final mPendingTaskListForStandby:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final mPhotoSavingRequestList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;",
            ">;"
        }
    .end annotation
.end field

.field private mPreviewState:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

.field private final mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

.field private mRecordDuration:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final mSettingController:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;

.field private mStartRecordingTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;

.field private mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

.field private mStorageStateListener:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

.field private final mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

.field private mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAutoPowerOffTimer(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/AutoPowerOffTimer;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$State;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsSavingServiceRunning(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mIsSavingServiceRunning:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsVideoRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mIsVideoRecording:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastVideoSavingRequest(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMarkInFlag(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mMarkInFlag:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotifyResumeTimeoutTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mNotifyResumeTimeoutTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingTaskListForStandby(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPendingTaskListForStandby:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPhotoSavingRequestList(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPhotoSavingRequestList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRecordDuration(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/Optional;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mRecordDuration:Ljava/util/Optional;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartRecordingTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStartRecordingTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/Storage;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageStateListener(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorageStateListener:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmGrabState(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mGrabState:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsVideoRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mIsVideoRecording:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastVideoSavingRequest(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStartRecordingTask(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStartRecordingTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;

    return-void
.end method

.method static bridge synthetic -$$Nest$mchangePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchangeStateByStorageError(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeStateByStorageError(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeTo(Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchangeToVideoReadyIfPossible(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeToVideoReadyIfPossible()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckThermalWarning(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->checkThermalWarning()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreatePhotoSavingRequest(Lcom/sonymobile/cinemapro/controller/StateMachine;Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->createPhotoSavingRequest(Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcreateRecordingProfile(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->createRecordingProfile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdoHandleRecordingError(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->doHandleRecordingError()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoStartRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->doStartRecording(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoStopRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->doStopRecording(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetCurrentRecordingStopOperation(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentRecordingStopOperation()Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetCurrentStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentStorage()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misNeedRepairRequestId(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->isNeedRepairRequestId(Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misVideo(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->isVideo()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpauseAudioPlaybackForRecord(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->pauseAudioPlaybackForRecord()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprepareCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/setting/UserSettings;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->prepareCameraDeviceHandler(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/setting/UserSettings;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mremoveStartRecordingTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->removeStartRecordingTask()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrequestResizeEvf(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->requestResizeEvf(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrequestStorePicture(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->requestStorePicture(Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrequestStoreVideo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->requestStoreVideo(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetCurrentCapturingMode(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->setCurrentCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEvfSurfaceToCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cameracommon/evf/Evf;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->setEvfSurfaceToCameraDeviceHandler(Lcom/sonymobile/cameracommon/evf/Evf;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowMaxClipErrorDialog(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->showMaxClipErrorDialog(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartFastCapture(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->startFastCapture()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartSavingService(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->startSavingService()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopSavingService(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->stopSavingService()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstorePicture(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->storePicture(Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstoreSavingRequestList(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->storeSavingRequestList()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mswitchCamera(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->switchCamera()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtransitionToRecordingState(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->transitionToRecordingState()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateDateTaken(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->updateDateTaken(Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateRecordingProgress(Lcom/sonymobile/cinemapro/controller/StateMachine;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->updateRecordingProgress(J)V

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonyericsson/cameracommon/storage/Storage;Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/AutoPowerOffTimer;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/setting/UserSettings;)V
    .locals 3

    .line 591
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 175
    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    .line 180
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "RequestStore"

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mExecService:Ljava/util/concurrent/ExecutorService;

    const/4 v1, 0x0

    .line 183
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mIsVideoRecording:Z

    .line 197
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPhotoSavingRequestList:Ljava/util/List;

    .line 200
    new-instance v2, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;

    invoke-direct {v2, p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone-IA;)V

    iput-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    .line 203
    sget-object v2, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->STATE_NORMAL:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    iput-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mGrabState:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    .line 207
    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStartRecordingTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;

    .line 209
    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mRecordDuration:Ljava/util/Optional;

    .line 214
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPendingTaskListForStandby:Ljava/util/List;

    .line 216
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mIsSavingServiceRunning:Z

    .line 225
    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorageStateListener:Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    .line 298
    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$1;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStoreCompletedListener:Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;

    .line 578
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStateChangedListenerSet:Ljava/util/Set;

    .line 612
    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mSettingController:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;

    .line 1592
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$2;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mNotifyResumeTimeoutTask:Ljava/lang/Runnable;

    .line 592
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 593
    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    .line 594
    iput-object p3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    .line 595
    iput-object p4, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    .line 596
    iput-object p5, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 598
    iput-object p6, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 599
    invoke-interface {p6, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->register(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V

    return-void
.end method

.method private changeModeTo(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 2

    .line 2545
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->resetTempParameters()V

    .line 2546
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 2548
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->setCurrentCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 2549
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch-IA;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeTo(Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method private declared-synchronized changePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V
    .locals 3

    const-string v0, "Change preview state { "

    monitor-enter p0

    const/4 v1, 0x1

    .line 3282
    :try_start_0
    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPreviewState:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " } to { "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " }"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3283
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPreviewState:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3284
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private changeStateByStorageError(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)V
    .locals 3

    .line 3200
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    sget-object v0, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->CORRUPT:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    if-ne p2, v0, :cond_0

    .line 3205
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Storage corruption : type = "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", state = "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 3206
    new-instance p1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;

    invoke-direct {p1, p0, v2, v2, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZZLcom/sonymobile/cinemapro/controller/StateMachine$StateFatal-IA;)V

    new-array p2, v2, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeTo(Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    goto :goto_0

    .line 3208
    :cond_0
    sget-object p1, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->REMOVED:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    if-eq p2, p1, :cond_1

    sget-object p1, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->UNGRANTED:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    if-ne p2, p1, :cond_2

    .line 3209
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onStorageUnmounted()V

    .line 3211
    :cond_2
    new-instance p1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;

    invoke-direct {p1, p0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning-IA;)V

    new-array p2, v2, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeTo(Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private varargs declared-synchronized changeTo(Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V
    .locals 3

    const-string v0, "invoke current:"

    monitor-enter p0

    .line 2472
    :try_start_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", to:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2473
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    .line 2472
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2476
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->exit()V

    .line 2479
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    .line 2482
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStateChangedListenerSet:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/controller/StateMachine$OnStateChangedListener;

    .line 2483
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$OnStateChangedListener;->onStateChanged(Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;[Ljava/lang/Object;)V

    goto :goto_0

    .line 2487
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->entry()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2488
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private changeToVideoReadyIfPossible()V
    .locals 3

    .line 3190
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentStorage()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    .line 3191
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    invoke-interface {v1, v0}, Lcom/sonyericsson/cameracommon/storage/Storage;->getCurrentState(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    move-result-object v1

    .line 3192
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->isStorageWritable(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 3193
    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeStateByStorageError(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)V

    goto :goto_0

    .line 3195
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeTo(Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private checkSaveDestinationCanBeChange(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private checkThermalWarning()V
    .locals 2

    .line 3169
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPowerSavingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3170
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isThermalWarningReceived()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 3171
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    goto :goto_0

    .line 3172
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isThermalWarningExtraState()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3173
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_COOLING_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private checkupThermalCoolingRequest()V
    .locals 2

    .line 3179
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPowerSavingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3180
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isThermalWarningReceived()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 3181
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    goto :goto_0

    .line 3182
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isThermalWarningExtraState()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3183
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_COOLING_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private createPhotoSavingRequest(Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;
    .locals 1

    .line 2928
    new-instance v0, Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    .line 2929
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->getTakenStatusCommon()Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    move-result-object p2

    invoke-direct {v0, p2}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;-><init>(Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;)V

    .line 2930
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStoreCompletedListener:Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;->addCallback(Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)V

    .line 2931
    invoke-virtual {v0, p1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;->setImageData(Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method private createRecordingProfile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;
    .locals 5

    .line 3256
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 3257
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    .line 3258
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 3259
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 3260
    new-instance v4, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;

    invoke-direct {v4}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;-><init>()V

    .line 3261
    invoke-virtual {v4, v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->videoSize(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;

    move-result-object v0

    .line 3262
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->videoHdr(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;

    move-result-object v0

    .line 3263
    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->fps(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;

    move-result-object v0

    .line 3264
    invoke-virtual {v0, v3}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->captureFps(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    .line 3265
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isIntelligentActiveEnabled()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->intelligentActive(Z)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;

    move-result-object p0

    .line 3266
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->build()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object p0

    return-object p0
.end method

.method private createSavingRequestHolder(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;
    .locals 7

    .line 2903
    sget-object v1, Lcom/sonyericsson/cameracommon/storage/SavingTaskManager$SavedFileType;->PHOTO:Lcom/sonyericsson/cameracommon/storage/SavingTaskManager$SavedFileType;

    .line 2904
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getPreviewRect()Landroid/graphics/Rect;

    move-result-object v2

    .line 2906
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v5

    .line 2907
    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->getNewCinemaScreenGrabName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Ljava/lang/String;

    move-result-object v6

    .line 2903
    const-string v3, "image/jpeg"

    const-string v4, ".JPG"

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/controller/StateMachine;->createTakenStatusCommon(Lcom/sonyericsson/cameracommon/storage/SavingTaskManager$SavedFileType;Landroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2909
    new-instance p1, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;

    invoke-direct {p1, p0, p3}, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;-><init>(Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V

    return-object p1

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private createTakenStatusCommon(Lcom/sonyericsson/cameracommon/storage/SavingTaskManager$SavedFileType;Landroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;
    .locals 15

    .line 2876
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getOrientation()I

    move-result v3

    const/4 v0, -0x1

    if-ne v3, v0, :cond_0

    .line 2878
    const-string v0, "Orientation is unexpected value."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0

    .line 2883
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 2885
    new-instance v14, Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    .line 2889
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->width()I

    move-result v5

    .line 2890
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Rect;->height()I

    move-result v6

    const-string v12, ""

    const/4 v13, 0x1

    const/4 v4, 0x0

    move-object v0, v14

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move-object/from16 v9, p1

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    invoke-direct/range {v0 .. v13}, Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;-><init>(JILandroid/location/Location;IILjava/lang/String;Ljava/lang/String;Lcom/sonyericsson/cameracommon/storage/SavingTaskManager$SavedFileType;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v14
.end method

.method private createVideoSavingRequest(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;
    .locals 13

    .line 2937
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 2947
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p2}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->getNewCinemaClipFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Ljava/lang/String;

    move-result-object v8

    .line 2950
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getMaxVideoSize(Lcom/sonyericsson/cameracommon/storage/Storage;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/util/MaxVideoSize;

    move-result-object v1

    .line 2951
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->getMaxFileSize()J

    move-result-wide v9

    .line 2952
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->getMaxDuration()I

    move-result v1

    int-to-long v11, v1

    .line 2954
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getMime()Ljava/lang/String;

    move-result-object v5

    .line 2955
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getExtension()Ljava/lang/String;

    move-result-object v6

    .line 2957
    sget-object v3, Lcom/sonyericsson/cameracommon/storage/SavingTaskManager$SavedFileType;->VIDEO:Lcom/sonyericsson/cameracommon/storage/SavingTaskManager$SavedFileType;

    .line 2958
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v4

    .line 2959
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v7

    move-object v2, p0

    .line 2957
    invoke-direct/range {v2 .. v8}, Lcom/sonymobile/cinemapro/controller/StateMachine;->createTakenStatusCommon(Lcom/sonyericsson/cameracommon/storage/SavingTaskManager$SavedFileType;Landroid/graphics/Rect;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 2963
    :cond_0
    new-instance p2, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    new-instance v0, Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusVideo;

    invoke-direct {v0, v11, v12, v9, v10}, Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusVideo;-><init>(JJ)V

    invoke-direct {p2, p1, v0}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;-><init>(Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusVideo;)V

    .line 2968
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStoreCompletedListener:Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;

    invoke-virtual {p2, p0}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->addCallback(Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)V

    return-object p2
.end method

.method private doHandleRecordingError()V
    .locals 4

    .line 2837
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isNagaraBoard()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSagamiBoard()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2838
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentStorage()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v2, :cond_0

    .line 2839
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_SD_CARD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_0

    .line 2841
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_UNKNOWN:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 2843
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onRecordingFailed()V

    .line 2844
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning-IA;)V

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeTo(Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method private doStartRecording(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 5

    .line 2729
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->createRecordingProfile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v0

    .line 2732
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->createVideoSavingRequest(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    if-eqz v1, :cond_2

    .line 2735
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->requestStopLatch()Ljava/util/concurrent/CountDownLatch;

    move-result-object v1

    .line 2736
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->stop()V

    .line 2738
    :try_start_0
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2740
    :catch_0
    const-string v1, "Failed to await by InterruptedException."

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :goto_0
    const/4 v1, 0x0

    .line 2745
    :try_start_1
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    .line 2746
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v3

    const/16 v4, 0xa

    invoke-interface {v2, v3, v4}, Lcom/sonyericsson/cameracommon/storage/Storage;->createNotifier(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;I)Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;

    move-result-object v2

    .line 2749
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    iget-object v4, v4, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->mCommonStatus:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    iget v4, v4, Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;->orientation:I

    invoke-virtual {v3, v4}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setOrientation(I)V

    .line 2752
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 2753
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createProjectDir(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2755
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getLastClipId()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {p1, v3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->setLastClipId(I)V

    .line 2756
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 2757
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->writeProjectParams(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2758
    new-array p1, v4, [Ljava/lang/String;

    const-string v3, "Failed to write project params into project file."

    aput-object v3, p1, v1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 2762
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    invoke-virtual {p1, v3, v0, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->prepareRecording(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;)V

    .line 2763
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->requestStartRecording()V

    .line 2766
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->updateDateTaken(Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 2768
    const-string v0, "Prepare recording failed."

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2770
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isNagaraBoard()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSagamiBoard()Z

    move-result p1

    if-nez p1, :cond_1

    .line 2771
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentStorage()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, v0, :cond_1

    .line 2772
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_SD_CARD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_1

    .line 2774
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_ANOTHER_APPLICATION:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_1

    .line 2778
    :cond_2
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeToVideoReadyIfPossible()V

    :goto_1
    return-void
.end method

.method private doStopRecording(Z)V
    .locals 1

    .line 2831
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->STOP_REC:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 2832
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopRecording(Z)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mRecordDuration:Ljava/util/Optional;

    .line 2833
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->STOP_REC:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    return-void
.end method

.method private getCaptureAvailableStorageState(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    .locals 0

    .line 2696
    sget-object p0, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonyericsson$cameracommon$storage$Storage$StorageState:[I

    invoke-virtual {p2}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->ordinal()I

    move-result p2

    aget p0, p0, p2

    const/4 p2, 0x1

    if-eq p0, p2, :cond_2

    const/4 p2, 0x2

    if-eq p0, p2, :cond_0

    const/4 p2, 0x3

    if-eq p0, p2, :cond_0

    .line 2711
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_UNKNOWN:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0

    .line 2705
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, p0, :cond_1

    .line 2706
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_INTERNAL_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0

    .line 2708
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_SD_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0

    .line 2698
    :cond_2
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, p0, :cond_3

    .line 2699
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_INTERNAL_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0

    .line 2701
    :cond_3
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_SD_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0
.end method

.method private getCurrentRecordingStopOperation()Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;
    .locals 0

    .line 2823
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isAlreadyHighTemperature()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 2824
    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;->THERMAL_STOP:Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;

    return-object p0

    .line 2826
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;->USER_STOP:Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;

    return-object p0
.end method

.method private getCurrentStorage()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    .line 3242
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    return-object p0
.end method

.method private getOrientation()I
    .locals 5

    .line 2848
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSensorOrientationDegree()I

    move-result v0

    .line 2849
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraOrientation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p0

    .line 2850
    invoke-static {v0}, Lcom/sonyericsson/cameracommon/utility/RotationUtil;->getNormalizedRotation(I)I

    move-result v1

    add-int v2, p0, v1

    .line 2856
    rem-int/lit16 v2, v2, 0x168

    .line 2858
    sget-boolean v3, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v3, :cond_0

    .line 2859
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ORIENTATION:degree            :"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2860
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "ORIENTATION:cameraOrientation :"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2861
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "ORIENTATION:sensorOrientation :"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2862
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "ORIENTATION:returnOrientation :"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return v2
.end method

.method private getPreviewRect()Landroid/graphics/Rect;
    .locals 3

    .line 3104
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 3105
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    .line 3107
    invoke-static {}, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->getInstance()Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;

    move-result-object v2

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    .line 3109
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 3108
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getPreviewRect(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/sonyericsson/cameracommon/utility/LayoutOrientationResolver;->getRectAccordingToLayoutOrientation(Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method

.method private getSensorOrientation()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method private isNeedRepairRequestId(Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)Z
    .locals 0

    .line 3252
    invoke-virtual {p1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;->getRequestId()I

    move-result p0

    const/4 p1, -0x1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isStorageWritable(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z
    .locals 0

    .line 3221
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    invoke-interface {p0, p1}, Lcom/sonyericsson/cameracommon/storage/Storage;->getCurrentState(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 3222
    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->isWritable()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isVideo()Z
    .locals 1

    .line 434
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->getType()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private pauseAudioPlaybackForRecord()V
    .locals 0

    .line 3164
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->pauseAudioPlayback()V

    return-void
.end method

.method private prepareCameraDeviceHandler(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/setting/UserSettings;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;
    .locals 2

    .line 2554
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "prepareCameraDeviceHandler() capturing-mode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2555
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 2554
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2557
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->prepareCamera(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 2559
    const-string p0, "Failed to prepare camera."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 2563
    :cond_1
    invoke-interface {p2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->applyCapturingMode()V

    .line 2565
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->openCamera()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p1

    .line 2567
    iget-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$OnPreviewStartedListenerImpl;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$OnPreviewStartedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setOnPreviewStartedListener(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OnPreviewStartedListener;)V

    return-object p1
.end method

.method private removeStartRecordingTask()V
    .locals 1

    .line 2789
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStartRecordingTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private requestResizeEvf(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Z)V
    .locals 2

    .line 881
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_INITIALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    .line 882
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    if-ne v0, v1, :cond_1

    :cond_0
    if-eqz p2, :cond_1

    return-void

    .line 887
    :cond_1
    iget-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p2, p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 888
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object p2

    .line 890
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getPreviewRect(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 893
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->requestResizeEvfScope(Landroid/graphics/Rect;)V

    :cond_2
    return-void
.end method

.method private declared-synchronized requestStorePicture(Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V
    .locals 2

    monitor-enter p0

    .line 3052
    :try_start_0
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask-IA;)V

    .line 3054
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mExecService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3055
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized requestStoreVideo(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
    .locals 3

    monitor-enter p0

    if-nez p1, :cond_0

    .line 3058
    monitor-exit p0

    return-void

    .line 3061
    :cond_0
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->setDateTaken(J)V

    .line 3063
    invoke-static {p1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory;->createSavingRequest(Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;)Lcom/sonyericsson/cameracommon/storage/SavingRequest;

    move-result-object p1

    .line 3066
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    invoke-virtual {p1}, Lcom/sonyericsson/cameracommon/storage/SavingRequest;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStoreCompletedListener:Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;

    invoke-interface {v0, p1, v1, v2}, Lcom/sonyericsson/cameracommon/storage/Storage;->requestStore(Lcom/sonyericsson/cameracommon/storage/SavingRequest;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)Z

    .line 3069
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_STORE_REQUESTED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3070
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private setCurrentCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 0

    .line 3149
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getUserSetting()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->changeCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    return-void
.end method

.method private setEvfSurfaceToCameraDeviceHandler(Lcom/sonymobile/cameracommon/evf/Evf;)V
    .locals 0

    .line 3270
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-interface {p1}, Lcom/sonymobile/cameracommon/evf/Evf;->asSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setPreviewSurface(Landroid/view/Surface;)V

    return-void
.end method

.method private showMaxClipErrorDialog(Z)V
    .locals 1

    .line 3274
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 3275
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MAX_CLIP_NUMBER_REACHED_FOR_CAPTURE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    goto :goto_0

    .line 3276
    :cond_0
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MAX_CLIP_NUMBER_REACHED_FOR_RECORDING:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    .line 3277
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private startFastCapture()V
    .locals 4

    .line 2493
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getPreviewRect()Landroid/graphics/Rect;

    move-result-object v0

    .line 2494
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSurfacePreviewRect()Landroid/graphics/Rect;

    move-result-object v1

    if-nez v1, :cond_0

    .line 2496
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 2498
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 2499
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getScreenAspect()Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    move-result-object v3

    .line 2496
    invoke-static {v1, v2, v3}, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver;->getSurfaceViewRect(Landroid/content/Context;FLcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;)Landroid/graphics/Rect;

    move-result-object v1

    .line 2501
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getActiveArraySize(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/graphics/Rect;

    move-result-object p0

    .line 2503
    invoke-static {}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->getInstance()Lcom/sonyericsson/cameracommon/utility/PositionConverter;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1, v0, p0}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->init(ZLandroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    .line 2504
    invoke-static {}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->getInstance()Lcom/sonyericsson/cameracommon/utility/PositionConverter;

    move-result-object p0

    .line 2505
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    .line 2506
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 2504
    invoke-virtual {p0, v2, v1}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->setSurfaceSize(II)V

    .line 2507
    invoke-static {}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->getInstance()Lcom/sonyericsson/cameracommon/utility/PositionConverter;

    move-result-object p0

    .line 2508
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    .line 2509
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    .line 2507
    invoke-virtual {p0, v1, v0}, Lcom/sonyericsson/cameracommon/utility/PositionConverter;->setPreviewSize(II)V

    return-void
.end method

.method private startSavingService()V
    .locals 3

    .line 3292
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    if-eqz v0, :cond_0

    .line 3293
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    const-class v2, Lcom/sonymobile/cinemapro/service/SavingService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3295
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    const/4 v0, 0x1

    .line 3296
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mIsSavingServiceRunning:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 3298
    const-string v0, "start SavingService failed."

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private stopSavingService()V
    .locals 7

    .line 3304
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    if-eqz v0, :cond_1

    .line 3305
    const-string v1, "notification"

    .line 3306
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 3307
    invoke-virtual {v0}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v0

    .line 3308
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 3309
    invoke-virtual {v4}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    .line 3310
    new-instance v4, Landroid/content/Intent;

    iget-object v5, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    const-class v6, Lcom/sonymobile/cinemapro/service/SavingService;

    invoke-direct {v4, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3312
    :try_start_0
    iget-object v5, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v5, v4}, Lcom/sonymobile/cinemapro/CinemaProActivity;->stopService(Landroid/content/Intent;)Z

    .line 3313
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mIsSavingServiceRunning:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 3315
    const-string v5, "stop SavingService failed."

    invoke-static {v5, v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private storePicture(Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V
    .locals 2

    .line 2987
    invoke-static {p1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory;->createSavingRequest(Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;)Lcom/sonyericsson/cameracommon/storage/SavingRequest;

    move-result-object p1

    .line 2989
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    invoke-virtual {p1}, Lcom/sonyericsson/cameracommon/storage/SavingRequest;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStoreCompletedListener:Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;

    invoke-interface {v0, p1, v1, p0}, Lcom/sonyericsson/cameracommon/storage/Storage;->requestStore(Lcom/sonyericsson/cameracommon/storage/SavingRequest;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)Z

    return-void
.end method

.method private storeSavingRequestList()V
    .locals 5

    .line 2453
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoke mPhotoSavingRequestList.size():"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPhotoSavingRequestList:Ljava/util/List;

    .line 2454
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 2453
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2456
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPhotoSavingRequestList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2458
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPhotoSavingRequestList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    .line 2460
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "storePicture() requestId:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;->getRequestId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2461
    :cond_1
    invoke-static {v1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory;->createSavingRequest(Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;)Lcom/sonyericsson/cameracommon/storage/SavingRequest;

    move-result-object v1

    .line 2462
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    invoke-virtual {v1}, Lcom/sonyericsson/cameracommon/storage/SavingRequest;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStoreCompletedListener:Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;

    invoke-interface {v2, v1, v3, v4}, Lcom/sonyericsson/cameracommon/storage/Storage;->requestStore(Lcom/sonyericsson/cameracommon/storage/SavingRequest;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)Z

    goto :goto_0

    .line 2467
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPhotoSavingRequestList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_3
    return-void
.end method

.method private switchCamera()V
    .locals 3

    .line 2514
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 2515
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v2

    if-ne v1, v2, :cond_0

    .line 2516
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onSwitchCameraFinished()V

    return-void

    .line 2519
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    .line 2520
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    if-ne v1, v2, :cond_1

    .line 2521
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->resetTempParameters()V

    .line 2522
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 2524
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->setCurrentCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 2525
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->applyCapturingMode()V

    .line 2527
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onSwitchCameraFinished()V

    goto :goto_0

    .line 2529
    :cond_1
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->switchCamera(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    :goto_0
    return-void
.end method

.method private switchCamera(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 2

    .line 2534
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoke requestMode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2536
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->closeCamera()V

    .line 2538
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showBlackScreen()V

    .line 2539
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->PREPARE:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V

    .line 2541
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeModeTo(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    return-void
.end method

.method private transitionToRecordingState()V
    .locals 2

    .line 2783
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    if-eqz v0, :cond_0

    .line 2784
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->changeTo(Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private updateDateTaken(Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;)V
    .locals 2

    .line 2974
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;->setDateTaken(J)V

    return-void
.end method

.method private updateRecordingProgress(J)V
    .locals 1

    .line 2808
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->restartAutoPowerOffTimer()V

    .line 2810
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2815
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onRecordingProgressChanged(J)V

    return-void
.end method


# virtual methods
.method public addOnStateChangedListener(Lcom/sonymobile/cinemapro/controller/StateMachine$OnStateChangedListener;)V
    .locals 0

    .line 582
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStateChangedListenerSet:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public declared-synchronized canStopRecording()Z
    .locals 2

    monitor-enter p0

    .line 2722
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    .line 2723
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 2725
    :cond_0
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized checkGrabAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    .locals 5

    monitor-enter p0

    .line 2636
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mGrabState:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->STATE_GRABBING:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    if-ne v0, v1, :cond_0

    .line 2637
    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 2640
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentStorage()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    .line 2641
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    invoke-interface {v1, v0}, Lcom/sonyericsson/cameracommon/storage/Storage;->getCurrentState(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    move-result-object v1

    .line 2643
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2644
    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_PEAKING_ON:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 2648
    :cond_1
    :try_start_2
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/sonyericsson/cameracommon/storage/Storage;->canPushStoreRequest(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 2649
    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCaptureAvailableStorageState(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 2651
    :cond_2
    :try_start_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->isClipReachedMax(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2652
    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CLIP_MAX_GRAB:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 2655
    :cond_3
    :try_start_4
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPreviewState:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->READY:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 2656
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    .line 2655
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->isStorageWritable(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    .line 2656
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraInfo()Lcom/sonymobile/cinemapro/device/CameraInfo;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 2657
    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->AVAILABLE:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v0

    .line 2659
    :cond_4
    :try_start_5
    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURE_PREPARING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public checkRecordingAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    .locals 4

    .line 2670
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->isRecording()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2671
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0

    .line 2674
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentStorage()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    .line 2675
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    invoke-interface {v1, v0}, Lcom/sonyericsson/cameracommon/storage/Storage;->getCurrentState(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    move-result-object v1

    .line 2678
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/sonyericsson/cameracommon/storage/Storage;->canPushStoreRequest(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2679
    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCaptureAvailableStorageState(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object p0

    return-object p0

    .line 2681
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->isClipReachedMax(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2682
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CLIP_MAX_RECORD:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0

    .line 2685
    :cond_2
    monitor-enter p0

    .line 2687
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_READY:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    if-ne v0, v1, :cond_3

    .line 2688
    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->AVAILABLE:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    monitor-exit p0

    return-object v0

    .line 2690
    :cond_3
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2691
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURE_PREPARING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0

    :catchall_0
    move-exception v0

    .line 2690
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getCurrentCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
    .locals 0

    .line 3133
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized getCurrentCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    monitor-enter p0

    .line 3156
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getCurrentCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 2

    .line 3125
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getUserSetting()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3128
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getUserSetting()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-object p0

    .line 3126
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Cannot get CapturingMode from UserSettings."

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getMinRecordingFileSize()J
    .locals 2

    .line 3287
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->createRecordingProfile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object p0

    .line 3288
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getMinFileSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getUserSetting()Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    .line 575
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method public declared-synchronized isPreviewStateReady()Z
    .locals 2

    monitor-enter p0

    .line 608
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mPreviewState:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->READY:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isRecording()Z
    .locals 0

    .line 3141
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    if-eqz p0, :cond_0

    .line 3142
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->-$$Nest$misRecording(Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onRecordingStarted(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 3076
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mLastVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->updateDateTaken(Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;)V

    .line 3078
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->EVENT_ON_RECORDING_STARTED:Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendStaticEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;[Ljava/lang/Object;)V

    goto :goto_0

    .line 3081
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$3;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public onVideoRecordingDone()V
    .locals 2

    .line 2978
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 2979
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mIsVideoRecording:Z

    .line 2982
    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_VIDEO_RECORDING_DONE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public registerCameraDeviceCallback()V
    .locals 2

    .line 915
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl-IA;)V

    .line 917
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->registerCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;Landroid/os/Handler;)V

    return-void
.end method

.method public releaseContentsViewController()V
    .locals 0

    .line 438
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "invoke"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public removeOnStateChangedListener(Lcom/sonymobile/cinemapro/controller/StateMachine$OnStateChangedListener;)V
    .locals 0

    .line 586
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mOnStateChangedListenerSet:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public requestCapture(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V
    .locals 1

    .line 2601
    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->isClipReachedMax(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2602
    invoke-interface {p3}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;->onCaptureFailed()V

    return-void

    .line 2605
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->STATE_GRABBING:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mGrabState:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    .line 2607
    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->createSavingRequestHolder(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2610
    iget-object p3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getSensorOrientation()I

    move-result v0

    invoke-virtual {p3, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->requestCapture(ILcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V

    .line 2611
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createProjectDir(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    .line 2612
    invoke-virtual {p2, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->setHasScreenGrab(Z)V

    .line 2613
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mActivity:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 2614
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p2}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->writeProjectParams(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 2615
    const-string p0, "Failed to write project params into project file."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    goto :goto_0

    .line 2619
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->STATE_NORMAL:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mGrabState:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    .line 2620
    invoke-interface {p3}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;->onCaptureFailed()V

    :cond_2
    :goto_0
    return-void
.end method

.method public varargs declared-synchronized sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V
    .locals 5

    const-string v0, "invoke TransitterEvent:"

    monitor-enter p0

    .line 2245
    :try_start_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    new-array v1, v2, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", current state:"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2248
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 2418
    :pswitch_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStopZoomMonitoring([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2414
    :pswitch_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStartZoomMonitoring([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2410
    :pswitch_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStopHistogramMonitoring([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2406
    :pswitch_3
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStartHistogramMonitoring([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2402
    :pswitch_4
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStopPoseRotationMonitoring([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2398
    :pswitch_5
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStartPoseRotationMonitoring([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2394
    :pswitch_6
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStopWbCustomTrigger([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2390
    :pswitch_7
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStartWbCustomTrigger([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2386
    :pswitch_8
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handlePrepareWbCustom([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2382
    :pswitch_9
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleProjectLoadTimeout([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2378
    :pswitch_a
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnEvfFinalized([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2374
    :pswitch_b
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnStorageReadyStateChanged([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2370
    :pswitch_c
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStopRecording([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2366
    :pswitch_d
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStartRecording([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2362
    :pswitch_e
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnCameraActivated([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2358
    :pswitch_f
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnCameraDeviceClosed([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2354
    :pswitch_10
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnCameraDeviceOpened([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2350
    :pswitch_11
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleSwitchCamera([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2346
    :pswitch_12
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnRecordingError([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2342
    :pswitch_13
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleSetTouchedPosition([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2338
    :pswitch_14
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStorageMounted([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2334
    :pswitch_15
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleStorageError([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2330
    :pswitch_16
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleDialogClosed([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2326
    :pswitch_17
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleClearFocus([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2322
    :pswitch_18
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnStoreCompleted([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2318
    :pswitch_19
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnStoreRequested([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2314
    :pswitch_1a
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnVideoRecordingDone([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2310
    :pswitch_1b
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnTakePictureDone([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2306
    :pswitch_1c
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnEvfPrepared([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 2302
    :pswitch_1d
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnHeatedOverNormal([Ljava/lang/Object;)V

    goto :goto_0

    .line 2298
    :pswitch_1e
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnHeatedOverCritical([Ljava/lang/Object;)V

    goto :goto_0

    .line 2293
    :pswitch_1f
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 2294
    iget-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnReachBatteryLevelChanged([Ljava/lang/Object;)V

    goto :goto_0

    .line 2289
    :pswitch_20
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    new-array p2, v3, [Ljava/lang/Object;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnReachBatteryLow([Ljava/lang/Object;)V

    goto :goto_0

    .line 2285
    :pswitch_21
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    new-array p2, v3, [Ljava/lang/Object;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnReachBatteryLimit([Ljava/lang/Object;)V

    goto :goto_0

    .line 2282
    :pswitch_22
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnHeatedOverCoolingUltraLow([Ljava/lang/Object;)V

    goto :goto_0

    .line 2278
    :pswitch_23
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnHeatedOverCoolingLow([Ljava/lang/Object;)V

    goto :goto_0

    .line 2274
    :pswitch_24
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnHeatedOverWarningExtra([Ljava/lang/Object;)V

    goto :goto_0

    .line 2270
    :pswitch_25
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnHeatedOverWarning([Ljava/lang/Object;)V

    goto :goto_0

    .line 2266
    :pswitch_26
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleFinalize([Ljava/lang/Object;)V

    goto :goto_0

    .line 2262
    :pswitch_27
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handlePause([Ljava/lang/Object;)V

    goto :goto_0

    .line 2258
    :pswitch_28
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleResumeTimeout([Ljava/lang/Object;)V

    goto :goto_0

    .line 2254
    :pswitch_29
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleResume([Ljava/lang/Object;)V

    goto :goto_0

    .line 2250
    :pswitch_2a
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleInitialize([Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2425
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public varargs declared-synchronized sendStaticEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;[Ljava/lang/Object;)V
    .locals 4

    const-string v0, "invoke StaticEvent:"

    monitor-enter p0

    .line 2429
    :try_start_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    new-array v1, v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", current state:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v1, v3

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2432
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$StaticEvent:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->ordinal()I

    move-result p1

    aget p1, v0, p1

    if-eq p1, v2, :cond_1

    goto :goto_0

    .line 2434
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnRecordingStarted([Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2441
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setDependencies(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V
    .locals 1

    .line 907
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 908
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    return-void
.end method

.method public setFocusModeToDevice(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V
    .locals 0

    .line 2449
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFocusMode(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V

    return-void
.end method

.method public setMarkInFlag(Z)V
    .locals 0

    .line 430
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mMarkInFlag:Z

    return-void
.end method

.method public unregisterCameraDeviceCallback()V
    .locals 0

    .line 924
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->unregisterCallback()V

    return-void
.end method
