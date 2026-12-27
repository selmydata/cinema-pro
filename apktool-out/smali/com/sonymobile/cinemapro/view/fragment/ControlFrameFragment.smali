.class public Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.super Landroidx/fragment/app/Fragment;
.source "ControlFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CinemaSettingChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$MessageDialogListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;
    }
.end annotation


# static fields
.field private static final KEY_CAPTURING_STATE:Ljava/lang/String; = "capturing_state"


# instance fields
.field private final mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;

.field private final mAwbLockStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;

.field private mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private final mCaptureCallback:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;

.field private final mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CinemaSettingChangedListenerImpl;

.field private mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

.field private final mHandler:Landroid/os/Handler;

.field private final mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;

.field private mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

.field private final mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$MessageDialogListenerImpl;

.field private mMessageable:Lcom/sonymobile/cinemapro/Messageable;

.field private mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

.field private mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

.field private final mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl;

.field private final mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;

.field private mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

.field private mRecordingFileSizeMonitor:Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;

.field private final mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;

.field private final mStorageStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;

.field private final mStoreCompletedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;

.field private final mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;

.field private mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

.field private mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

.field private mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCaptureCallback(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCaptureCallback:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mapplySettingsValueToViews(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applySettingsValueToViews()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcanChangeProjectSettings(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->canChangeProjectSettings()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcanSwitchCameraWithCurrentCaptureFps(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->canSwitchCameraWithCurrentCaptureFps()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcanSwitchCameraWithCurrentProjectFps(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->canSwitchCameraWithCurrentProjectFps()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mfocusToRecButton(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->focusToRecButton()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetNextDisp(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/setting/parameters/Disp;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getNextDisp(Lcom/sonymobile/cinemapro/setting/parameters/Disp;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextPeaking(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getNextPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleRecordButtonCanceled(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->handleRecordButtonCanceled()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRecordButtonPressed(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->handleRecordButtonPressed()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleRecordButtonReleased(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->handleRecordButtonReleased()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misCapturing(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isCapturing()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misInternalProject(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isInternalProject()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyKeyEvent(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->notifyKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monCaptureFinished(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->onCaptureFinished()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monProjectLoadCompleted(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monProjectLoadStarted(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->onProjectLoadStarted()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monProjectUpdated(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->onProjectUpdated(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monStorageUnmounted(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->onStorageUnmounted()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monStoreCompleted(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->onStoreCompleted()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMenuListClickable(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->setMenuListClickable(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetOtherViewsClickable(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->setOtherViewsClickable(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowCaptureUnavailableDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showCaptureUnavailableDialog(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowMessageDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowOtherSettingDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showOtherSettingDialog(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowSettingDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroidx/fragment/app/Fragment;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showSettingDialog(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateLayout(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateLayout(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateMic(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateMic(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateStorageInfo(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateStorageInfo(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateThermalAlertVisibility(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateThermalAlertVisibility(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 111
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 115
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;

    .line 118
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;

    .line 120
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStoreCompletedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;

    .line 123
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;

    .line 126
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCaptureCallback:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;

    .line 128
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl;

    .line 130
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStorageStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;

    .line 133
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mAwbLockStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;

    .line 136
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CinemaSettingChangedListenerImpl;

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CinemaSettingChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CinemaSettingChangedListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CinemaSettingChangedListenerImpl;

    .line 139
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$MessageDialogListenerImpl;

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$MessageDialogListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$MessageDialogListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$MessageDialogListenerImpl;

    .line 142
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;

    .line 165
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mHandler:Landroid/os/Handler;

    .line 167
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;

    .line 492
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$16;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$16;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    return-void
.end method

.method private addSettingView(Landroid/view/View;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x7f0900af

    .line 1132
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TableLayout;

    .line 1134
    new-instance v0, Landroid/widget/TableRow;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 1135
    new-instance v1, Landroid/widget/TableRow$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    .line 1138
    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1140
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getSettingButtonList()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    .line 1141
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 1142
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    .line 1143
    rem-int/lit8 v6, v4, 0x2

    const/4 v7, 0x1

    if-eqz v6, :cond_1

    move v6, v7

    goto :goto_1

    :cond_1
    move v6, v3

    :goto_1
    invoke-direct {p0, v5, v6}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->setSettingButtonLayout(Landroid/view/View;Z)V

    .line 1144
    invoke-virtual {v0, v5}, Landroid/widget/TableRow;->addView(Landroid/view/View;)V

    .line 1146
    invoke-virtual {v0}, Landroid/widget/TableRow;->getChildCount()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_2

    .line 1147
    invoke-virtual {p1, v0}, Landroid/widget/TableLayout;->addView(Landroid/view/View;)V

    .line 1148
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v7

    if-eq v4, v5, :cond_2

    .line 1149
    new-instance v0, Landroid/widget/TableRow;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/widget/TableRow;-><init>(Landroid/content/Context;)V

    .line 1150
    invoke-virtual {v0, v1}, Landroid/widget/TableRow;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private applyProjectSettingsToView(Landroid/view/View;)V
    .locals 3

    if-eqz p1, :cond_3

    .line 972
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x7f0901a5

    .line 976
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 977
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 979
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->setClipId(Landroid/view/View;)V

    const v0, 0x7f090152

    .line 981
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 982
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v0

    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    .line 984
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonyericsson/cameracommon/storage/Storage;->getRemainStorage(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)J

    move-result-wide v0

    .line 985
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    invoke-virtual {p1, v2, v0, v1}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->updateMemoryType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;J)V

    .line 988
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applySettingsValueToViews()V

    .line 989
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->canChangeProjectSettings()Z

    move-result p1

    if-eqz p1, :cond_2

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 990
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->CREATE:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 991
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    .line 990
    invoke-virtual {p1, v0, p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendCreateProjectEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    goto :goto_0

    .line 993
    :cond_2
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->LOAD:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 994
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    .line 993
    invoke-virtual {p1, v0, p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendCreateProjectEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private applySettingsValueToViews()V
    .locals 1

    .line 820
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 821
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_CODEC:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 822
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 823
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 824
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 825
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 826
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 827
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 828
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 829
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 830
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 831
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    .line 832
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    return-void
.end method

.method private canChangeProjectSettings()Z
    .locals 2

    .line 999
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isChangeProjectSettingEnabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 1003
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getLastClipId()I

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 1004
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->hasScreenGrab()Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private canSwitchCameraWithCurrentCaptureFps()Z
    .locals 2

    .line 1320
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 1321
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v0

    .line 1322
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 1324
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    .line 1325
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getFpsSupportedOptions(I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object p0

    .line 1327
    array-length p0, p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private canSwitchCameraWithCurrentProjectFps()Z
    .locals 2

    .line 1337
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v0

    .line 1338
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 1340
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    .line 1341
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getFpsSupportedOptions(I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object p0

    .line 1343
    array-length p0, p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private closeSettingDialog()V
    .locals 4

    .line 771
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 772
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/Fragment;

    .line 773
    const-string v2, "setting_dialog"

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 774
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    goto :goto_0

    :cond_1
    return-void
.end method

.method private consumeKeyGrab(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1643
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_1

    .line 1644
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p1, :cond_1

    .line 1645
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->checkGrabAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object p1

    .line 1646
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->isAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isRecordingEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1647
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->closeSettingDialog()V

    .line 1648
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCaptureCallback:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 1649
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCaptureCallback:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestCapture(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V

    .line 1650
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendGrabEvent()V

    goto :goto_0

    .line 1652
    :cond_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showCaptureUnavailableDialog(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;)V

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private consumeKeyMaualFocus(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 1660
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_2

    .line 1661
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    .line 1662
    const-string v0, "setting_dialog"

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 1664
    move-object p0, v2

    check-cast p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->isEnabled()Z

    move-result p0

    if-nez p0, :cond_0

    return v1

    .line 1667
    :cond_0
    instance-of p0, v2, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    if-nez p0, :cond_2

    .line 1668
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const p1, 0x7f0900dc

    .line 1670
    invoke-static {}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->newInstance()Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    move-result-object v2

    .line 1669
    invoke-virtual {p0, p1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 1671
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    goto :goto_0

    .line 1674
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->newInstance()Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showSettingDialog(Landroidx/fragment/app/Fragment;)V

    :cond_2
    :goto_0
    return v1
.end method

.method private focusToRecButton()V
    .locals 1

    .line 710
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const v0, 0x7f0901a9

    .line 712
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 714
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method

.method private getNextDisp(Lcom/sonymobile/cinemapro/setting/parameters/Disp;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;
    .locals 0

    .line 516
    sget-object p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 522
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ON:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-object p0

    .line 520
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ON:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-object p0

    .line 518
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-object p0
.end method

.method private getNextPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 0

    .line 527
    sget-object p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 533
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0

    .line 531
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0

    .line 529
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0
.end method

.method private getSettingButtonList()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 1157
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 1160
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1159
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c00ca

    const/4 v3, 0x0

    .line 1160
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1159
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1162
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1161
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c00c5

    .line 1162
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1161
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1164
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1163
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c00c9

    .line 1164
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1163
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1165
    invoke-static {}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isApertureSettingSupported()Z

    move-result v1

    const v2, 0x7f0c00c6

    const v4, 0x7f0c00cb

    const v5, 0x7f0c00cd

    const v6, 0x7f0c00c8

    if-eqz v1, :cond_0

    .line 1167
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1166
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v7, 0x7f0c00c7

    .line 1167
    invoke-virtual {v1, v7, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1166
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1169
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1168
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 1169
    invoke-virtual {v1, v5, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1168
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1171
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1170
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 1171
    invoke-virtual {v1, v6, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1170
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1173
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1172
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 1173
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1172
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1175
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1174
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 1175
    invoke-virtual {v1, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1174
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1178
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1177
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 1178
    invoke-virtual {v1, v6, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1177
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1180
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1179
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 1180
    invoke-virtual {v1, v5, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1179
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1182
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1181
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 1182
    invoke-virtual {v1, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1181
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1184
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 1183
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 1184
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 1183
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1187
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_1

    .line 1189
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 1188
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const v1, 0x7f0c00cc

    .line 1189
    invoke-virtual {p0, v1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    .line 1188
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-object v0
.end method

.method private handleRecordButtonCanceled()V
    .locals 0

    return-void
.end method

.method private handleRecordButtonPressed()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method private handleRecordButtonReleased()Z
    .locals 2

    .line 725
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_2

    .line 726
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->checkRecordingAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object v0

    .line 728
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isRecordingEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 729
    const-string v0, "requestStartRecording"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 730
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->RECORDING_BUTTON_TAP:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->transit()V

    .line 731
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isDialogOpened()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setIsDialogShown(Z)V

    .line 732
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->closeSettingDialog()V

    .line 733
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    if-eqz v0, :cond_0

    .line 734
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/PreviewRequestable;->requestScaleUpAnimation()V

    .line 736
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->disableFragment()V

    goto :goto_0

    .line 738
    :cond_1
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showCaptureUnavailableDialog(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;)V

    .line 739
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->handleRecordButtonCanceled()V

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isApertureSettingSupported()Z
    .locals 6

    .line 1352
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 1353
    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isCapturingModeSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 1357
    :cond_0
    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedApertures(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 1358
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_1

    return v5

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private isCapturing()Z
    .locals 3

    .line 1270
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1273
    :cond_0
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->checkGrabAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    if-eq v0, v2, :cond_1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 1275
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->checkRecordingAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    if-ne p0, v0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method private isDialogOpened()Z
    .locals 1

    .line 1245
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 1246
    const-string v0, "setting_dialog"

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isInternalProject()Z
    .locals 1

    .line 1367
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isRecordingEnabled()Z
    .locals 1

    .line 1254
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 1255
    const-string v0, "setting_dialog"

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    if-eqz p0, :cond_0

    .line 1257
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->isRecordingEnabled()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private notifyKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 1

    .line 1681
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1687
    :cond_0
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->consumeKeyMaualFocus(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 1683
    :cond_1
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->consumeKeyGrab(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method private onCaptureFinished()V
    .locals 1

    .line 1280
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applyProjectSettingsToView(Landroid/view/View;)V

    return-void
.end method

.method private onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 1288
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-nez v0, :cond_0

    .line 1289
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 1291
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->copyFrom(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    .line 1292
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applyProjectSettingsToView(Landroid/view/View;)V

    .line 1293
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applySettingsValueToViews()V

    .line 1294
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->setClipThumbnail(Landroid/view/View;)V

    return-void
.end method

.method private onProjectLoadStarted()V
    .locals 1

    const/4 v0, 0x0

    .line 1284
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    return-void
.end method

.method private onProjectUpdated(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 1298
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-nez v0, :cond_0

    return-void

    .line 1302
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->copyFrom(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    .line 1303
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applyProjectSettingsToView(Landroid/view/View;)V

    return-void
.end method

.method private onStorageUnmounted()V
    .locals 1

    const/4 v0, 0x0

    .line 1307
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 1309
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applySettingsValueToViews()V

    .line 1311
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->setClipThumbnail(Landroid/view/View;)V

    return-void
.end method

.method private onStoreCompleted()V
    .locals 1

    .line 1240
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->setClipThumbnail(Landroid/view/View;)V

    .line 1241
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applyProjectSettingsToView(Landroid/view/View;)V

    return-void
.end method

.method private setClipId(Landroid/view/View;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x7f0900b1

    .line 1012
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_2

    .line 1014
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getLastClipId()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x3e7

    if-lt v0, v2, :cond_1

    .line 1018
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f060057

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    .line 1017
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    :cond_1
    add-int/lit8 v2, v0, 0x1

    .line 1022
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f060056

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p0

    .line 1021
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1024
    :goto_0
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%03d"

    invoke-static {p0, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1025
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method private setClipThumbnail(Landroid/view/View;)V
    .locals 1

    .line 1030
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x7f090272

    .line 1033
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    .line 1034
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-nez v0, :cond_1

    .line 1035
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->reset()V

    goto :goto_0

    .line 1037
    :cond_1
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->load(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private setMenuListClickable(Z)V
    .locals 13

    .line 538
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f09010a

    .line 544
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901b7

    .line 545
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0900fe

    .line 546
    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f09014a

    .line 547
    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const v4, 0x7f0900a3

    .line 548
    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const v5, 0x7f090142

    .line 549
    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    const v6, 0x7f090131

    .line 550
    invoke-virtual {p0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    const v7, 0x7f090135

    .line 551
    invoke-virtual {p0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    const v8, 0x7f090295

    .line 552
    invoke-virtual {p0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    const v9, 0x7f0901e8

    .line 553
    invoke-virtual {p0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    const v10, 0x7f0900f9

    .line 554
    invoke-virtual {p0, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const/16 v10, 0xb

    new-array v11, v10, [Landroid/view/View;

    const/4 v12, 0x0

    aput-object v0, v11, v12

    const/4 v0, 0x1

    aput-object v1, v11, v0

    const/4 v0, 0x2

    aput-object v2, v11, v0

    const/4 v0, 0x3

    aput-object v3, v11, v0

    const/4 v0, 0x4

    aput-object v4, v11, v0

    const/4 v0, 0x5

    aput-object v5, v11, v0

    const/4 v0, 0x6

    aput-object v6, v11, v0

    const/4 v0, 0x7

    aput-object v7, v11, v0

    const/16 v0, 0x8

    aput-object v8, v11, v0

    const/16 v0, 0x9

    aput-object v9, v11, v0

    const/16 v0, 0xa

    aput-object p0, v11, v0

    :goto_0
    if-ge v12, v10, :cond_2

    .line 557
    aget-object p0, v11, v12

    if-eqz p0, :cond_1

    .line 559
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    :cond_1
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private setOtherViewsClickable(Z)V
    .locals 7

    .line 565
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f09005a

    .line 571
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090272

    .line 572
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090086

    .line 573
    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0900d2

    .line 574
    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const v4, 0x7f09010d

    .line 575
    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const/4 v4, 0x5

    new-array v5, v4, [Landroid/view/View;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v0, 0x2

    aput-object v2, v5, v0

    const/4 v0, 0x3

    aput-object v3, v5, v0

    const/4 v0, 0x4

    aput-object p0, v5, v0

    :goto_0
    if-ge v6, v4, :cond_2

    .line 578
    aget-object p0, v5, v6

    if-eqz p0, :cond_1

    .line 580
    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private setSettingButtonLayout(Landroid/view/View;Z)V
    .locals 4

    .line 1197
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v2, 0x1a4

    if-le v0, v2, :cond_0

    .line 1199
    new-instance v0, Landroid/widget/TableRow$LayoutParams;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07011b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    goto :goto_0

    .line 1202
    :cond_0
    new-instance v0, Landroid/widget/TableRow$LayoutParams;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07011c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    :goto_0
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1205
    iput v1, v0, Landroid/widget/TableRow$LayoutParams;->weight:F

    const v1, 0x7f070114

    if-eqz p2, :cond_1

    .line 1207
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TableRow$LayoutParams;->setMarginStart(I)V

    .line 1210
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, v0, Landroid/widget/TableRow$LayoutParams;->topMargin:I

    .line 1212
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private showCaptureUnavailableDialog(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;)V
    .locals 1

    .line 787
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result p1

    aget p1, v0, p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 809
    :pswitch_0
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_TAKE_GRAB_DUE_TO_PEAKING:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 806
    :pswitch_1
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_UNAVAILABLE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 801
    :pswitch_2
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MAX_CLIP_NUMBER_REACHED_FOR_CAPTURE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 798
    :pswitch_3
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MAX_CLIP_NUMBER_REACHED_FOR_RECORDING:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 795
    :pswitch_4
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNMOUNTED_SD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 792
    :pswitch_5
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_FULL_SD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 789
    :pswitch_6
    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_FULL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
    .locals 0

    .line 780
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    if-eqz p0, :cond_0

    .line 781
    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :cond_0
    return-void
.end method

.method private showOtherSettingDialog(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V
    .locals 0

    .line 755
    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->showSettingDialog(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method private showSettingDialog(Landroidx/fragment/app/Fragment;)V
    .locals 2

    .line 759
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 763
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isDialogOpened()Z

    move-result p0

    if-nez p0, :cond_1

    .line 764
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const v0, 0x7f0900dc

    .line 765
    const-string v1, "setting_dialog"

    invoke-virtual {p0, v0, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 766
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    :cond_1
    return-void
.end method

.method private updateLayout(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const p0, 0x7f0900dc

    .line 1220
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 1221
    new-instance p1, Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-direct {p1}, Landroidx/constraintlayout/widget/ConstraintSet;-><init>()V

    .line 1223
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 1224
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    .line 1226
    sget-object v1, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 1231
    :cond_1
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c0058

    invoke-virtual {p1, v0, v1}, Landroidx/constraintlayout/widget/ConstraintSet;->clone(Landroid/content/Context;I)V

    goto :goto_0

    .line 1228
    :cond_2
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c0056

    invoke-virtual {p1, v0, v1}, Landroidx/constraintlayout/widget/ConstraintSet;->clone(Landroid/content/Context;I)V

    .line 1236
    :goto_0
    invoke-virtual {p1, p0}, Landroidx/constraintlayout/widget/ConstraintSet;->applyTo(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    return-void
.end method

.method private updateMic(Landroid/view/View;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const p0, 0x7f090160

    .line 1056
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 1057
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isExternalMicConnected()Z

    move-result p1

    if-eqz p1, :cond_1

    const p1, 0x7f100175

    .line 1058
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 1060
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->LR:Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    if-ne p1, v0, :cond_2

    const p1, 0x7f100176

    .line 1061
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_2
    const p1, 0x7f100177

    .line 1063
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    :goto_0
    return-void
.end method

.method private updatePeaking(Landroid/view/View;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    .line 1073
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 1074
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 1073
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPeakingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, 0x7f09010d

    .line 1075
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    const v0, 0x7f09010e

    .line 1076
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/ImageView;

    const v0, 0x7f09010f

    .line 1077
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/TextView;

    .line 1078
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1079
    invoke-virtual {v5, v1}, Landroid/view/View;->setActivated(Z)V

    .line 1080
    invoke-virtual {v6, v1}, Landroid/widget/ImageView;->setActivated(Z)V

    const v0, 0x3ecccccd    # 0.4f

    .line 1081
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 1083
    invoke-virtual {v5, v0}, Landroid/view/View;->setActivated(Z)V

    .line 1084
    invoke-virtual {v6, v0}, Landroid/widget/ImageView;->setActivated(Z)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1085
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setAlpha(F)V

    :goto_0
    const v0, 0x7f090188

    .line 1087
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f09018b

    .line 1088
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Landroid/widget/TextView;

    .line 1089
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1090
    new-instance p1, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;

    move-object v1, p1

    move-object v2, p0

    move-object v3, p0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroid/widget/TextView;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-void
.end method

.method private updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V
    .locals 2

    .line 836
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, -0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    const v0, 0x7f09018b

    .line 874
    invoke-direct {p0, p1, v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto/16 :goto_0

    :pswitch_1
    const v0, 0x7f090131

    const v1, 0x7f090130

    .line 871
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_2
    const v0, 0x7f0901e8

    const v1, 0x7f0901e7

    .line 868
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_3
    const v0, 0x7f090135

    const v1, 0x7f090134

    .line 865
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_4
    const v0, 0x7f0900f9

    const v1, 0x7f0900f8

    .line 862
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_5
    const v0, 0x7f090295

    const v1, 0x7f090294

    .line 859
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_6
    const v0, 0x7f090142

    const v1, 0x7f090141

    .line 856
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_7
    const v0, 0x7f09014a

    const v1, 0x7f090149

    .line 853
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_8
    const v0, 0x7f0900a3

    const v1, 0x7f0900a2

    .line 850
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_9
    const v0, 0x7f0900fe

    const v1, 0x7f0900fd

    .line 847
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_a
    const v0, 0x7f0901b7

    const v1, 0x7f0901b6

    .line 844
    invoke-direct {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_b
    const v0, 0x7f0900fc

    .line 841
    invoke-direct {p0, p1, v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    goto :goto_0

    :pswitch_c
    const v0, 0x7f09011c

    .line 838
    invoke-direct {p0, p1, v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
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

.method private updateSettingButton(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;II)V
    .locals 5

    .line 882
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 885
    :cond_0
    invoke-interface {v0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const/4 v1, -0x1

    if-eq p2, v1, :cond_9

    .line 888
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;

    if-eqz p2, :cond_9

    .line 890
    sget-object v1, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_7

    const/4 v2, 0x4

    if-eq v1, v2, :cond_7

    const/4 v2, 0x5

    if-eq v1, v2, :cond_4

    const/4 v2, 0x7

    if-eq v1, v2, :cond_3

    const/16 v2, 0x8

    if-eq v1, v2, :cond_2

    const/16 v2, 0xc

    if-eq v1, v2, :cond_1

    .line 918
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result v1

    invoke-virtual {p2, v1}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->setEnabled(Z)V

    goto/16 :goto_2

    .line 909
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result v1

    invoke-virtual {p2, v1}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->setTextColorEnabled(Z)V

    goto :goto_2

    .line 912
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f10020b

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 913
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getContentDescriptionResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 914
    invoke-virtual {p2, v1}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 915
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result v1

    invoke-virtual {p2, v1}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->setEnabled(Z)V

    goto :goto_2

    .line 899
    :cond_3
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->canSwitchCameraWithCurrentCaptureFps()Z

    move-result v1

    invoke-virtual {p2, v1}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->setTextColorEnabled(Z)V

    goto :goto_2

    .line 902
    :cond_4
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 904
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->isInternalProject()Z

    move-result v2

    if-nez v2, :cond_6

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 905
    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    move v3, v4

    .line 904
    :cond_6
    :goto_0
    invoke-virtual {p2, v3}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->setTextColorEnabled(Z)V

    goto :goto_2

    .line 895
    :cond_7
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->canChangeProjectSettings()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_1

    :cond_8
    move v3, v4

    .line 894
    :goto_1
    invoke-virtual {p2, v3}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->setTextColorEnabled(Z)V

    .line 924
    :cond_9
    :goto_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    if-eqz p2, :cond_d

    .line 927
    sget-object p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v1

    aget p3, p3, v1

    packed-switch p3, :pswitch_data_0

    .line 964
    :pswitch_0
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p0

    .line 965
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_6

    .line 945
    :pswitch_1
    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->getShutterSpeedValue()F

    move-result p0

    .line 946
    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6

    .line 929
    :pswitch_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result p0

    if-nez p0, :cond_a

    const p0, 0x7f100145

    goto :goto_3

    .line 932
    :cond_a
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p0

    .line 934
    :goto_3
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_6

    .line 937
    :pswitch_3
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-ne v0, p1, :cond_b

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isAwbLocked()Z

    move-result p0

    if-eqz p0, :cond_b

    const p0, 0x7f10017f

    goto :goto_4

    .line 940
    :cond_b
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p0

    .line 942
    :goto_4
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_6

    .line 958
    :pswitch_4
    move-object p1, v0

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 959
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getFocalLengthContentDescription(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 958
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 960
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p0

    .line 961
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_6

    .line 949
    :pswitch_5
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p0

    const p1, 0x7f0900a3

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_c

    .line 950
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_c

    .line 951
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p0

    goto :goto_5

    .line 953
    :cond_c
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getLongStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p0

    .line 955
    :goto_5
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(I)V

    :cond_d
    :goto_6
    return-void

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private updateStorageInfo(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090152

    .line 1045
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 1046
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->setRemainingMemoryFormatType(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)V

    .line 1048
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getMinRecordingFileSize()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->onRecordingFileSizeChanged(J)V

    return-void
.end method

.method private updateThermalAlertVisibility(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 1

    .line 1115
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090228

    .line 1120
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 1122
    sget-object v0, Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;->CRITICAL:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    if-eq p1, v0, :cond_2

    sget-object v0, Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;->WARNING:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    if-eq p1, v0, :cond_2

    sget-object v0, Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;->WARNING_EXTRA:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    .line 1124
    :goto_1
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    return-void
.end method


# virtual methods
.method public disableFragment()V
    .locals 1

    .line 750
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 751
    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 587
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 589
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p1, :cond_0

    .line 590
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 593
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    if-nez p1, :cond_2

    .line 594
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 595
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_1
    return-void

    .line 600
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    if-eqz p1, :cond_3

    .line 601
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 602
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->registerSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    :cond_3
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    const p2, 0x7f0c0053

    const/4 p3, 0x0

    .line 174
    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 175
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->addSettingView(Landroid/view/View;)V

    .line 176
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateLayout(Landroid/view/View;)V

    .line 178
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    .line 180
    instance-of p3, p2, Lcom/sonymobile/cinemapro/CameraAccessor;

    const v0, 0x7f090152

    if-eqz p3, :cond_0

    .line 181
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/CameraAccessor;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 182
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 183
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;

    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V

    .line 184
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mAwbLockStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 185
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mAwbLockStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;

    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V

    .line 186
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 187
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl;

    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V

    .line 188
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStorageStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 189
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStorageStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;

    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V

    .line 190
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p3}, Lcom/sonymobile/cinemapro/CameraAccessor;->getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 193
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 192
    invoke-interface {p3, v1}, Lcom/sonyericsson/cameracommon/storage/Storage;->addStorageStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageStateListener;)V

    .line 194
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStoreCompletedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;

    invoke-virtual {v1, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 195
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStoreCompletedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;

    invoke-interface {p3, v1}, Lcom/sonyericsson/cameracommon/storage/Storage;->registerStoreCompletedListener(Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)V

    .line 199
    :cond_0
    instance-of p3, p2, Lcom/sonymobile/cinemapro/PreviewRequestable;

    if-eqz p3, :cond_1

    .line 200
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/PreviewRequestable;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    .line 203
    :cond_1
    instance-of p3, p2, Lcom/sonymobile/cinemapro/SystemEventNotifier;

    const v1, 0x7f09008c

    if-eqz p3, :cond_2

    .line 204
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/SystemEventNotifier;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    .line 206
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;

    .line 205
    invoke-interface {p3, v2}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->registerSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    .line 209
    :cond_2
    instance-of p3, p2, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v2, 0x7f090086

    if-eqz p3, :cond_3

    .line 210
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 212
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 211
    invoke-interface {p3, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 213
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v3, 0x7f0901f4

    .line 214
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 213
    invoke-interface {p3, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 215
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 216
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 215
    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 217
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 218
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 217
    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 221
    :cond_3
    instance-of p3, p2, Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    if-eqz p3, :cond_4

    .line 222
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    .line 223
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 224
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;

    .line 225
    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;->registerRecordButtonEventListener(Lcom/sonymobile/cinemapro/RecordButtonEventNotifier$RecordButtonEventListener;)V

    .line 228
    :cond_4
    instance-of p3, p2, Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;

    if-eqz p3, :cond_5

    .line 229
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordingFileSizeMonitor:Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;

    .line 230
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 231
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordingFileSizeMonitor:Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;

    invoke-interface {v0, p3}, Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;->registerRecordingFileSizeChangedListener(Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;)V

    .line 234
    :cond_5
    instance-of p3, p2, Lcom/sonymobile/cinemapro/Messageable;

    if-eqz p3, :cond_6

    .line 235
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/Messageable;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    .line 236
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$MessageDialogListenerImpl;

    invoke-interface {p3, v0}, Lcom/sonymobile/cinemapro/Messageable;->registerMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    .line 239
    :cond_6
    instance-of p3, p2, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz p3, :cond_7

    .line 240
    check-cast p2, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    .line 241
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;

    invoke-virtual {p2, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 242
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;

    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->registerKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    .line 245
    :cond_7
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    const/4 p3, 0x0

    if-eqz p2, :cond_8

    .line 246
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/FragmentManager;->registerFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V

    .line 250
    :cond_8
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p2

    .line 251
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;

    .line 250
    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->registerAudioRecordListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;)V

    .line 252
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;

    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->registerAudioResourceChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;)V

    .line 255
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CinemaSettingChangedListenerImpl;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mHandler:Landroid/os/Handler;

    invoke-virtual {p2, v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->registerCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;Landroid/os/Handler;)V

    const p2, 0x7f09010a

    .line 258
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$1;

    invoke-direct {v0, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$1;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 266
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    if-eqz p2, :cond_9

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v0, 0x1a4

    if-le p2, v0, :cond_9

    .line 268
    new-instance p2, Landroid/widget/TableRow$LayoutParams;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070112

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-direct {p2, p3, v0}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    goto :goto_0

    .line 271
    :cond_9
    new-instance p2, Landroid/widget/TableRow$LayoutParams;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070113

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-direct {p2, p3, v0}, Landroid/widget/TableRow$LayoutParams;-><init>(II)V

    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 274
    iput v0, p2, Landroid/widget/TableRow$LayoutParams;->weight:F

    const v0, 0x7f0901b7

    .line 275
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x7f0900fe

    .line 276
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;

    invoke-direct {v0, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$3;

    invoke-direct {v0, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$3;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0900a3

    .line 318
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_b

    .line 320
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHighSpeedVideoSupported([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 321
    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 322
    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    :cond_a
    const/16 p3, 0x8

    .line 349
    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    :cond_b
    :goto_1
    const p2, 0x7f09014a

    .line 353
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$5;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$5;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090142

    .line 360
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$6;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$6;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090131

    .line 379
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;

    if-eqz p2, :cond_c

    .line 381
    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$7;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$7;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    const p2, 0x7f090135

    .line 393
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$8;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$8;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090295

    .line 400
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$9;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$9;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0901e8

    .line 408
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$10;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$10;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0900f9

    .line 415
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$11;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$11;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090272

    .line 422
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    .line 423
    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$12;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->setOnClickListener(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;)V

    const p2, 0x7f09010d

    .line 446
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$13;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$13;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 464
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$14;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$14;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 465
    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0900d2

    .line 477
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$15;

    invoke-direct {p3, p0, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$15;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 7

    .line 626
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 628
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 630
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 631
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 632
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStoreCompletedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 633
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 634
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCaptureCallback:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 635
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 636
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStorageStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    .line 637
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v1

    .line 638
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const v3, 0x7f090152

    if-eqz v2, :cond_1

    .line 639
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSettingValueChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SettingValueChangedListenerImpl;

    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V

    .line 640
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mAwbLockStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AwbLockStateChangedListenerImpl;

    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V

    .line 641
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 643
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStoreCompletedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StoreCompletedListenerImpl;

    invoke-interface {v2, v4}, Lcom/sonyericsson/cameracommon/storage/Storage;->unregisterStoreCompletedListener(Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;)V

    if-eqz v1, :cond_0

    .line 646
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 645
    invoke-interface {v2, v4}, Lcom/sonyericsson/cameracommon/storage/Storage;->removeStorageStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageStateListener;)V

    .line 649
    :cond_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$ProjectInfoListenerImpl;

    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V

    .line 650
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mStorageStateChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$StorageStateChangedListenerImpl;

    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V

    .line 652
    :cond_1
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    const v4, 0x7f09008c

    if-eqz v2, :cond_3

    .line 653
    iget-object v5, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$SystemEventListenerImpl;

    invoke-interface {v2, v5}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->unregisterSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    if-eqz v1, :cond_2

    .line 655
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    .line 656
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;

    .line 655
    invoke-interface {v2, v5}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->unregisterSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    .line 658
    :cond_2
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    .line 660
    :cond_3
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v5, 0x7f090086

    if-eqz v2, :cond_5

    if-eqz v1, :cond_4

    .line 663
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 662
    invoke-interface {v2, v6}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 664
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v6, 0x7f0901f4

    .line 665
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 664
    invoke-interface {v2, v6}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 666
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 667
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 666
    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 668
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 669
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 668
    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 671
    :cond_4
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 673
    :cond_5
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    if-eqz v2, :cond_6

    .line 674
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$RecordButtonEventListenerImpl;

    .line 675
    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;->unregisterRecordButtonEventListener(Lcom/sonymobile/cinemapro/RecordButtonEventNotifier$RecordButtonEventListener;)V

    .line 676
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    .line 678
    :cond_6
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordingFileSizeMonitor:Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;

    if-eqz v2, :cond_8

    if-eqz v1, :cond_7

    .line 681
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 680
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;->unregisterRecordingFileSizeChangedListener(Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor$RecordingFileSizeChangedListener;)V

    .line 683
    :cond_7
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mRecordingFileSizeMonitor:Lcom/sonymobile/cinemapro/RecordingFileSizeMonitor;

    .line 685
    :cond_8
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    if-eqz v2, :cond_9

    .line 686
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$MessageDialogListenerImpl;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/Messageable;->unregisterMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    .line 687
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    .line 689
    :cond_9
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz v2, :cond_a

    .line 690
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$KeyEventListenerImpl;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->unregisterKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    .line 691
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    :cond_a
    if-eqz v1, :cond_b

    .line 694
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v2

    .line 695
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;

    .line 694
    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->unregisterAudioRecordListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;)V

    .line 696
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$AudioResourceChangedListenerImpl;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->unregisterAudioResourceChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;)V

    .line 699
    :cond_b
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 700
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->unregisterFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;)V

    .line 702
    :cond_c
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CinemaSettingChangedListenerImpl;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->unregisterCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;)V

    .line 705
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 706
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 621
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 608
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 610
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applyProjectSettingsToView(Landroid/view/View;)V

    .line 611
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->applySettingsValueToViews()V

    .line 612
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->setClipThumbnail(Landroid/view/View;)V

    .line 613
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateStorageInfo(Landroid/view/View;)V

    .line 614
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updateMic(Landroid/view/View;)V

    .line 615
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updatePeaking(Landroid/view/View;)V

    .line 616
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->focusToRecButton()V

    return-void
.end method
