.class public Lcom/sonymobile/cinemapro/CinemaProActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "CinemaProActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Lcom/sonyericsson/cameracommon/activity/TerminateListener;
.implements Lcom/sonymobile/cinemapro/CameraAccessor;
.implements Lcom/sonymobile/cinemapro/Messageable;
.implements Lcom/sonymobile/cinemapro/SystemEventNotifier;
.implements Lcom/sonymobile/cinemapro/PreviewRequestable;
.implements Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;
.implements Lcom/sonymobile/cinemapro/KeyEventNotifier;
.implements Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;
.implements Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/CinemaProActivity$ShutDownReceiver;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionCreateTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$PrivateDatabaseClearTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnResumeTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionBindTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnPauseTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionUnbindTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnDestroyTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$BackgroundWorkFinishedCheckTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;,
        Lcom/sonymobile/cinemapro/CinemaProActivity$LayoutOrientation;
    }
.end annotation


# static fields
.field private static final ASYNC_ACT_TIMEOUT_MILLIS:I = 0xbb8

.field private static final PACKAGE_LAUNCH_BY_CINEMA_ARCHIVE:Ljava/lang/String; = "com.sonymobile.cinemapro"

.field private static final PREPARE_PLATFORM_CAPABILITY_TIMED_OUT_MILLIS:J = 0x7d0L

.field private static final PROJECT_LOAD_THREAD_NAME:Ljava/lang/String; = "ProjectLoad"

.field private static final PROJECT_LOAD_TIMEOUT_MILLIS:J = 0x1388L

.field public static final SETUP_DEVICE_SETUP_WAIT_TIME:I = 0x64

.field private static final TAG:Ljava/lang/String; = "CinemaProActivity"

.field private static sIsReportFullyDrawnAlreadyReported:Z = false


# instance fields
.field private final REQUESTED_PERMISSIONS:[Ljava/lang/String;

.field private mActivityResultListeners:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/sonyericsson/cameracommon/activity/OnActivityResultListener;",
            ">;"
        }
    .end annotation
.end field

.field private mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

.field private final mBackgroundWorkLock:Ljava/lang/Object;

.field private mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

.field private mBatteryChangedListener:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver$BatteryChangedReceiverListener;

.field private mBatteryChangedReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

.field private final mCalledOnDestroyLock:Ljava/lang/Object;

.field private mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

.field private mCancelProjectLoadTask:Ljava/lang/Runnable;

.field private mCheckAndRequestSelfPermissionsTask:Ljava/lang/Runnable;

.field private mDatabaseCopyResultListener:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;

.field private mHandler:Landroid/os/Handler;

.field private mHandlingKeyEvent:Ljava/lang/Integer;

.field private mIsAccessPermissionRequesting:Z

.field private mIsBackgroundWorkFinished:Z

.field private mIsPaused:Z

.field private mIsProjectLoadCompleted:Z

.field private mIsProjectLoadFailed:Z

.field private mIsReceiverResistered:Z

.field private mIsSetupCompleted:Z

.field private mIsTouchEventIntercepted:Z

.field private final mKeyEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mLastBatteryLevel:I

.field private mLastBatteryState:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

.field private mLastMotionEvent:Landroid/view/MotionEvent;

.field private mLastThermalState:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

.field private mLoadProjectName:Ljava/lang/String;

.field private mLoadStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field private final mMarkInMigrationServiceClient:Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

.field private mMessageDialogListener:Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;

.field private mMessageDialogResultHandler:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;

.field private mPhotosServiceConnection:Lcom/sonyericsson/cameracommon/systemmonitor/PhotosServiceConnection;

.field private final mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

.field private final mProjectLoadExecService:Ljava/util/concurrent/ExecutorService;

.field private mProjectLoadFuture:Ljava/util/concurrent/Future;

.field private final mRecordButtonEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/RecordButtonEventNotifier$RecordButtonEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mScreenAspect:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

.field private mShutDownReceiver:Lcom/sonymobile/cinemapro/CinemaProActivity$ShutDownReceiver;

.field private mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

.field protected mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

.field private mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

.field private final mSystemEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mThermalAlertListener:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver$ThermalAlertReceiverListener;

.field private mThermalAlertReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

.field private mThermalAlertReceiverReadyTaskFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private mUpdateDisplayControlListener:Lcom/sonymobile/cinemapro/controller/UpdateDisplayController$UpdateDisplayControlListener;

.field private mUpdateDisplayController:Lcom/sonymobile/cinemapro/controller/UpdateDisplayController;

.field private final mUpdateDisplayListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;",
            ">;"
        }
    .end annotation
.end field

.field private mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

.field private mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;


# direct methods
.method static bridge synthetic -$$Nest$fgetREQUESTED_PERMISSIONS(Lcom/sonymobile/cinemapro/CinemaProActivity;)[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->REQUESTED_PERMISSIONS:[Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBackgroundWorkLock(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmBatteryChangedReceiver(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsBackgroundWorkFinished(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsBackgroundWorkFinished:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsPaused(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsPaused:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLoadProjectName(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadProjectName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLoadStorageType(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPhotosServiceConnection(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/systemmonitor/PhotosServiceConnection;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mPhotosServiceConnection:Lcom/sonyericsson/cameracommon/systemmonitor/PhotosServiceConnection;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProjectLoadFuture(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/util/concurrent/Future;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectLoadFuture:Ljava/util/concurrent/Future;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRecordButtonEventListeners(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mRecordButtonEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/storage/Storage;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSystemEventListeners(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mSystemEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmThermalAlertListener(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver$ThermalAlertReceiverListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertListener:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver$ThermalAlertReceiverListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmThermalAlertReceiver(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUpdateDisplayListeners(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUpdateDisplayListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsBackgroundWorkFinished(Lcom/sonymobile/cinemapro/CinemaProActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsBackgroundWorkFinished:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsProjectLoadFailed(Lcom/sonymobile/cinemapro/CinemaProActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsProjectLoadFailed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLoadProjectName(Lcom/sonymobile/cinemapro/CinemaProActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadProjectName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLoadStorageType(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPhotosServiceConnection(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonyericsson/cameracommon/systemmonitor/PhotosServiceConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mPhotosServiceConnection:Lcom/sonyericsson/cameracommon/systemmonitor/PhotosServiceConnection;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmStartPickerActivityState(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmThermalAlertReceiver(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyMRCameraSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->applyMRCameraSettings(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyMRCommonSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->applyMRCommonSettings(Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcanMrSettingsBeApplied(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->canMrSettingsBeApplied(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mfinishUrgently(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finishUrgently()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetLastProjectName(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getLastProjectName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetLastStorageType(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getLastStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misRecording(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isRecording()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mloadProject(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->loadProject()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monProjectLoadCompleted(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreleaseCamera(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->releaseCamera()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetLoadProjectInfo(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->resetLoadProjectInfo()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetup(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setup()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 138
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 164
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 174
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 176
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsSetupCompleted:Z

    .line 178
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsAccessPermissionRequesting:Z

    .line 180
    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$1;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCancelProjectLoadTask:Ljava/lang/Runnable;

    .line 193
    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$2;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mMessageDialogListener:Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;

    .line 215
    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$3;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$3;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mDatabaseCopyResultListener:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;

    .line 226
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "ProjectLoad"

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectLoadExecService:Ljava/util/concurrent/ExecutorService;

    .line 244
    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$ShutDownReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$ShutDownReceiver;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$ShutDownReceiver-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mShutDownReceiver:Lcom/sonymobile/cinemapro/CinemaProActivity$ShutDownReceiver;

    .line 251
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getPermissionList()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->REQUESTED_PERMISSIONS:[Ljava/lang/String;

    .line 256
    iput-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    .line 261
    iput-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiverReadyTaskFuture:Ljava/util/concurrent/Future;

    .line 264
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    .line 267
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCalledOnDestroyLock:Ljava/lang/Object;

    .line 275
    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->NONE:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    .line 277
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsProjectLoadCompleted:Z

    .line 298
    new-instance v1, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mMarkInMigrationServiceClient:Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

    .line 302
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsReceiverResistered:Z

    .line 310
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mSystemEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 313
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUpdateDisplayListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 316
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mKeyEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 319
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mRecordButtonEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v1, -0x1

    .line 324
    iput v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastBatteryLevel:I

    .line 328
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsTouchEventIntercepted:Z

    .line 396
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$4;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertListener:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver$ThermalAlertReceiverListener;

    .line 489
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$5;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedListener:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver$BatteryChangedReceiverListener;

    .line 529
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$6;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$6;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUpdateDisplayControlListener:Lcom/sonymobile/cinemapro/controller/UpdateDisplayController$UpdateDisplayControlListener;

    return-void
.end method

.method private addActivityResultListener(ILcom/sonyericsson/cameracommon/activity/OnActivityResultListener;)Z
    .locals 1

    .line 1943
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mActivityResultListeners:Landroid/util/SparseArray;

    if-nez v0, :cond_0

    .line 1944
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mActivityResultListeners:Landroid/util/SparseArray;

    .line 1947
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mActivityResultListeners:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    return p0

    .line 1951
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mActivityResultListeners:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p0, 0x1

    return p0
.end method

.method private applyMRCameraSettings(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)V
    .locals 3

    .line 3046
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getLens()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3047
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 3048
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3049
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->changeCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 3052
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3053
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getFps()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3054
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getLook()Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3055
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getCaptureFps()Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3056
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getIso()Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3057
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getWbMode()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3058
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getWhiteBalance()Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3059
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getShutterSpeed()Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3060
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getFocusRange()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3061
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getMfHdrMode()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3062
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getVideoStabilizer()Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3063
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getHistogram()Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3064
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getMeteredManual()Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3065
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getIris()Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3066
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getPeaking()Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3067
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getPeakingColor()Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3069
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getFocusProgress()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V

    .line 3072
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getWbExtensionData()Ljava/lang/String;

    move-result-object p1

    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 3071
    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;->deserialize(Ljava/lang/String;Ljava/lang/Class;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 3073
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V

    return-void
.end method

.method private applyMRCommonSettings(Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V
    .locals 2

    .line 3024
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    .line 3026
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFrameLine()Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3027
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getGridLine()Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3028
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 3029
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getRemainingMemoryFormat()Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    move-result-object v1

    .line 3028
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3030
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getMic()Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3031
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getAudioLevel()Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3032
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getCameraKey()Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3033
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getVolumeKey()Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3034
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 3035
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getRecordButtonPosition()Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    move-result-object v1

    .line 3034
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3036
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_1ST:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 3037
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFocusLabelPosition()Ljava/lang/Integer;

    move-result-object v1

    .line 3036
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3038
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_2ND:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 3039
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFocusLabelPosition2nd()Ljava/lang/Integer;

    move-result-object v1

    .line 3038
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3040
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFocusSpeed()Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 3041
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 3042
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->getFocusLabelEnabled()Ljava/lang/Boolean;

    move-result-object p1

    .line 3041
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private awaitThermalAlertReceiverReady()Z
    .locals 0

    .line 1021
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiverReadyTaskFuture:Ljava/util/concurrent/Future;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getFuture(Ljava/util/concurrent/Future;)Z

    move-result p0

    return p0
.end method

.method private canMrSettingsBeApplied(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)Z
    .locals 4

    .line 3003
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getFps()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v0

    .line 3004
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getCaptureFps()Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v1

    .line 3005
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p1

    .line 3006
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v2, v3, :cond_3

    .line 3007
    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 3008
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-ne v0, p1, :cond_0

    .line 3009
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_RECORDING_DUE_TO_HIGH_SPEED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 3010
    :cond_0
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-ne v0, p1, :cond_1

    .line 3011
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_RECORDING_DUE_TO_4K_60FPS:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :cond_1
    :goto_0
    return v3

    .line 3014
    :cond_2
    invoke-static {p1, v1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 3015
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_FPS_DUE_TO_RECORDING_SD_CARD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    return v3

    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method private cancelDelayedEvent(Ljava/lang/Runnable;)V
    .locals 0

    .line 1107
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private clearProjectInfo()V
    .locals 2

    .line 2084
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v1, 0x0

    .line 2085
    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createProject(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->copyProjectInfo(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    .line 2087
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->saveProjectInfo()V

    return-void
.end method

.method private copyProjectInfo(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0

    .line 2068
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->copyFrom(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void
.end method

.method private createBatteryChangedReceiver()V
    .locals 3

    .line 1671
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1672
    :try_start_0
    new-instance v1, Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedListener:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver$BatteryChangedReceiverListener;

    invoke-direct {v1, p0, v2}, Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;-><init>(Landroid/content/Context;Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver$BatteryChangedReceiverListener;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    .line 1674
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private doPause()V
    .locals 3

    .line 1111
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->removeOnPreviewStartedListener()V

    .line 1114
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 1116
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->releaseCamera()V

    .line 1119
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnPauseTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnPauseTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnPauseTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1123
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isNagaraBoard()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSagamiBoard()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1124
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionUnbindTask;

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionUnbindTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionUnbindTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1127
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->releaseContentsViewController()V

    .line 1130
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsReceiverResistered:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 1131
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsReceiverResistered:Z

    .line 1135
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 1138
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->unmuteSound()V

    .line 1140
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUpdateDisplayController:Lcom/sonymobile/cinemapro/controller/UpdateDisplayController;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/UpdateDisplayController;->stop()V

    .line 1143
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;->getInstance(Landroid/content/Context;)Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;->setCameraAccessor(Lcom/sonymobile/cinemapro/CameraAccessor;)V

    return-void
.end method

.method private doResume()V
    .locals 3

    .line 932
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mMarkInMigrationServiceClient:Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->startMigration()V

    .line 934
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->REQUESTED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    if-eq v0, v1, :cond_1

    .line 935
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->NONE:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    if-ne v0, v1, :cond_0

    .line 936
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->resetLoadProjectInfo()V

    .line 938
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->loadProject()V

    .line 941
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->hideSystemUi()V

    .line 944
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 947
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->disableFpsLimitation()V

    .line 949
    const-string v0, "com.sonymobile.cinemapro"

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 950
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->CINEMA_ARCHIVE:Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    .line 951
    sget-object v2, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->isTalkBackEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "ON"

    goto :goto_0

    :cond_2
    const-string v2, "OFF"

    .line 950
    :goto_0
    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendLaunchEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;Ljava/lang/String;)V

    goto :goto_2

    .line 953
    :cond_3
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;->HOME:Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;

    .line 954
    sget-object v2, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->isTalkBackEnabled()Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "ON"

    goto :goto_1

    :cond_4
    const-string v2, "OFF"

    .line 953
    :goto_1
    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendLaunchEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$LaunchedBy;Ljava/lang/String;)V

    .line 957
    :goto_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 958
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    invoke-virtual {v1}, Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;->checkStartupStatus()V

    .line 959
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 961
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    .line 962
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnResumeTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnResumeTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnResumeTask-IA;)V

    .line 963
    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v2, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiverReadyTaskFuture:Ljava/util/concurrent/Future;

    .line 966
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isNagaraBoard()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSagamiBoard()Z

    move-result v0

    if-nez v0, :cond_5

    .line 967
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionBindTask;

    invoke-direct {v2, p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionBindTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionBindTask-IA;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 974
    :cond_5
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUpdateDisplayController:Lcom/sonymobile/cinemapro/controller/UpdateDisplayController;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/UpdateDisplayController;->start()V

    .line 977
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;->getInstance(Landroid/content/Context;)Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/util/SpiritLevelMonitor;->setCameraAccessor(Lcom/sonymobile/cinemapro/CameraAccessor;)V

    return-void

    :catchall_0
    move-exception p0

    .line 959
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private finishUrgently()V
    .locals 0

    .line 1666
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->prepareFinish()V

    .line 1667
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->finish()V

    return-void
.end method

.method private getDownAll()V
    .locals 3

    .line 1310
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_0

    .line 1311
    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_FINALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 1314
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    if-eqz v0, :cond_1

    .line 1315
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->release()V

    .line 1318
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mMessageDialogResultHandler:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->unregisterMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    .line 1319
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mMessageDialogListener:Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->unregisterMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    const/4 v0, 0x0

    .line 1320
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mMessageDialogResultHandler:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;

    .line 1321
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    .line 1322
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    .line 1325
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiverReadyTaskFuture:Ljava/util/concurrent/Future;

    .line 1327
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mShutDownReceiver:Lcom/sonymobile/cinemapro/CinemaProActivity$ShutDownReceiver;

    return-void
.end method

.method private static getFuture(Ljava/util/concurrent/Future;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "*>;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 548
    :cond_0
    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xbb8

    invoke-interface {p0, v2, v3, v1}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception p0

    .line 552
    const-string v0, "Failed to get Future."

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method private getLastCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 1

    .line 2072
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_CAPTURING_MODE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-object p0
.end method

.method private getLastProjectName()Ljava/lang/String;
    .locals 1

    .line 2076
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_PROJECT_NAME:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private getLastStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 1

    .line 2080
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_STORAGE_TYPE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method private getOrientationDegree()I
    .locals 2

    .line 1863
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 p0, -0x1

    return p0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/16 v0, 0x5a

    .line 1874
    :goto_0
    invoke-static {p0}, Lcom/sonyericsson/cameracommon/utility/ProductConfig;->getMountAngle(Landroid/content/Context;)I

    move-result p0

    add-int/2addr v0, p0

    .line 1875
    rem-int/lit16 v0, v0, 0x168

    return v0
.end method

.method private getPermissionList()[Ljava/lang/String;
    .locals 3

    .line 3237
    const-string p0, "android.permission.READ_MEDIA_IMAGES"

    const-string v0, "android.permission.READ_MEDIA_VIDEO"

    const-string v1, "android.permission.CAMERA"

    const-string v2, "android.permission.RECORD_AUDIO"

    filled-new-array {v1, v2, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private hideSystemUi()V
    .locals 1

    .line 1552
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 1553
    invoke-virtual {p0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1555
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 1556
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v0, 0x2

    .line 1557
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method private interceptTouchEvent(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1406
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastMotionEvent:Landroid/view/MotionEvent;

    if-eqz v0, :cond_0

    .line 1407
    invoke-virtual {v0}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 1408
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastMotionEvent:Landroid/view/MotionEvent;

    invoke-static {v0}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 1409
    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->setAction(I)V

    .line 1410
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1412
    :cond_0
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsTouchEventIntercepted:Z

    return-void
.end method

.method private isIgnoreKey(I)Z
    .locals 0

    .line 1387
    invoke-static {p1}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator;->translateKeyCode(I)Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    move-result-object p0

    .line 1389
    sget-object p1, Lcom/sonymobile/cinemapro/CinemaProActivity$20;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result p0

    aget p0, p1, p0

    const/4 p1, 0x1

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private isRecording()Z
    .locals 0

    .line 1525
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->isRecording()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private loadProject()V
    .locals 8

    .line 2007
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz v0, :cond_0

    .line 2008
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onProjectLoadStarted()V

    :cond_0
    const/4 v0, 0x0

    .line 2010
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsProjectLoadCompleted:Z

    .line 2011
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCancelProjectLoadTask:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2012
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectLoadExecService:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadProjectName:Ljava/lang/String;

    .line 2013
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v4

    iget-object v5, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask-IA;)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectLoadFuture:Ljava/util/concurrent/Future;

    .line 2015
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->NONE:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    return-void
.end method

.method private logLifeCycleIn(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V
    .locals 2

    .line 1907
    invoke-static {p2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->-$$Nest$fgetmPerformanceIds(Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance;->measureTime(Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Z)V

    .line 1908
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Start "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance;->measureResource(Ljava/lang/String;)V

    .line 1910
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_CREATE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    if-eq p2, v0, :cond_1

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_DESTROY:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 1913
    :cond_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " is called"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_1

    .line 1911
    :cond_1
    :goto_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " is called:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private logLifeCycleOut(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V
    .locals 1

    .line 1924
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " FINISH."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1926
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "End "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance;->measureResource(Ljava/lang/String;)V

    .line 1927
    invoke-static {p2}, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->-$$Nest$fgetmPerformanceIds(Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance;->measureTime(Lcom/sonyericsson/cameracommon/utility/MeasurePerformance$PerformanceIds;Z)V

    .line 1929
    sget-object p0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_PAUSE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    if-ne p2, p0, :cond_1

    .line 1930
    invoke-static {}, Lcom/sonyericsson/cameracommon/utility/MeasurePerformance;->outResult()V

    :cond_1
    return-void
.end method

.method private static logPerformance(Ljava/lang/String;)V
    .locals 3

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[PERFORMANCE] [TIME = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 148
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] [CinemaProActivity] ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 150
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 147
    const-string v0, "TraceLog"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private muteSound()V
    .locals 3

    .line 1816
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x1

    .line 1818
    invoke-virtual {p0, v0, v1, v2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result p0

    if-ne p0, v2, :cond_0

    .line 1820
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_1

    const-string p0, "muteSound: success"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 1821
    :cond_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_1

    const-string p0, "muteSound: fail"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V
    .locals 3

    .line 2019
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onProjectLoadCompleted()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2021
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCancelProjectLoadTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2022
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectLoadFuture:Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 2026
    :cond_1
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$11;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$11;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2036
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez v0, :cond_2

    return-void

    .line 2040
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    const/4 v1, 0x1

    if-nez p1, :cond_5

    .line 2042
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsProjectLoadFailed:Z

    .line 2044
    sget-object p1, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->COMPLETED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    const/4 v2, 0x0

    if-ne p2, p1, :cond_3

    .line 2046
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    sget-object p2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->PROJECT_LOAD_FAILED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 2047
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onProjectLoadFailed()V

    goto :goto_0

    .line 2048
    :cond_3
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 2050
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getLastProjectName()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 2053
    :cond_4
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    sget-object p2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->PROJECT_LOAD_FAILED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    :goto_0
    const/4 p1, 0x0

    .line 2055
    :goto_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createProject(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->copyProjectInfo(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    .line 2056
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    iget-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    goto :goto_2

    .line 2059
    :cond_5
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->copyProjectInfo(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    .line 2060
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 2061
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    iget-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    .line 2063
    :goto_2
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsProjectLoadCompleted:Z

    .line 2064
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->saveProjectInfo()V

    return-void
.end method

.method private prepareFinish()V
    .locals 2

    .line 1577
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 1578
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private registerShutDownReceiver()V
    .locals 2

    .line 777
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 778
    const-string v1, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 779
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mShutDownReceiver:Lcom/sonymobile/cinemapro/CinemaProActivity$ShutDownReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private releaseCamera()V
    .locals 1

    .line 1148
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    if-eqz v0, :cond_1

    .line 1149
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->disableFpsLimitation()V

    .line 1150
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->closeCamera()V

    .line 1151
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_0

    .line 1152
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->unregisterCameraDeviceCallback()V

    :cond_0
    const/4 v0, 0x0

    .line 1154
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    goto :goto_0

    .line 1159
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->closeCamera()V

    :goto_0
    return-void
.end method

.method private resetLoadProjectInfo()V
    .locals 1

    .line 2091
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getLastStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 2092
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getLastProjectName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadProjectName:Ljava/lang/String;

    return-void
.end method

.method private saveProjectInfo()V
    .locals 4

    .line 2096
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_PROJECT_NAME:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 2097
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 2098
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_STORAGE_TYPE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 2099
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 2100
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_PROJECT_STARTED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 2101
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getLastClipId()I

    move-result v2

    const/4 v3, 0x1

    if-ge v2, v3, :cond_1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->hasScreenGrab()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :cond_1
    :goto_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    .line 2100
    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    return-void
.end method

.method private static setIsReportFullyDrawnAlreadyReported(Z)V
    .locals 0

    .line 838
    sput-boolean p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->sIsReportFullyDrawnAlreadyReported:Z

    return-void
.end method

.method private setProjectSettings()V
    .locals 15

    .line 1988
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 1989
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 1990
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    .line 1991
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v3

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_CODEC:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    .line 1993
    iget-object v4, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 1994
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1995
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v6

    .line 1996
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v7

    .line 1997
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 1998
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1999
    invoke-static {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 2000
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2001
    invoke-static {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 2002
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->toString()Ljava/lang/String;

    move-result-object v13

    .line 2003
    invoke-static {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 1993
    invoke-virtual/range {v4 .. v14}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->setProjectSettings(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private setup()V
    .locals 7

    .line 640
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsSetupCompleted:Z

    if-eqz v0, :cond_0

    return-void

    .line 644
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mDatabaseCopyResultListener:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;->registerListener(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;)V

    .line 646
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x7d0

    invoke-static {v1, v2, v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->awaitPrepare(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    const/4 v3, 0x1

    xor-int/2addr v0, v3

    .line 648
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v4, :cond_1

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->hasDeviceError()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 649
    :cond_1
    sget-boolean v4, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v4, :cond_2

    const-string v4, "PlatformCapability is not prepared yet"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    if-nez v0, :cond_4

    .line 652
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_3

    const-string v0, "Retry preparing PlatformCapability"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 653
    :cond_3
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$7;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$7;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->prepareAsync(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;)V

    .line 662
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v1, v2, v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->awaitPrepare(JLjava/util/concurrent/TimeUnit;)Z

    .line 666
    :cond_4
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_5

    .line 668
    invoke-static {v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->setDeviceError(Z)V

    .line 669
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100273

    .line 670
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10026f

    .line 671
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 672
    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10024b

    .line 673
    invoke-virtual {v0, v1, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$8;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$8;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    .line 674
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 683
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_5
    const v0, 0x7f0c001f

    .line 688
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setContentView(I)V

    .line 690
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_6

    const-string v0, "CinemaProActivity"

    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_CREATE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleIn(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 693
    :cond_6
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    .line 694
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 698
    :cond_7
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "AsyncAct"

    const/16 v2, 0xa

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    .line 700
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 701
    :try_start_0
    iput-boolean v5, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsBackgroundWorkFinished:Z

    .line 702
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 705
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->prepare(Landroid/content/Context;)V

    .line 708
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getLastCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->changeCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 714
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setupCoreInstance()V

    .line 717
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_INITIALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 725
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    invoke-interface {v0}, Lcom/sonyericsson/cameracommon/storage/Storage;->isStorageReadable()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 726
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_a

    .line 727
    const-string v0, "StorageActivated was already finished."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 730
    :cond_8
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_9

    .line 731
    const-string v0, "StorageActivated was not finished yet."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 733
    :cond_9
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$9;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$9;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    invoke-interface {v0, v1}, Lcom/sonyericsson/cameracommon/storage/Storage;->addStorageReadyStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;)V

    .line 758
    :cond_a
    :goto_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->createBatteryChangedReceiver()V

    .line 759
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;

    invoke-direct {v1, p0, v6}, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 760
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;

    invoke-direct {v1, p0, v6}, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 764
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isNagaraBoard()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSagamiBoard()Z

    move-result v0

    if-nez v0, :cond_b

    .line 765
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionCreateTask;

    invoke-direct {v1, p0, v6}, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionCreateTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionCreateTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 769
    :cond_b
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$PrivateDatabaseClearTask;

    invoke-direct {v1, p0, v6}, Lcom/sonymobile/cinemapro/CinemaProActivity$PrivateDatabaseClearTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$PrivateDatabaseClearTask-IA;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 771
    new-instance v0, Lcom/sonymobile/cinemapro/controller/UpdateDisplayController;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUpdateDisplayControlListener:Lcom/sonymobile/cinemapro/controller/UpdateDisplayController$UpdateDisplayControlListener;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/controller/UpdateDisplayController;-><init>(Lcom/sonymobile/cinemapro/controller/UpdateDisplayController$UpdateDisplayControlListener;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUpdateDisplayController:Lcom/sonymobile/cinemapro/controller/UpdateDisplayController;

    .line 773
    iput-boolean v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsSetupCompleted:Z

    return-void

    :catchall_0
    move-exception p0

    .line 702
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private setupCoreInstance()V
    .locals 10

    .line 842
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    const-string v0, "invoked setupCoreInstance()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 844
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    .line 845
    new-instance v0, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$AutoPowerOffListenerImpl-IA;)V

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/AutoPowerOffTimer$AutoPowerOffListener;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    .line 848
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine;

    iget-object v5, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    iget-object v6, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    iget-object v7, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    iget-object v8, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget-object v9, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-object v3, v0

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcom/sonymobile/cinemapro/controller/StateMachine;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonyericsson/cameracommon/storage/Storage;Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/AutoPowerOffTimer;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/setting/UserSettings;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    .line 851
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mMessageDialogResultHandler:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogResultHandler;

    .line 852
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->registerMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    .line 853
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mMessageDialogListener:Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->registerMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    .line 855
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 857
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-direct {v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;-><init>()V

    const-class v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    .line 859
    const-string v2, "ControlFrameFragment"

    const v3, 0x7f0900ba

    .line 857
    invoke-virtual {v0, v3, v1, v2}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 861
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    .line 862
    const-class v2, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 863
    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v2

    if-nez v2, :cond_2

    .line 864
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->newInstance()Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    move-result-object v2

    const-class v3, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    .line 865
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f09019b

    .line 864
    invoke-virtual {v0, v4, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 868
    :cond_2
    const-class v2, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 869
    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v2

    if-nez v2, :cond_4

    .line 871
    :cond_3
    invoke-static {}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->newInstance()Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    move-result-object v2

    const-class v3, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    .line 872
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f0901ad

    .line 871
    invoke-virtual {v0, v4, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 874
    :cond_4
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 875
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->executePendingTransactions()Z

    .line 880
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->setDependencies(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V

    return-void
.end method

.method private startKeyEventHandling(I)Z
    .locals 3

    .line 1454
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandlingKeyEvent:Ljava/lang/Integer;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 1455
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandlingKeyEvent:Ljava/lang/Integer;

    return v1

    .line 1459
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_1

    return v1

    .line 1463
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandlingKeyEvent:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v2, 0x50

    if-ne v2, v0, :cond_2

    const/16 v0, 0x1b

    if-ne v0, p1, :cond_2

    .line 1468
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandlingKeyEvent:Ljava/lang/Integer;

    return v1

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private startProjectPickerActivityForResult()V
    .locals 2

    .line 1956
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$10;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$10;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    const/16 v1, 0x15

    .line 1981
    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->addActivityResultListener(ILcom/sonyericsson/cameracommon/activity/OnActivityResultListener;)Z

    .line 1983
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    .line 1982
    invoke-static {p0, v1, v0}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->startProjectPickerActivityForResult(Landroid/app/Activity;ILcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 1984
    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->REQUESTED:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    return-void
.end method

.method private stopKeyEventHandling(I)Z
    .locals 2

    .line 1481
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandlingKeyEvent:Ljava/lang/Integer;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 1485
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 1486
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandlingKeyEvent:Ljava/lang/Integer;

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private unRegisterShutDownReceiver()V
    .locals 1

    .line 783
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mShutDownReceiver:Lcom/sonymobile/cinemapro/CinemaProActivity$ShutDownReceiver;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method private unmuteSound()V
    .locals 1

    .line 1830
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    .line 1832
    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 1833
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_1

    const-string p0, "unmuteSound: success"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 1835
    :cond_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_1

    const-string p0, "unmuteSound: fail"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public batteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V
    .locals 1

    .line 2241
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastBatteryState:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    .line 2242
    iput p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastBatteryLevel:I

    .line 2243
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$15;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity$15;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public canStopRecording()Z
    .locals 0

    .line 2663
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2664
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->canStopRecording()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public changeZoomRatio([FZ)V
    .locals 0

    .line 2902
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    if-eqz p0, :cond_0

    .line 2903
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->changeZoomRatio([FZ)V

    :cond_0
    return-void
.end method

.method public checkAndRequestSelfPermissions(I)Z
    .locals 2

    .line 2128
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->REQUESTED_PERMISSIONS:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2129
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCheckAndRequestSelfPermissionsTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 2130
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCheckAndRequestSelfPermissionsTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2133
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$12;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity$12;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;I)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCheckAndRequestSelfPermissionsTask:Ljava/lang/Runnable;

    .line 2140
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCheckAndRequestSelfPermissionsTask:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public checkAndRequestSelfPermissions(I[Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;)Z
    .locals 2

    .line 2157
    invoke-static {p0, p1, p2}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->checkAndRequestSelfPermissions(Landroid/app/Activity;I[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2160
    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$13;

    invoke-direct {v1, p0, p2, p3}, Lcom/sonymobile/cinemapro/CinemaProActivity$13;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;[Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$PermissionCheckCallback;)V

    .line 2198
    invoke-direct {p0, p1, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->addActivityResultListener(ILcom/sonyericsson/cameracommon/activity/OnActivityResultListener;)Z

    :cond_0
    return v0
.end method

.method public checkGrabAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    .locals 0

    .line 2726
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2727
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->checkGrabAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object p0

    return-object p0

    .line 2729
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_UNKNOWN:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0
.end method

.method public checkRecordingAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
    .locals 0

    .line 2655
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2656
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->checkRecordingAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object p0

    return-object p0

    .line 2658
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_UNKNOWN:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    return-object p0
.end method

.method public disablePreviewScreenshots()V
    .locals 1

    const/4 v0, 0x0

    .line 2225
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setRecentsScreenshotEnabled(Z)V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4

    .line 1427
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const-string v1, " current:"

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 1428
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startKeyEventHandling(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1429
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onKeyEvent() startEventHandling() not accepted. requested:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1430
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandlingKeyEvent:Ljava/lang/Integer;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 1429
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return v2

    .line 1435
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->stopKeyEventHandling(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1436
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "onKeyEvent() stopEventHandling() not accepted. requested:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1437
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandlingKeyEvent:Ljava/lang/Integer;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 1436
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return v2

    .line 1444
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->interceptTouchEvent(Z)V

    .line 1446
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1417
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsTouchEventIntercepted:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 1420
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastMotionEvent:Landroid/view/MotionEvent;

    .line 1421
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public finish()V
    .locals 1

    .line 1647
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isInLockTaskMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1648
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->prepareFinish()V

    .line 1650
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->finish()V

    return-void
.end method

.method public finishAndKillProcess()V
    .locals 0

    .line 1547
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->prepareFinish()V

    .line 1548
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finishAndRemoveTask()V

    return-void
.end method

.method public getBatteryLevel()I
    .locals 1

    .line 2204
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2205
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;->getBatteryLevel()I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 2206
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
    .locals 0

    .line 1535
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/CinemaProApplication;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    return-object p0
.end method

.method public getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    .line 2307
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method public getMinRecordingFileSize()J
    .locals 2

    .line 2341
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getMinRecordingFileSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getOrientation()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public getScreenAspect()Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;
    .locals 3

    .line 888
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mScreenAspect:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    if-nez v0, :cond_3

    .line 889
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 890
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 891
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 892
    iget v0, v1, Landroid/graphics/Point;->y:I

    iget v2, v1, Landroid/graphics/Point;->x:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v0, v2

    iget v2, v1, Landroid/graphics/Point;->y:I

    iget v1, v1, Landroid/graphics/Point;->x:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const v1, 0x40155555

    sub-float v1, v0, v1

    .line 893
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    .line 894
    sget-object v0, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;->TWENTYONE_NINE:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mScreenAspect:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    goto :goto_0

    :cond_0
    const/high16 v1, 0x40000000    # 2.0f

    sub-float v1, v0, v1

    .line 895
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    .line 896
    sget-object v0, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;->EIGHTEEN_NINE:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mScreenAspect:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    goto :goto_0

    :cond_1
    const v1, 0x3fe38e39

    sub-float/2addr v0, v1

    .line 897
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2

    .line 898
    sget-object v0, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;->SIXTEEN_NINE:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mScreenAspect:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    goto :goto_0

    .line 900
    :cond_2
    sget-object v0, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;->NOT_DEFINED:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mScreenAspect:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    .line 903
    :cond_3
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mScreenAspect:Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver$ScreenAspect;

    return-object p0
.end method

.method public getSensorOrientationDegree()I
    .locals 2

    .line 1895
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ORIENTATION:getSensorOrientationDegree = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1896
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getOrientationDegree()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1895
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1897
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getOrientationDegree()I

    move-result p0

    return p0
.end method

.method public getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;
    .locals 0

    .line 2336
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    return-object p0
.end method

.method public getSurfacePreviewRect()Landroid/graphics/Rect;
    .locals 1

    const v0, 0x7f09020c

    .line 2291
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2293
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 2294
    invoke-virtual {p0, v0}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 1

    .line 2346
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 2350
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method public isAlreadyBcl()Z
    .locals 1

    .line 2210
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2211
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;->isAlreadyBcl()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 2212
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isAlreadyHighTemperature()Z
    .locals 2

    .line 1033
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1034
    :try_start_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->awaitThermalAlertReceiverReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1035
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;->isAlreadyHighTemperature()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1038
    :cond_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    .line 1040
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isAwbLocked()Z
    .locals 1

    .line 2743
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->AWB_LOCK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isDeviceInSecurityLock()Z
    .locals 1

    .line 1504
    const-string v0, "keyguard"

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    if-eqz p0, :cond_0

    .line 1505
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isInLockTaskMode()Z
    .locals 1

    .line 1936
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    if-eqz p0, :cond_0

    .line 1937
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getLockTaskModeState()I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isLowBattery()Z
    .locals 1

    .line 2216
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2217
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;->isLowBattery()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 2218
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isPreviewStateReady()Z
    .locals 0

    .line 2707
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2708
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->isPreviewStateReady()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isThermalWarningExtraState()Z
    .locals 2

    .line 1063
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1064
    :try_start_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->awaitThermalAlertReceiverReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1065
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;->isWarningExtraState()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1068
    :cond_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    .line 1070
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isThermalWarningReceived()Z
    .locals 2

    .line 1079
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1080
    :try_start_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->awaitThermalAlertReceiverReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1081
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;->isThermalWarningReceived()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1084
    :cond_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    .line 1086
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isThermalWarningState()Z
    .locals 2

    .line 1048
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1049
    :try_start_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->awaitThermalAlertReceiverReady()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1050
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;->isWarningState()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1053
    :cond_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    .line 1055
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public notifyOnEvfFinalized()V
    .locals 2

    .line 2619
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2620
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_EVF_FINALIZED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public notifyOnEvfPrepared(Lcom/sonymobile/cameracommon/evf/Evf;)V
    .locals 1

    .line 2612
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2613
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_EVF_PREPARED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public notifyRecordButtonState(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V
    .locals 0

    .line 2702
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->recordButtonStateChanged(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1584
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onActivityResult: requestCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", resultCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1586
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 1588
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    const/16 v1, 0x18

    if-nez v0, :cond_1

    const/16 v0, 0xc

    if-eq p1, v0, :cond_1

    if-eq p1, v1, :cond_1

    return-void

    :cond_1
    const/16 v0, 0x17

    const/4 v2, -0x1

    if-eq p1, v0, :cond_5

    if-eq p1, v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 1607
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsAccessPermissionRequesting:Z

    if-ne p2, v2, :cond_3

    .line 1609
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setup()V

    goto :goto_0

    :cond_3
    const/4 v0, 0x2

    if-ne p2, v0, :cond_6

    .line 1611
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_4

    .line 1612
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finish()V

    goto :goto_0

    .line 1617
    :cond_4
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->clearProjectInfo()V

    goto :goto_0

    :cond_5
    if-ne p2, v2, :cond_6

    .line 1598
    const-string v0, "EXTRA_CALIBRATION_OFFSET"

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v0

    .line 1599
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 1601
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 1599
    invoke-virtual {v1, v2, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 1602
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->apply()V

    .line 1603
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendCalibrationFinishEvent()V

    .line 1625
    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mActivityResultListeners:Landroid/util/SparseArray;

    if-eqz v0, :cond_8

    .line 1626
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/cameracommon/activity/OnActivityResultListener;

    if-eqz v0, :cond_7

    .line 1628
    invoke-interface {v0, p1, p2, p3}, Lcom/sonyericsson/cameracommon/activity/OnActivityResultListener;->onActivityResult(IILandroid/content/Intent;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 1629
    iget-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mActivityResultListeners:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1632
    :cond_7
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mActivityResultListeners:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-nez p1, :cond_8

    const/4 p1, 0x0

    .line 1633
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mActivityResultListeners:Landroid/util/SparseArray;

    :cond_8
    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    .line 1499
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    const-string p1, "onCancel finish()"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1500
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 586
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_0

    const-string p1, "onCreate() : E"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 587
    :cond_0
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_CREATE:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 590
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Landroid/view/Window;->requestFeature(I)Z

    const/4 p1, 0x0

    .line 592
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 594
    new-instance p1, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 596
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->await()Z

    move-result p1

    if-nez p1, :cond_1

    .line 597
    const-string p1, "Cinema settings migrate failed unexpectedly."

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 598
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finishAndRemoveTask()V

    .line 599
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V

    return-void

    .line 604
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->init()V

    .line 607
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_TUTORIAL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_2

    .line 608
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 609
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startActivity(Landroid/content/Intent;)V

    .line 610
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finish()V

    return-void

    .line 614
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/CinemaProApplication;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStorage:Lcom/sonyericsson/cameracommon/storage/Storage;

    .line 615
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getLastStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 617
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->REQUESTED_PERMISSIONS:[Ljava/lang/String;

    .line 618
    invoke-static {p0, p1}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 619
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 620
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setup()V

    goto :goto_0

    .line 625
    :cond_3
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->clearProjectInfo()V

    .line 626
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startStorageAccessPermissionActivity(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 630
    :cond_4
    :goto_0
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_5

    const-string p1, "CinemaProActivity"

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_CREATE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleOut(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 632
    :cond_5
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_6

    const-string p0, "onCreate() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 633
    :cond_6
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_CREATE:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    return-void
.end method

.method public onDestroy()V
    .locals 6

    .line 1213
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_DESTROY:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 1214
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onDestroy() : E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1216
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_1

    const-string v0, "CinemaProActivity"

    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_DESTROY:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleIn(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 1217
    :cond_1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 1218
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 1222
    :cond_2
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_3

    const-string v0, "onDestroy():[IN]"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1225
    :cond_3
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getDownAll()V

    .line 1229
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 1230
    :try_start_0
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsBackgroundWorkFinished:Z

    .line 1231
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1233
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_7

    .line 1236
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isNagaraBoard()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSagamiBoard()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1237
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask;

    invoke-direct {v2, p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask-IA;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1239
    :cond_4
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnDestroyTask;

    invoke-direct {v2, p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnDestroyTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnDestroyTask-IA;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1241
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/sonymobile/cinemapro/CinemaProActivity$BackgroundWorkFinishedCheckTask;

    invoke-direct {v2, p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity$BackgroundWorkFinishedCheckTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$BackgroundWorkFinishedCheckTask-IA;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1242
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    const/4 v0, 0x1

    .line 1245
    :try_start_1
    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorker:Ljava/util/concurrent/ExecutorService;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x3e8

    invoke-interface {v2, v4, v5, v3}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 1246
    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1247
    :try_start_2
    iget-boolean v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsBackgroundWorkFinished:Z

    if-nez v3, :cond_5

    .line 1248
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsBackgroundWorkFinished:Z

    .line 1249
    iget-object v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    invoke-virtual {v3}, Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;->onDestroy()V

    .line 1250
    iget-object v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    invoke-virtual {v3}, Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;->onDestroy()V

    .line 1252
    :cond_5
    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mPhotosServiceConnection:Lcom/sonyericsson/cameracommon/systemmonitor/PhotosServiceConnection;

    .line 1253
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v3
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0

    .line 1256
    :catch_0
    const-string v2, "mBackgroundWorker.shutdown is Timeout."

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 1257
    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBackgroundWorkLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1258
    :try_start_4
    iget-boolean v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsBackgroundWorkFinished:Z

    if-nez v3, :cond_6

    .line 1259
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsBackgroundWorkFinished:Z

    .line 1261
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mThermalAlertReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    invoke-virtual {v0}, Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;->onDestroy()V

    .line 1262
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mBatteryChangedReceiver:Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    invoke-virtual {v0}, Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;->onDestroy()V

    .line 1264
    :cond_6
    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mPhotosServiceConnection:Lcom/sonyericsson/cameracommon/systemmonitor/PhotosServiceConnection;

    .line 1265
    monitor-exit v2

    goto :goto_0

    :catchall_1
    move-exception p0

    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0

    .line 1269
    :cond_7
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->REQUESTED_PERMISSIONS:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1270
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mDatabaseCopyResultListener:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;->unregisterListener(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;)V

    .line 1273
    :cond_8
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_9

    const-string v0, "CinemaProActivity"

    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_DESTROY:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleOut(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 1274
    :cond_9
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_a

    const-string p0, "onDestroy() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1275
    :cond_a
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_DESTROY:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    return-void

    :catchall_2
    move-exception p0

    .line 1231
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 1346
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "KeyEvent.getEventTime() = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1347
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CinemaProActivity.onKeyDown() : KEYCODE="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1348
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    const-string v0, "onKeyDown():[IN]"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1350
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    return v1

    .line 1354
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz v0, :cond_4

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->onKeyEvent(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    return v1

    .line 1358
    :cond_4
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isIgnoreKey(I)Z

    move-result v0

    if-eqz v0, :cond_5

    return v1

    .line 1362
    :cond_5
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyEvent(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 2266
    invoke-static {p1}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator;->translateKeyCode(I)Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    move-result-object p1

    .line 2268
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mKeyEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;

    .line 2269
    invoke-interface {v1, p1, p2}, Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;->onKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result v1

    or-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1333
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->onKeyEvent(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 1337
    :cond_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isIgnoreKey(I)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 1341
    :cond_1
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 1367
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "KeyEvent.getEventTime() = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1368
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CinemaProActivity.onKeyUp() : KEYCODE="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1369
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    const-string v0, "onKeyUp():[IN]"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1371
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    return v1

    .line 1375
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz v0, :cond_4

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->onKeyEvent(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    return v1

    .line 1379
    :cond_4
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isIgnoreKey(I)Z

    move-result v0

    if-eqz v0, :cond_5

    return v1

    .line 1383
    :cond_5
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .line 1510
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onNewIntent() : E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1511
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setIntent(Landroid/content/Intent;)V

    .line 1512
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->REQUESTED_PERMISSIONS:[Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1513
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1514
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1515
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startStorageAccessPermissionActivity(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    goto :goto_0

    .line 1517
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setup()V

    .line 1521
    :cond_2
    :goto_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_3

    const-string p0, "onNewIntent() : X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final onPause()V
    .locals 3

    .line 1740
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1741
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 1742
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->closeCamera()V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1747
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsPaused:Z

    .line 1749
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCheckAndRequestSelfPermissionsTask:Ljava/lang/Runnable;

    if-eqz v1, :cond_1

    .line 1750
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCheckAndRequestSelfPermissionsTask:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    .line 1752
    iput-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCheckAndRequestSelfPermissionsTask:Ljava/lang/Runnable;

    .line 1755
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectLoadFuture:Ljava/util/concurrent/Future;

    if-eqz v1, :cond_2

    .line 1756
    invoke-interface {v1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 1758
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCancelProjectLoadTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1759
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 1760
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectName()Ljava/lang/String;

    move-result-object v0

    .line 1759
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectLoadFuture:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_3

    .line 1761
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsProjectLoadFailed:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1762
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->saveProjectInfo()V

    :cond_3
    const/4 v0, 0x0

    .line 1764
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsProjectLoadFailed:Z

    .line 1766
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->apply()V

    .line 1768
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isRecording()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1772
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopAudioRecording()V

    .line 1775
    :cond_4
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v1, :cond_5

    const-string v1, "onPause()"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1777
    :cond_5
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_PAUSE:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 1778
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_6

    const-string v1, "onPause() : E"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1779
    :cond_6
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    const-string v2, "CinemaProActivity"

    if-eqz v1, :cond_7

    sget-object v1, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_PAUSE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v2, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleIn(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 1781
    :cond_7
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setActivityForeground(Z)V

    .line 1783
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sonymobile.cinemapro.intent.action.FINISH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 1785
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->REQUESTED_PERMISSIONS:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1786
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1787
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1788
    :cond_8
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->doPause()V

    goto :goto_0

    .line 1790
    :cond_9
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->releaseCamera()V

    .line 1793
    :goto_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_a

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_PAUSE:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v2, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleOut(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 1794
    :cond_a
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_b

    const-string v0, "onPause() : X"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1795
    :cond_b
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_PAUSE:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    .line 1797
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->unRegisterShutDownReceiver()V

    .line 1799
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    if-eqz v0, :cond_c

    .line 1800
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->disableAutoPowerOffTimer()V

    .line 1803
    :cond_c
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method public onRestart()V
    .locals 2

    .line 919
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    const-string v1, "CinemaProActivity"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_RESTART:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleIn(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 920
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onRestart()V

    .line 921
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 925
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_RESTART:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleOut(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    :cond_2
    return-void
.end method

.method public final onResume()V
    .locals 5

    const/4 v0, 0x0

    .line 1679
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsPaused:Z

    const/16 v1, 0xc

    .line 1681
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->checkAndRequestSelfPermissions(I)Z

    move-result v1

    .line 1684
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v2

    if-nez v2, :cond_0

    .line 1685
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void

    .line 1690
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v2

    iput-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    .line 1691
    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v2, :cond_1

    .line 1692
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->registerCameraDeviceCallback()V

    .line 1695
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setIsInShutdownNow(Z)V

    .line 1697
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->registerShutDownReceiver()V

    .line 1699
    sget-object v2, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_RESUME:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 1700
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_2

    const-string v2, "onResume() : E"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1701
    :cond_2
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    const-string v3, "CinemaProActivity"

    if-eqz v2, :cond_3

    sget-object v2, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_RESUME:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v3, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleIn(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 1703
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCameraDevice()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setActivityForeground(Z)V

    if-nez v1, :cond_6

    .line 1707
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 1709
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->clearProjectInfo()V

    .line 1710
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startStorageAccessPermissionActivity(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    goto :goto_0

    .line 1711
    :cond_4
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v1, v2, :cond_5

    .line 1712
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1713
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 1715
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startStorageAccessPermissionActivity(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    goto :goto_0

    .line 1717
    :cond_5
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->doResume()V

    .line 1721
    :cond_6
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.sonymobile.cinemapro.intent.action.LAUNCH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 1723
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    if-eqz v1, :cond_7

    .line 1724
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->enableAutoPowerOffTimer()V

    .line 1727
    :cond_7
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz v1, :cond_8

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isYodoBoard()Z

    move-result v1

    if-nez v1, :cond_8

    .line 1728
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->HIGH_TEMP_WARNING:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 1731
    :cond_8
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_9

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_RESUME:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v3, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleOut(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 1732
    :cond_9
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_a

    const-string v0, "onResume() : X"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1733
    :cond_a
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_RESUME:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    .line 1735
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method public onSearchRequested()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onStart()V
    .locals 2

    .line 908
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    const-string v1, "CinemaProActivity"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_START:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleIn(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 909
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 910
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 914
    :cond_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_START:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleOut(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    :cond_2
    return-void
.end method

.method public onStop()V
    .locals 2

    .line 1190
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    const-string v1, "CinemaProActivity"

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_STOP:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleIn(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    .line 1191
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_STOP:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 1193
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 1195
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->hasDeviceError()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1196
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finishAndRemoveTask()V

    .line 1197
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V

    return-void

    .line 1201
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 1205
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mMarkInMigrationServiceClient:Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->stopMigration()V

    .line 1207
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ACTIVITY_ON_STOP:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    .line 1208
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;->ON_STOP:Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;

    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->logLifeCycleOut(Ljava/lang/String;Lcom/sonymobile/cinemapro/CinemaProActivity$LifeCycleIds;)V

    :cond_3
    return-void
.end method

.method public onStorageMounted()V
    .locals 0

    .line 1103
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->loadProject()V

    return-void
.end method

.method public onUserInteraction()V
    .locals 1

    .line 982
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onUserInteraction()V

    .line 984
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mAutoPowerOffTimer:Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    if-eqz v0, :cond_0

    .line 985
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->restartAutoPowerOffTimer()V

    .line 988
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz p0, :cond_1

    .line 989
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->requestHideToast()V

    :cond_1
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 1540
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 1542
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->hideSystemUi()V

    :cond_0
    return-void
.end method

.method public pauseAudioPlayback()V
    .locals 3

    .line 1844
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.music.musicservicecommand"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1845
    const-string v1, "command"

    const-string v2, "pause"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1848
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 1849
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->muteSound()V

    return-void
.end method

.method public postDelayedEvent(Ljava/lang/Runnable;J)V
    .locals 0

    .line 1090
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public recordButtonStateChanged(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V
    .locals 1

    .line 2275
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$17;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity$17;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public registerAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V
    .locals 0

    .line 2511
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2514
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V

    return-void
.end method

.method public registerCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V
    .locals 0

    .line 2580
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2583
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V

    return-void
.end method

.method public registerFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V
    .locals 0

    .line 2373
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2377
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V

    return-void
.end method

.method public registerHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V
    .locals 0

    .line 2803
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V

    return-void
.end method

.method public registerKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V
    .locals 0

    .line 2451
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mKeyEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V
    .locals 0

    .line 2763
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2767
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    return-void
.end method

.method public registerPoseRotationListener(Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;)V
    .locals 1

    .line 2562
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez v0, :cond_0

    return-void

    .line 2565
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerPoseRotationListener(Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;)V

    .line 2566
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_MONITOR_POSEROTATION:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public registerProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V
    .locals 1

    .line 2527
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez v0, :cond_0

    return-void

    .line 2530
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V

    .line 2531
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsProjectLoadCompleted:Z

    if-eqz p1, :cond_1

    .line 2532
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    :cond_1
    return-void
.end method

.method public registerProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V
    .locals 1

    .line 2814
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    if-eqz v0, :cond_0

    .line 2815
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    .line 2816
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getLastProperExposureGapResult()Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

    move-result-object v0

    .line 2815
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V

    goto :goto_0

    .line 2818
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V

    :goto_0
    return-void
.end method

.method public registerRecordButtonEventListener(Lcom/sonymobile/cinemapro/RecordButtonEventNotifier$RecordButtonEventListener;)V
    .locals 0

    .line 2481
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mRecordButtonEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V
    .locals 0

    .line 2391
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2395
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V

    return-void
.end method

.method public registerRecordingFileSizeChangedListener(Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;)V
    .locals 0

    .line 2492
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2496
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerRecordingFileSizeChangedListener(Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;)V

    return-void
.end method

.method public registerSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V
    .locals 0

    .line 2423
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2427
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V

    return-void
.end method

.method public registerStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V
    .locals 0

    .line 2546
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2549
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V

    return-void
.end method

.method public registerSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V
    .locals 1

    .line 2462
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->isPreviewStateReady()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2463
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;->onFinished()V

    .line 2465
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_1

    return-void

    .line 2468
    :cond_1
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V

    return-void
.end method

.method public registerSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V
    .locals 2

    .line 2409
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mSystemEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    if-eqz p1, :cond_0

    .line 2411
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastBatteryState:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    iget v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastBatteryLevel:I

    invoke-interface {p1, v0, v1}, Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;->onBatteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V

    .line 2412
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastThermalState:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;->onThermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    :cond_0
    return-void
.end method

.method public registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V
    .locals 0

    .line 2441
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUpdateDisplayListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V
    .locals 0

    .line 2792
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V

    return-void
.end method

.method public registerWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V
    .locals 0

    .line 2781
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V

    return-void
.end method

.method public registerZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V
    .locals 0

    .line 2596
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2599
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->registerZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V

    return-void
.end method

.method public reportFullyDrawnOnce()V
    .locals 1

    .line 830
    sget-boolean v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->sIsReportFullyDrawnAlreadyReported:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 831
    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setIsReportFullyDrawnAlreadyReported(Z)V

    .line 832
    const-string v0, "Report fully drawn"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 833
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->reportFullyDrawn()V

    :cond_0
    return-void
.end method

.method public requestCapture(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V
    .locals 3

    .line 2715
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setProjectSettings()V

    .line 2716
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_0

    .line 2717
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v0, v1, v2, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->requestCapture(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V

    .line 2719
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz p1, :cond_1

    .line 2720
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onProjectUpdated(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    :cond_1
    return-void
.end method

.method public requestClearFocus()V
    .locals 2

    .line 2678
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2679
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_CLEAR_FOCUS:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestDismissDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
    .locals 0

    .line 2838
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz p0, :cond_0

    .line 2839
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->dismissMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :cond_0
    return-void
.end method

.method public requestForceTouchFocusMode()V
    .locals 1

    .line 2685
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2686
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->TOUCH_FOCUS:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->setFocusModeToDevice(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V

    :cond_0
    return-void
.end method

.method public requestLaunchRecallSettingsActivity()V
    .locals 2

    .line 2917
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLoadProjectName:Ljava/lang/String;

    .line 2916
    invoke-static {p0, v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->isProjectInfoExists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v0

    .line 2919
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-static {p0, v1, v0}, Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher;->launchRecallSettingsActivity(Landroid/app/Activity;Lcom/sonymobile/cinemapro/setting/UserSettings;Z)V

    .line 2921
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$18;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$18;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    const/16 v1, 0x1a

    .line 2966
    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->addActivityResultListener(ILcom/sonyericsson/cameracommon/activity/OnActivityResultListener;)Z

    return-void
.end method

.method public requestLaunchSaveSettingsActivity()V
    .locals 2

    .line 2971
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/controller/launcher/MrActivityLauncher;->launchSaveSettingsActivity(Landroid/app/Activity;Lcom/sonymobile/cinemapro/setting/UserSettings;)V

    .line 2973
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$19;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$19;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    const/16 v1, 0x19

    .line 2999
    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->addActivityResultListener(ILcom/sonyericsson/cameracommon/activity/OnActivityResultListener;)Z

    return-void
.end method

.method public requestNotifyTouchedPosition(Landroid/graphics/Rect;)V
    .locals 1

    .line 2671
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2672
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_SET_TOUCHED_POSITION:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestPrepareWbCustom()V
    .locals 3

    .line 2845
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_0

    .line 2846
    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_PREPARE_WB_CUSTOM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 2849
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    .line 2850
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onWbCustomPrepareStateChanged(Z)V

    :cond_1
    return-void
.end method

.method public requestProjectPickerActivity()V
    .locals 0

    .line 2751
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startProjectPickerActivityForResult()V

    return-void
.end method

.method public requestScaleDownAnimation()V
    .locals 0

    .line 2648
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz p0, :cond_0

    .line 2649
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->requestScaleDownAnimation()V

    :cond_0
    return-void
.end method

.method public requestScaleUpAnimation()V
    .locals 1

    .line 2640
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->setProjectSettings()V

    .line 2641
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz v0, :cond_0

    .line 2642
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->requestScaleUpAnimation(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    :cond_0
    return-void
.end method

.method public requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
    .locals 1

    .line 2831
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 2832
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V
    .locals 0

    .line 2909
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz p0, :cond_0

    .line 2910
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    :cond_0
    return-void
.end method

.method public requestStartHistogramMonitoring()V
    .locals 2

    .line 2874
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2875
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_MONITOR_HISTOGRAM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestStartRecording(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 2626
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2627
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestStartWbCustom()V
    .locals 2

    .line 2856
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2857
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_WB_CUSTOM_TRIGGER:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestStartZoomChangeMonitoring()V
    .locals 2

    .line 2888
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2889
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_MONITOR_ZOOM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestStopHistogramMonitoring()V
    .locals 2

    .line 2881
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2882
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_MONITOR_HISTOGRAM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestStopRecording()V
    .locals 2

    .line 2633
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2634
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestStopWbCustom()V
    .locals 4

    .line 2863
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2864
    sget-object v2, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_WB_CUSTOM_TRIGGER:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 2867
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz p0, :cond_1

    .line 2868
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onWbCustomPrepareStateChanged(Z)V

    :cond_1
    return-void
.end method

.method public requestStopZoomChangeMonitoring()V
    .locals 2

    .line 2895
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2896
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_MONITOR_ZOOM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public requestSwitchAwbLock(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 2735
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    goto :goto_0

    .line 2737
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :goto_0
    return-void
.end method

.method public requestSwitchCamera()V
    .locals 3

    .line 2692
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_0

    .line 2693
    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_SWITCH_CAMERA:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 2695
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-eqz p0, :cond_1

    .line 2696
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onSwitchCameraStarted()V

    :cond_1
    return-void
.end method

.method public setMarkInFlag(Z)V
    .locals 0

    .line 2756
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p0, :cond_0

    .line 2757
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->setMarkInFlag(Z)V

    :cond_0
    return-void
.end method

.method public setPreviewRequestListener(Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;)V
    .locals 0

    .line 2355
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2359
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->setPreviewRequestListener(Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;)V

    return-void
.end method

.method public setRequestToastListener(Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;)V
    .locals 0

    .line 2364
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2368
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->setToastRequestListener(Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;)V

    return-void
.end method

.method public startStorageAccessPermissionActivity(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    .line 1094
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsAccessPermissionRequesting:Z

    if-nez v0, :cond_0

    .line 1096
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->newIntent(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x18

    .line 1097
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startActivityForResult(Landroid/content/Intent;I)V

    const/4 p1, 0x1

    .line 1098
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mIsAccessPermissionRequesting:Z

    :cond_0
    return-void
.end method

.method public terminateApplication()V
    .locals 0

    .line 561
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finish()V

    return-void
.end method

.method public thermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 1

    .line 2229
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mLastThermalState:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    .line 2230
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$14;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity$14;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public unregisterAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V
    .locals 0

    .line 2519
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2522
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V

    return-void
.end method

.method public unregisterCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V
    .locals 0

    .line 2588
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2591
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V

    return-void
.end method

.method public unregisterFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V
    .locals 0

    .line 2382
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2386
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V

    return-void
.end method

.method public unregisterHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V
    .locals 0

    .line 2808
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V

    return-void
.end method

.method public unregisterKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V
    .locals 0

    .line 2456
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mKeyEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V
    .locals 0

    .line 2772
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2776
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    return-void
.end method

.method public unregisterPoseRotationListener(Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;)V
    .locals 1

    .line 2571
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez v0, :cond_0

    return-void

    .line 2574
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterPoseRotationListener(Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;)V

    .line 2575
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_MONITOR_POSEROTATION:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public unregisterProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V
    .locals 0

    .line 2538
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2541
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V

    return-void
.end method

.method public unregisterProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V
    .locals 0

    .line 2826
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V

    return-void
.end method

.method public unregisterRecordButtonEventListener(Lcom/sonymobile/cinemapro/RecordButtonEventNotifier$RecordButtonEventListener;)V
    .locals 0

    .line 2486
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mRecordButtonEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V
    .locals 0

    .line 2400
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2404
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V

    return-void
.end method

.method public unregisterRecordingFileSizeChangedListener(Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;)V
    .locals 0

    .line 2502
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2506
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterRecordingFileSizeChangedListener(Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;)V

    return-void
.end method

.method public unregisterSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V
    .locals 0

    .line 2432
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2436
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V

    return-void
.end method

.method public unregisterStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V
    .locals 0

    .line 2554
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2557
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V

    return-void
.end method

.method public unregisterSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V
    .locals 0

    .line 2473
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2476
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V

    return-void
.end method

.method public unregisterSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V
    .locals 0

    .line 2418
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mSystemEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V
    .locals 0

    .line 2446
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mUpdateDisplayListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V
    .locals 0

    .line 2798
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V

    return-void
.end method

.method public unregisterWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V
    .locals 0

    .line 2786
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V

    return-void
.end method

.method public unregisterZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V
    .locals 0

    .line 2604
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mViewBinder:Lcom/sonymobile/cinemapro/view/ViewBinder;

    if-nez p0, :cond_0

    return-void

    .line 2607
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->unregisterZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V

    return-void
.end method

.method public updateDisplay()V
    .locals 1

    .line 2254
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProActivity$16;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$16;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
