.class public Lcom/sonymobile/cinemapro/view/ViewBinder;
.super Ljava/lang/Object;
.source "ViewBinder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickPositiveListenerImpl;,
        Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickNegativeListenerImpl;,
        Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnCancelListenerImpl;,
        Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnDismissListenerImpl;,
        Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnOpenListenerImpl;
    }
.end annotation


# static fields
.field private static final MSG_SHOW_STORAGE_FULL_DIALOG:I = 0x1

.field private static final SHOW_STORAGE_FULL_DIALOG_DELAY_MS:I = 0x7d0


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private final mAwbLockStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mCaptureSessionListener:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mFocusInfoCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mHistogramChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mMessageDialogController:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

.field private final mMessageDialogListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mPoseRotationListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;",
            ">;"
        }
    .end annotation
.end field

.field private mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

.field private final mProjectInfoListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mProperExposureGapChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mRecordingEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mRecordingFileSizeChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mSettingValueChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mShowStorageFullDialogHandler:Landroid/os/Handler;

.field private final mStorageStateChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mSwitchCameraListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;",
            ">;"
        }
    .end annotation
.end field

.field private mToastRequestListener:Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;

.field private final mWbCustomPrepareStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mWbCustomStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mZoomChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmAwbLockStateChangedListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mAwbLockStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCaptureSessionListener(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mCaptureSessionListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusInfoCallbacks(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mFocusInfoCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHistogramChangedListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mHistogramChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMessageDialogController(Lcom/sonymobile/cinemapro/view/ViewBinder;)Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mMessageDialogController:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMessageDialogListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mMessageDialogListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPoseRotationListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPoseRotationListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProjectInfoListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mProjectInfoListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProperExposureGapChangedListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mProperExposureGapChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRecordingEventListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mRecordingEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRecordingFileSizeChangedListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mRecordingFileSizeChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettingValueChangedListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mSettingValueChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageStateChangedListener(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mStorageStateChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSwitchCameraListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mSwitchCameraListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWbCustomPrepareStateChangedListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mWbCustomPrepareStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWbCustomStateChangedListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mWbCustomStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmZoomChangedListener(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mZoomChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 9

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mFocusInfoCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 64
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPoseRotationListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 67
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mRecordingEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 70
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mSettingValueChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 73
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mMessageDialogListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 76
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mSwitchCameraListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 79
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mAwbLockStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 82
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mProjectInfoListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 85
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mStorageStateChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 88
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mWbCustomStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 91
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mWbCustomPrepareStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 94
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mProperExposureGapChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 97
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mCaptureSessionListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 100
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mRecordingFileSizeChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 103
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mHistogramChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 106
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mZoomChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 124
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mActivity:Landroid/app/Activity;

    .line 126
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    .line 128
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 130
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/view/ViewBinder$1;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder$1;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mShowStorageFullDialogHandler:Landroid/os/Handler;

    .line 143
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    new-instance v4, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickPositiveListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v4, p0, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickPositiveListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickPositiveListenerImpl-IA;)V

    new-instance v5, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickNegativeListenerImpl;

    invoke-direct {v5, p0, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickNegativeListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickNegativeListenerImpl-IA;)V

    new-instance v6, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnCancelListenerImpl;

    invoke-direct {v6, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnCancelListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnCancelListenerImpl-IA;)V

    new-instance v7, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnDismissListenerImpl;

    invoke-direct {v7, p0, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnDismissListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnDismissListenerImpl-IA;)V

    new-instance v8, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnOpenListenerImpl;

    invoke-direct {v8, p0, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnOpenListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnOpenListenerImpl-IA;)V

    move-object v2, v0

    move-object v3, p1

    invoke-direct/range {v2 .. v8}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;-><init>(Landroid/app/Activity;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnCancelListener;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnOpenListener;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mMessageDialogController:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    return-void
.end method

.method private runOnUiThread(Ljava/lang/Runnable;)V
    .locals 0

    .line 943
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public dismissMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
    .locals 1

    .line 496
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$5;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$5;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public hideBlackScreen()V
    .locals 0

    .line 568
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

    if-eqz p0, :cond_0

    .line 569
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;->onHideBlackScreenRequested()V

    :cond_0
    return-void
.end method

.method public hideSurface()V
    .locals 0

    .line 556
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

    if-eqz p0, :cond_0

    .line 557
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;->onHideSurfaceRequested()V

    :cond_0
    return-void
.end method

.method public isMessageDialogOpened()Z
    .locals 0

    .line 890
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mMessageDialogController:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->isOpened()Z

    move-result p0

    return p0
.end method

.method public onAwbLockStateChanged()V
    .locals 1

    .line 726
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$19;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$19;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCaptureRequested()V
    .locals 1

    .line 845
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$28;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$28;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onClickMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;I)V
    .locals 1

    .line 516
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$7;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder$7;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;I)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDismissMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 1

    .line 527
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$8;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$8;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onFocusRangeChanged(IZ)V
    .locals 1

    .line 610
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$9;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder$9;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;IZ)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V
    .locals 1

    .line 859
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$29;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$29;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onMaxDurationReached()V
    .locals 2

    .line 677
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MAX_DURATION_REACHED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 678
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$15;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$15;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onMaxFileSizeReached()V
    .locals 2

    .line 689
    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MAX_FILESIZE_REACHED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 690
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$16;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$16;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onMessageDialogOpened(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 1

    .line 505
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$6;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$6;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 1

    .line 622
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$10;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder$10;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 748
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$21;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$21;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProjectLoadFailed()V
    .locals 1

    .line 770
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$23;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$23;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProjectLoadStarted()V
    .locals 1

    .line 737
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$20;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$20;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProjectUpdated(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 759
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$22;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$22;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 1

    .line 830
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$27;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$27;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onRecordingFailed()V
    .locals 1

    .line 666
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$14;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$14;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onRecordingFileSizeChanged(J)V
    .locals 1

    .line 468
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder$3;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;J)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onRecordingProgressChanged(J)V
    .locals 1

    .line 655
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$13;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder$13;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;J)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 1

    .line 437
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$2;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$2;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStartRecording()V
    .locals 1

    .line 633
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$11;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$11;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStopRecording()V
    .locals 1

    .line 644
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$12;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$12;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStorageErrorDetected(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;Z)V
    .locals 2

    .line 902
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onStorageErrorDetected: StorageType = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", StorageState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 904
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/view/ViewBinder$31;->$SwitchMap$com$sonyericsson$cameracommon$storage$Storage$StorageState:[I

    invoke-virtual {p2}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->ordinal()I

    move-result p2

    aget p2, v0, p2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_6

    const/4 p3, 0x2

    if-eq p2, p3, :cond_4

    const/4 p3, 0x3

    if-eq p2, p3, :cond_3

    const/4 p3, 0x4

    if-eq p2, p3, :cond_3

    const/4 p3, 0x5

    if-eq p2, p3, :cond_1

    goto :goto_1

    .line 926
    :cond_1
    sget-object p2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, p2, :cond_2

    .line 927
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_UNAVAILABLE_FATAL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array p2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_1

    .line 928
    :cond_2
    sget-object p2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, p2, :cond_8

    .line 929
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_UNAVAILABLE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array p2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_1

    .line 923
    :cond_3
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_UNAVAILABLE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array p2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_1

    .line 914
    :cond_4
    sget-object p2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, p2, :cond_5

    .line 915
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_UNAVAILABLE_FATAL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array p2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_1

    .line 916
    :cond_5
    sget-object p2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, p2, :cond_8

    .line 917
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNMOUNTED_SD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array p2, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_1

    .line 906
    :cond_6
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mShowStorageFullDialogHandler:Landroid/os/Handler;

    invoke-virtual {p2, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p2

    if-nez p2, :cond_8

    .line 907
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mShowStorageFullDialogHandler:Landroid/os/Handler;

    .line 908
    invoke-virtual {p2, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    if-eqz p3, :cond_7

    goto :goto_0

    :cond_7
    const/16 v1, 0x7d0

    .line 910
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mShowStorageFullDialogHandler:Landroid/os/Handler;

    int-to-long p2, v1

    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_8
    :goto_1
    return-void
.end method

.method public onStorageMounted()V
    .locals 2

    .line 781
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mShowStorageFullDialogHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 782
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mShowStorageFullDialogHandler:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method public onStorageUnmounted()V
    .locals 1

    .line 787
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$24;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$24;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSwitchCameraFinished()V
    .locals 1

    .line 715
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$18;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$18;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onSwitchCameraStarted()V
    .locals 1

    .line 704
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$17;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/ViewBinder$17;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onWbCustomPrepareStateChanged(Z)V
    .locals 1

    .line 815
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$26;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$26;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Z)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onWbCustomStateChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;)V
    .locals 1

    .line 801
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$25;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$25;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onZoomChanged(F)V
    .locals 1

    .line 874
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$30;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$30;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;F)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public registerAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V
    .locals 0

    .line 265
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mAwbLockStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V
    .locals 0

    .line 406
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mCaptureSessionListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V
    .locals 0

    .line 175
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mFocusInfoCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V
    .locals 0

    .line 387
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mHistogramChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V
    .locals 0

    .line 229
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mMessageDialogListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerPoseRotationListener(Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;)V
    .locals 0

    .line 314
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPoseRotationListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V
    .locals 0

    .line 283
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mProjectInfoListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 0

    .line 366
    invoke-interface {p1, p2}, Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;->onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V

    .line 367
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mProperExposureGapChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V
    .locals 0

    .line 193
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mRecordingEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerRecordingFileSizeChangedListener(Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;)V
    .locals 0

    .line 454
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mRecordingFileSizeChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mSettingValueChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V
    .locals 0

    .line 301
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mStorageStateChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V
    .locals 0

    .line 247
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mSwitchCameraListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V
    .locals 0

    .line 346
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mWbCustomPrepareStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V
    .locals 0

    .line 327
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mWbCustomStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V
    .locals 0

    .line 424
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mZoomChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public requestCheckEvfPreparationRetrying()V
    .locals 0

    .line 538
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

    if-eqz p0, :cond_0

    .line 539
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;->onCheckEvfPreparationRetryingRequested()V

    :cond_0
    return-void
.end method

.method public requestHideToast()V
    .locals 0

    .line 604
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mToastRequestListener:Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;

    if-eqz p0, :cond_0

    .line 605
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;->onHideToastRequested()V

    :cond_0
    return-void
.end method

.method public requestResizeEvfScope(Landroid/graphics/Rect;)V
    .locals 0

    .line 544
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

    if-eqz p0, :cond_0

    .line 545
    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;->onResizeEvfScopeRequested(Landroid/graphics/Rect;)V

    :cond_0
    return-void
.end method

.method public requestScaleDownAnimation()V
    .locals 0

    .line 586
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

    if-eqz p0, :cond_0

    .line 587
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;->onScaleDownAnimationRequested()V

    :cond_0
    return-void
.end method

.method public requestScaleUpAnimation(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0

    .line 577
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

    if-eqz p0, :cond_0

    .line 578
    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;->onScaleUpAnimationRequested(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    :cond_0
    return-void
.end method

.method public requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V
    .locals 0

    .line 595
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mToastRequestListener:Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;

    if-eqz p0, :cond_0

    .line 596
    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;->onShowToastRequested(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    :cond_0
    return-void
.end method

.method public setPreviewRequestListener(Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

    return-void
.end method

.method public setToastRequestListener(Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mToastRequestListener:Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;

    return-void
.end method

.method public showBlackScreen()V
    .locals 0

    .line 562
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

    if-eqz p0, :cond_0

    .line 563
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;->onShowBlackScreenRequested()V

    :cond_0
    return-void
.end method

.method public varargs showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V
    .locals 1

    .line 480
    new-instance v0, Lcom/sonymobile/cinemapro/view/ViewBinder$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder$4;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showSurface()V
    .locals 0

    .line 550
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPreviewRequestListener:Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;

    if-eqz p0, :cond_0

    .line 551
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;->onShowSurfaceRequested()V

    :cond_0
    return-void
.end method

.method public unregisterAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V
    .locals 0

    .line 274
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mAwbLockStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V
    .locals 0

    .line 415
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mCaptureSessionListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V
    .locals 0

    .line 184
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mFocusInfoCallbacks:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V
    .locals 0

    .line 397
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mHistogramChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V
    .locals 0

    .line 238
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mMessageDialogListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterPoseRotationListener(Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;)V
    .locals 0

    .line 318
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mPoseRotationListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V
    .locals 0

    .line 292
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mProjectInfoListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V
    .locals 0

    .line 377
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mProperExposureGapChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V
    .locals 0

    .line 202
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mRecordingEventListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterRecordingFileSizeChangedListener(Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;)V
    .locals 0

    .line 464
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mRecordingFileSizeChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V
    .locals 0

    .line 220
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mSettingValueChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V
    .locals 0

    .line 310
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mStorageStateChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V
    .locals 0

    .line 256
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mSwitchCameraListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V
    .locals 0

    .line 356
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mWbCustomPrepareStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V
    .locals 0

    .line 336
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mWbCustomStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V
    .locals 0

    .line 433
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder;->mZoomChangedListener:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
