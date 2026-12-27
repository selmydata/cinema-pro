.class public Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
.super Landroidx/fragment/app/Fragment;
.source "ViewFinderFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$EvfLifeCycleCallback;,
        Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CaptureSessionListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ViewFinder"

.field public static final TRANSITION_ANIMATION_DURATION_MILLIS:I = 0x1f4


# instance fields
.field private mAnimation:Landroid/view/animation/Animation;

.field private mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private final mCaptureSessionListenerImpl:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CaptureSessionListenerImpl;

.field private final mCheckEvfPreparationTask:Ljava/lang/Runnable;

.field private final mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;

.field private mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

.field private final mEvfLifeCycleCallback:Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

.field private final mHandler:Landroid/os/Handler;

.field private volatile mIsRecording:Z

.field private mIsScaleUpCompleted:Z

.field private volatile mIsWbCustomPrepared:Z

.field private mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

.field private final mMainHandler:Landroid/os/Handler;

.field private mMessage:Lcom/sonymobile/cinemapro/Messageable;

.field private mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

.field private final mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;

.field private final mRequestToastListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;

.field private final mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;

.field private final mSwitchCameraListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;

.field private final mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;

.field private mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

.field private mToastView:Lcom/sonymobile/cinemapro/view/toast/ToastView;

.field private mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

.field private mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

.field private final mWbCustomPrepareStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;

.field private mZoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsRecording(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsRecording:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmAnimation(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Landroid/view/animation/Animation;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsScaleUpCompleted(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsScaleUpCompleted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsWbCustomPrepared(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsWbCustomPrepared:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplySettingsValueToViews(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->applySettingsValueToViews()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdisableTouchAutoFocusView(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->disableTouchAutoFocusView()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideSurface(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->hideSurface()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhideToast(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->hideToast()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misEvfPrepared(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->isEvfPrepared()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyOnEvfFinalized(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->notifyOnEvfFinalized()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyOnEvfPrepared(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->notifyOnEvfPrepared()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetZoomEnabled(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->setZoomEnabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowToast(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->showToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mswitchTouchAutoFocusView(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->switchTouchAutoFocusView()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtransitionFrame(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->transitionFrame(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateDispItem(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateDispItem(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateFrameLines(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateFrameLines(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateGridLines(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateGridLines(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateHistogram(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateHistogram(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTouchAutoFocus(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateTouchAutoFocus()V

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 85
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 91
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    .line 93
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$EvfLifeCycleCallback;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$EvfLifeCycleCallback;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$EvfLifeCycleCallback-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvfLifeCycleCallback:Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

    .line 95
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;

    invoke-direct {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;

    .line 98
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;

    invoke-direct {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;

    .line 101
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;

    invoke-direct {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSwitchCameraListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;

    .line 104
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;

    invoke-direct {v1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mRequestToastListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;

    .line 107
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;

    .line 110
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mWbCustomPrepareStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;

    .line 113
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CaptureSessionListenerImpl;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CaptureSessionListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CaptureSessionListenerImpl-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCaptureSessionListenerImpl:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CaptureSessionListenerImpl;

    .line 116
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mMainHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    .line 126
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsScaleUpCompleted:Z

    .line 140
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mHandler:Landroid/os/Handler;

    .line 142
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsWbCustomPrepared:Z

    .line 144
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsRecording:Z

    .line 150
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;

    invoke-direct {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl-IA;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;

    .line 881
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$6;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$6;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCheckEvfPreparationTask:Ljava/lang/Runnable;

    return-void
.end method

.method private adjustPositionViewFinderItems(Z)V
    .locals 4

    .line 817
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 823
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090274

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    .line 825
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    if-eqz p1, :cond_1

    const v2, 0x7f09020d

    goto :goto_0

    :cond_1
    const v2, 0x7f09020c

    .line 828
    :goto_0
    iput v2, v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    .line 829
    iput v2, v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->startToStart:I

    .line 830
    iput v2, v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->endToEnd:I

    .line 832
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 835
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 836
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 837
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 838
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f090122

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    .line 839
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 842
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 845
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->isDispItemEnabled()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 846
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_3

    const p0, 0x7f07019d

    .line 848
    invoke-virtual {v3, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_1

    :cond_3
    const p0, 0x7f07019c

    .line 851
    invoke-virtual {v3, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    goto :goto_1

    :cond_4
    const p0, 0x7f07019b

    .line 855
    invoke-virtual {v3, p0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    :goto_1
    int-to-float p0, p0

    float-to-int p0, p0

    .line 857
    invoke-virtual {v2, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    .line 858
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private applySettingsValueToViews()V
    .locals 1

    .line 862
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateMeteredManual(Landroid/view/View;)V

    .line 863
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateZoomSlider(Landroid/view/View;)V

    .line 864
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsRecording:Z

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->adjustPositionViewFinderItems(Z)V

    return-void
.end method

.method private cancelCheckEvfPreparationTask()V
    .locals 1

    .line 526
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mMainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCheckEvfPreparationTask:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private disableTouchAutoFocusView()V
    .locals 1

    .line 664
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090240

    .line 668
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    const/16 v0, 0x8

    .line 669
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setVisibility(I)V

    const/4 v0, 0x0

    .line 670
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setCallback(Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;)V

    .line 671
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->removeChild()V

    return-void
.end method

.method private enableTouchAutoFocusView()V
    .locals 2

    .line 641
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f090240

    .line 645
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    const/4 v1, 0x0

    .line 646
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setVisibility(I)V

    const/4 v1, 0x0

    .line 647
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setCallback(Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;)V

    .line 648
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$5;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$5;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setCallback(Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;)V

    return-void
.end method

.method private hideSurface()V
    .locals 1

    .line 479
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/sonymobile/cameracommon/evf/Evf;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 480
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {p0}, Lcom/sonymobile/cameracommon/evf/Evf;->hide()V

    :cond_0
    return-void
.end method

.method private hideToast()V
    .locals 0

    .line 682
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mToastView:Lcom/sonymobile/cinemapro/view/toast/ToastView;

    if-nez p0, :cond_0

    return-void

    .line 685
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/toast/ToastView;->hide()V

    return-void
.end method

.method private isDispItemEnabled()Z
    .locals 5

    .line 701
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DISP:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    .line 704
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/animation/Animation;->hasStarted()Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    .line 707
    :goto_0
    sget-object v4, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    if-eq v0, v4, :cond_1

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsWbCustomPrepared:Z

    if-nez p0, :cond_1

    if-nez v1, :cond_1

    return v2

    :cond_1
    return v3
.end method

.method private isEvfPrepared()Z
    .locals 0

    .line 878
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static logPerformance(Ljava/lang/String;)V
    .locals 3

    .line 155
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[PERFORMANCE] [TIME = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 156
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] [ViewFinder] ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 158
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

    .line 155
    const-string v0, "TraceLog"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static newInstance()Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;
    .locals 1

    .line 147
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;-><init>()V

    return-object v0
.end method

.method private notifyOnEvfFinalized()V
    .locals 0

    .line 505
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    if-eqz p0, :cond_0

    .line 506
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable;->notifyOnEvfFinalized()V

    :cond_0
    return-void
.end method

.method private notifyOnEvfPrepared()V
    .locals 2

    .line 485
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {v0}, Lcom/sonymobile/cameracommon/evf/Evf;->asSurface()Landroid/view/Surface;

    move-result-object v0

    .line 486
    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    .line 487
    const-string p0, "notifyOnEvfPrepared : Evf does not hold a physical surface yet."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 492
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    if-eqz v0, :cond_1

    .line 493
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/PreviewRequestable;->notifyOnEvfPrepared(Lcom/sonymobile/cameracommon/evf/Evf;)V

    .line 496
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 497
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090240

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    .line 498
    invoke-interface {v1}, Lcom/sonymobile/cameracommon/evf/Evf;->asView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    .line 499
    invoke-interface {p0}, Lcom/sonymobile/cameracommon/evf/Evf;->asView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    .line 498
    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setPreviewSize(II)V

    :cond_2
    return-void
.end method

.method private removeSurface()V
    .locals 2

    .line 511
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    if-eqz v0, :cond_0

    .line 512
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09020c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 513
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {p0}, Lcom/sonymobile/cameracommon/evf/Evf;->asView()Landroid/view/View;

    move-result-object p0

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    .line 515
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private resizeEvfScope(Landroid/graphics/Rect;)Z
    .locals 4

    .line 448
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {v0}, Lcom/sonymobile/cameracommon/evf/Evf;->getSurfaceSize()Landroid/util/Size;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 449
    new-instance v1, Landroid/util/Size;

    .line 450
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/util/Size;-><init>(II)V

    .line 449
    invoke-virtual {v0, v1}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 451
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "invoke: surfaceSize: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "; Skipped because given size equals current size"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 456
    :cond_0
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800033

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 461
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {v1}, Lcom/sonymobile/cameracommon/evf/Evf;->asView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    invoke-interface {p0, v0, p1}, Lcom/sonymobile/cameracommon/evf/Evf;->setFixedSurfaceSize(II)V

    const/4 p0, 0x1

    return p0
.end method

.method private retryToCheckEvfPreparationDelayed()V
    .locals 3

    .line 521
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->cancelCheckEvfPreparationTask()V

    .line 522
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mMainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCheckEvfPreparationTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private setZoomEnabled(Z)V
    .locals 2

    .line 802
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f09029e

    .line 807
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 808
    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p1, :cond_1

    .line 810
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStartZoomChangeMonitoring()V

    goto :goto_0

    .line 812
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStopZoomChangeMonitoring()V

    :goto_0
    return-void
.end method

.method private showSurface()V
    .locals 1

    .line 473
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/sonymobile/cameracommon/evf/Evf;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    .line 474
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {p0}, Lcom/sonymobile/cameracommon/evf/Evf;->show()V

    :cond_0
    return-void
.end method

.method private showToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V
    .locals 1

    .line 675
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mToastView:Lcom/sonymobile/cinemapro/view/toast/ToastView;

    if-nez v0, :cond_0

    .line 676
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/toast/ToastView;->inflate(Landroid/app/Activity;)Lcom/sonymobile/cinemapro/view/toast/ToastView;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mToastView:Lcom/sonymobile/cinemapro/view/toast/ToastView;

    .line 678
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mToastView:Lcom/sonymobile/cinemapro/view/toast/ToastView;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/toast/ToastView;->show(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    return-void
.end method

.method private startAnimation(ZLjava/lang/Runnable;)V
    .locals 1

    const/16 v0, 0x1f4

    .line 530
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->startAnimation(ZLjava/lang/Runnable;I)V

    return-void
.end method

.method private startAnimation(ZLjava/lang/Runnable;I)V
    .locals 11

    .line 535
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/animation/Animation;->hasStarted()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 536
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "already start animation"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 539
    :cond_1
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;ZLjava/lang/Runnable;)V

    .line 561
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f09020c

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 562
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const v4, 0x7f09020d

    invoke-virtual {v3, v4}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 564
    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    if-lez v4, :cond_4

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    if-gtz v4, :cond_2

    goto/16 :goto_1

    .line 569
    :cond_2
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr p2, v4

    .line 570
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v3, v1

    .line 574
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v4, 0x7f090275

    invoke-virtual {v1, v4}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 575
    const-string v4, "scaleY"

    const-string v5, "scaleX"

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz p1, :cond_3

    .line 576
    new-array p1, v6, [F

    aput v9, p1, v8

    aput p2, p1, v7

    invoke-static {v5, p1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p1

    .line 577
    new-array v5, v6, [F

    aput v9, v5, v8

    aput v3, v5, v7

    invoke-static {v4, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    .line 578
    invoke-virtual {v1, v9}, Landroid/view/View;->setPivotX(F)V

    .line 579
    invoke-virtual {v1, v9}, Landroid/view/View;->setPivotY(F)V

    .line 580
    new-instance v5, Landroid/view/animation/ScaleAnimation;

    invoke-direct {v5, v9, p2, v9, v3}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    iput-object v5, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    goto :goto_0

    .line 582
    :cond_3
    new-array p1, v6, [F

    aput p2, p1, v8

    aput v9, p1, v7

    invoke-static {v5, p1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p1

    .line 583
    new-array v5, v6, [F

    aput v3, v5, v8

    aput v9, v5, v7

    invoke-static {v4, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    .line 584
    invoke-virtual {v1, p2}, Landroid/view/View;->setPivotX(F)V

    .line 585
    invoke-virtual {v1, v3}, Landroid/view/View;->setPivotY(F)V

    .line 586
    new-instance v5, Landroid/view/animation/ScaleAnimation;

    invoke-direct {v5, p2, v9, v3, v9}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    iput-object v5, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    .line 588
    :goto_0
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    int-to-long v9, p3

    invoke-virtual {p2, v9, v10}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 589
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    invoke-virtual {p2, v7}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 590
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    invoke-virtual {p2, v8}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 591
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    invoke-virtual {p2, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 592
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    invoke-virtual {p2, p0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 594
    new-array p0, v6, [Landroid/animation/PropertyValuesHolder;

    aput-object p1, p0, v8

    aput-object v4, p0, v7

    .line 595
    invoke-static {v1, p0}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p0

    .line 596
    invoke-virtual {p0, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 597
    invoke-virtual {p0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    .line 565
    :cond_4
    :goto_1
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private switchTouchAutoFocusView()V
    .locals 3

    .line 626
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    .line 627
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 628
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 629
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne v0, v2, :cond_0

    .line 630
    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isFocusSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 631
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->enableTouchAutoFocusView()V

    goto :goto_0

    .line 633
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->disableTouchAutoFocusView()V

    :goto_0
    return-void
.end method

.method private transitionFrame(Z)V
    .locals 2

    .line 601
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsRecording:Z

    .line 602
    const-class v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    .line 603
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 604
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 605
    const-string v1, "ControlFrameFragment"

    invoke-virtual {p0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v1

    if-eqz p1, :cond_0

    if-eqz v1, :cond_1

    .line 609
    new-instance p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;-><init>()V

    const p1, 0x7f0900ba

    .line 610
    invoke-virtual {v0, p1, p0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p0, 0x0

    .line 611
    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 612
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    goto :goto_0

    .line 615
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->popBackStack()V

    if-eqz v1, :cond_1

    .line 617
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_1
    :goto_0
    return-void
.end method

.method private updateDispItem(Z)V
    .locals 1

    .line 689
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 692
    :cond_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->adjustPositionViewFinderItems(Z)V

    .line 693
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateGridLines(Landroid/view/View;)V

    .line 694
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateFrameLines(Landroid/view/View;)V

    .line 695
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateMeteredManual(Landroid/view/View;)V

    .line 696
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateHistogram(Landroid/view/View;)V

    .line 697
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateZoomSlider(Landroid/view/View;)V

    return-void
.end method

.method private updateFrameLines(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090107

    .line 719
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;

    .line 720
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    .line 722
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->isDispItemEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    if-eq v0, p0, :cond_1

    .line 723
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->getAspectRatio()F

    move-result p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->setAspectRatio(F)V

    const/4 p0, 0x0

    .line 724
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x4

    .line 726
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private updateGridLines(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 735
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    const v0, 0x7f090112

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/GridLineView;

    .line 736
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    .line 738
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->isDispItemEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    if-eq v0, p0, :cond_1

    const/4 p0, 0x0

    .line 739
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/GridLineView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x4

    .line 741
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/GridLineView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private updateHistogram(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 750
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object p1

    const v0, 0x7f090121

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/HistogramView;

    .line 751
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->HISTOGRAM:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    if-eqz p1, :cond_2

    .line 754
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->isDispItemEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    if-eq v0, v1, :cond_1

    const/4 v0, 0x0

    .line 755
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->setVisibility(I)V

    .line 756
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p0, :cond_2

    .line 757
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStartHistogramMonitoring()V

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    .line 760
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->setVisibility(I)V

    .line 761
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p0, :cond_2

    .line 762
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStopHistogramMonitoring()V

    :cond_2
    :goto_0
    return-void
.end method

.method private updateMeteredManual(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 773
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->METERED_MANUAL:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 774
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    const v1, 0x7f09015e

    .line 776
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;

    .line 777
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->isDispItemEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    if-eq v0, p0, :cond_1

    const/4 p0, 0x0

    .line 778
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/16 p0, 0x8

    .line 780
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private updateTouchAutoFocus()V
    .locals 3

    .line 868
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 871
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090240

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    .line 872
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_2

    .line 873
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsWbCustomPrepared:Z

    if-eqz p0, :cond_1

    const/4 p0, 0x4

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private updateZoomSlider(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x7f09029e

    .line 789
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 790
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 791
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 792
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 793
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->isDispItemEnabled()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 794
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    .line 795
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/16 p0, 0x8

    .line 797
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 243
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 244
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p1, :cond_0

    .line 245
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    :cond_0
    return-void
.end method

.method public onCheckEvfPreparationRetryingRequested()V
    .locals 0

    .line 410
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->retryToCheckEvfPreparationDelayed()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    .line 166
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    .line 167
    instance-of v0, p3, Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 168
    move-object v0, p3

    check-cast v0, Lcom/sonymobile/cinemapro/CameraAccessor;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 169
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    .line 170
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$RecordingEventListenerImpl;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V

    .line 171
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    .line 172
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSwitchCameraListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    .line 173
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V

    .line 174
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSwitchCameraListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V

    .line 175
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mWbCustomPrepareStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V

    .line 177
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCaptureSessionListenerImpl:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CaptureSessionListenerImpl;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V

    .line 180
    :cond_0
    instance-of v0, p3, Lcom/sonymobile/cinemapro/SystemEventNotifier;

    if-eqz v0, :cond_1

    .line 181
    move-object v0, p3

    check-cast v0, Lcom/sonymobile/cinemapro/SystemEventNotifier;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    .line 182
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    .line 183
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->registerSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    .line 186
    :cond_1
    instance-of v0, p3, Lcom/sonymobile/cinemapro/PreviewRequestable;

    if-eqz v0, :cond_2

    .line 187
    move-object v0, p3

    check-cast v0, Lcom/sonymobile/cinemapro/PreviewRequestable;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    .line 188
    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/PreviewRequestable;->setPreviewRequestListener(Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;)V

    .line 191
    :cond_2
    instance-of v0, p3, Lcom/sonymobile/cinemapro/Messageable;

    if-eqz v0, :cond_3

    .line 192
    move-object v0, p3

    check-cast v0, Lcom/sonymobile/cinemapro/Messageable;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mMessage:Lcom/sonymobile/cinemapro/Messageable;

    .line 193
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mRequestToastListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    .line 194
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mMessage:Lcom/sonymobile/cinemapro/Messageable;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mRequestToastListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/Messageable;->setRequestToastListener(Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;)V

    .line 197
    :cond_3
    instance-of v0, p3, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz v0, :cond_4

    .line 198
    move-object v0, p3

    check-cast v0, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    :cond_4
    const v0, 0x7f0c0072

    const/4 v1, 0x0

    .line 201
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f09020c

    .line 203
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 205
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->registerCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;Landroid/os/Handler;)V

    .line 208
    instance-of v0, p3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v1, 0x7f090121

    const v2, 0x7f09015e

    if-eqz v0, :cond_5

    .line 209
    move-object v0, p3

    check-cast v0, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 211
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 210
    invoke-interface {v0, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 212
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 213
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 212
    invoke-interface {v0, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 216
    :cond_5
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_6

    const-string v0, "new Evf : E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 217
    :cond_6
    invoke-static {}, Lcom/sonymobile/cameracommon/evf/Evf$EvfFactory;->generate()Lcom/sonymobile/cameracommon/evf/Evf;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    .line 218
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_7

    const-string v0, "new Evf : X"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 220
    :cond_7
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvfLifeCycleCallback:Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;

    invoke-interface {v0, v3}, Lcom/sonymobile/cameracommon/evf/Evf;->setLifeCycleCallback(Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;)V

    .line 221
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {v0, p3}, Lcom/sonymobile/cameracommon/evf/Evf;->onCreate(Landroid/content/Context;)V

    .line 223
    sget-boolean p3, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p3, :cond_8

    const-string p3, "addView(Evf) : E"

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 224
    :cond_8
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {p3}, Lcom/sonymobile/cameracommon/evf/Evf;->asView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 225
    sget-boolean p2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p2, :cond_9

    const-string p2, "addView(Evf) : X"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 228
    :cond_9
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;

    .line 229
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->setCameraAccessor(Lcom/sonymobile/cinemapro/CameraAccessor;)V

    .line 231
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/HistogramView;

    .line 232
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->setCameraAccessor(Lcom/sonymobile/cinemapro/CameraAccessor;)V

    .line 234
    new-instance p2, Lcom/sonymobile/cinemapro/controller/ZoomController;

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-direct {p2, p3}, Lcom/sonymobile/cinemapro/controller/ZoomController;-><init>(Lcom/sonymobile/cinemapro/CameraAccessor;)V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mZoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    const p2, 0x7f09029e

    .line 235
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    .line 236
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mZoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    invoke-virtual {p2, p3, v0, p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->init(Lcom/sonymobile/cinemapro/controller/ZoomController;Lcom/sonymobile/cinemapro/CameraAccessor;Lcom/sonymobile/cinemapro/KeyEventNotifier;)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 4

    .line 295
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 298
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 299
    invoke-interface {v0, v1}, Lcom/sonymobile/cameracommon/evf/Evf;->setLifeCycleCallback(Lcom/sonymobile/cameracommon/evf/Evf$LifeCycleCallback;)V

    .line 300
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->removeSurface()V

    .line 301
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-interface {v0}, Lcom/sonymobile/cameracommon/evf/Evf;->onDestroy()V

    .line 302
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    .line 305
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    if-eqz v0, :cond_1

    .line 306
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/PreviewRequestable;->setPreviewRequestListener(Lcom/sonymobile/cinemapro/PreviewRequestable$PreviewRequestListener;)V

    .line 307
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    .line 310
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    if-eqz v0, :cond_2

    .line 311
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    .line 312
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SystemEventListenerImpl;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->unregisterSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    .line 313
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    .line 316
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    .line 317
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_3

    .line 318
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SettingValueChangedListenerImpl;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V

    .line 321
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSwitchCameraListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    .line 322
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_4

    .line 323
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mSwitchCameraListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$SwitchCameraListenerImpl;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V

    .line 326
    :cond_4
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mRequestToastListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$ToastRequestListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    .line 327
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mMessage:Lcom/sonymobile/cinemapro/Messageable;

    if-eqz v0, :cond_5

    .line 328
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/Messageable;->setRequestToastListener(Lcom/sonymobile/cinemapro/Messageable$ToastRequestListener;)V

    .line 329
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mMessage:Lcom/sonymobile/cinemapro/Messageable;

    .line 332
    :cond_5
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_6

    .line 333
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mWbCustomPrepareStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$WbCustomPrepareStateChangedListenerImpl;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V

    .line 337
    :cond_6
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_7

    .line 338
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCaptureSessionListenerImpl:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CaptureSessionListenerImpl;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V

    .line 341
    :cond_7
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    if-eqz v0, :cond_9

    .line 342
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 344
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v3, 0x7f09015e

    .line 345
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 344
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 346
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v3, 0x7f090121

    .line 347
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 346
    invoke-interface {v2, v0}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 349
    :cond_8
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 352
    :cond_9
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$CinemaSettingChangedListenerImpl;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->unregisterCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;)V

    .line 355
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 357
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mZoomController:Lcom/sonymobile/cinemapro/controller/ZoomController;

    .line 358
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    return-void
.end method

.method public onHideBlackScreenRequested()V
    .locals 2

    .line 396
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const v1, 0x7f090275

    .line 398
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 400
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_1

    .line 401
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090121

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;

    .line 402
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 403
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStartHistogramMonitoring()V

    :cond_1
    return-void
.end method

.method public onHideSurfaceRequested()V
    .locals 0

    .line 377
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->hideSurface()V

    return-void
.end method

.method public onPause()V
    .locals 3

    .line 262
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 264
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->disableTouchAutoFocusView()V

    .line 266
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 267
    iget-boolean v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsScaleUpCompleted:Z

    if-nez v2, :cond_1

    .line 268
    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    .line 269
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 270
    iput-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mAnimation:Landroid/view/animation/Animation;

    .line 271
    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->transitionFrame(Z)V

    goto :goto_0

    .line 274
    :cond_0
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsScaleUpCompleted:Z

    if-eqz v0, :cond_1

    .line 275
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$1;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    invoke-direct {p0, v1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->startAnimation(ZLjava/lang/Runnable;I)V

    .line 284
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    if-eqz v0, :cond_2

    .line 285
    invoke-interface {v0}, Lcom/sonymobile/cameracommon/evf/Evf;->onPause()V

    .line 288
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mToastView:Lcom/sonymobile/cinemapro/view/toast/ToastView;

    if-eqz p0, :cond_3

    .line 289
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/toast/ToastView;->hide()V

    :cond_3
    return-void
.end method

.method public onResizeEvfScopeRequested(Landroid/graphics/Rect;)V
    .locals 0

    .line 363
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->resizeEvfScope(Landroid/graphics/Rect;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 365
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->notifyOnEvfPrepared()V

    .line 367
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->showSurface()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 251
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 252
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mEvf:Lcom/sonymobile/cameracommon/evf/Evf;

    if-eqz v0, :cond_0

    .line 253
    invoke-interface {v0}, Lcom/sonymobile/cameracommon/evf/Evf;->onResume()V

    .line 255
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->switchTouchAutoFocusView()V

    .line 256
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mIsRecording:Z

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->updateDispItem(Z)V

    return-void
.end method

.method public onScaleDownAnimationRequested()V
    .locals 2

    .line 428
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$3;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)V

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->startAnimation(ZLjava/lang/Runnable;)V

    return-void
.end method

.method public onScaleUpAnimationRequested(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 415
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-nez v0, :cond_0

    return-void

    .line 418
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$2;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$2;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    const/4 p1, 0x1

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->startAnimation(ZLjava/lang/Runnable;)V

    return-void
.end method

.method public onShowBlackScreenRequested()V
    .locals 2

    .line 382
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    const v1, 0x7f090275

    .line 384
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 386
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_1

    .line 387
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090121

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;

    .line 388
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 389
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStopHistogramMonitoring()V

    :cond_1
    return-void
.end method

.method public onShowSurfaceRequested()V
    .locals 0

    .line 372
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->showSurface()V

    return-void
.end method
