.class public Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;
.super Landroidx/fragment/app/Fragment;
.source "RecordingFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;
    }
.end annotation


# instance fields
.field private final mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;

.field private mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private mChangeLocation:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

.field private mFocusMovingControlListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

.field private mFocusMovingController:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

.field private mFocusPage:Landroid/widget/LinearLayout;

.field private mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

.field private final mFocusRangeSliderListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private mIsFocusingByVolumeKey:Z

.field private mIsSensitivitySmoothingModeSupported:Z

.field private mIsoPage:Landroid/widget/LinearLayout;

.field private mIsoSetting:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

.field private final mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;

.field private mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

.field private final mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;

.field private mMessageable:Lcom/sonymobile/cinemapro/Messageable;

.field private mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

.field private mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

.field private final mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;

.field private final mPullFocusButton1stListener:Landroid/view/View$OnClickListener;

.field private final mPullFocusButton2ndListener:Landroid/view/View$OnClickListener;

.field private final mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;

.field private mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

.field private final mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;

.field private final mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;

.field private mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

.field private mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

.field private mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmChangeLocation(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mChangeLocation:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusMovingControlListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusMovingController:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusPage(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusPage:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusRange(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsFocusingByVolumeKey(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsFocusingByVolumeKey:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsoPage(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsoPage:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsoSetting(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsoSetting:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMessageable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/Messageable;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPreviewRequestable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/PreviewRequestable;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmChangeLocation(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mChangeLocation:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    return-void
.end method

.method static bridge synthetic -$$Nest$mdisableFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->disableFragment()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetFocusLabelPosition1st(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)I
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getFocusLabelPosition1st()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetFocusLabelPosition2nd(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)I
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getFocusLabelPosition2nd()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetFocusSpeed(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)F
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getFocusSpeed()F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetNextDisp(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/setting/parameters/Disp;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getNextDisp(Lcom/sonymobile/cinemapro/setting/parameters/Disp;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextPeaking(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getNextPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleFocusRangeChanged(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->handleFocusRangeChanged(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRecordButtonCanceled(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->handleRecordButtonCanceled()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRecordButtonPressed(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->handleRecordButtonPressed()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleRecordButtonReleased(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->handleRecordButtonReleased()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyKeyEvent(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->notifyKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monProjectLoadCompleted(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monProjectUpdated(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->onProjectUpdated(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateThermalAlertVisibility(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateThermalAlertVisibility(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTimeCode(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateTimeCode(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateValueText(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateValueText(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 81
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 85
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;

    .line 88
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;

    .line 90
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;

    .line 93
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;

    .line 96
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;

    .line 98
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;

    .line 100
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isExternalMicConnected()Z

    move-result v2

    invoke-direct {v0, p0, v2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Z)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;

    .line 102
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$1;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRangeSliderListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 123
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$2;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mPullFocusButton1stListener:Landroid/view/View$OnClickListener;

    .line 135
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mPullFocusButton2ndListener:Landroid/view/View$OnClickListener;

    .line 171
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;

    const/4 v0, 0x0

    .line 179
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsSensitivitySmoothingModeSupported:Z

    .line 181
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->PREVIEW_TAB:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mChangeLocation:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    return-void
.end method

.method private applyProjectSettingsToView(Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 738
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x7f090152

    .line 742
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 743
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v0

    if-eqz p1, :cond_1

    if-eqz v0, :cond_1

    .line 745
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonyericsson/cameracommon/storage/Storage;->getRemainStorage(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)J

    move-result-wide v0

    .line 746
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    invoke-virtual {p1, p0, v0, v1}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->updateMemoryType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;J)V

    :cond_1
    :goto_0
    return-void
.end method

.method private applySettingsValueToViews()V
    .locals 4

    .line 663
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    if-nez v0, :cond_0

    return-void

    .line 667
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 671
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const v1, 0x7f0901e7

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateValueText(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;I)V

    .line 672
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const v1, 0x7f090134

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateValueText(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;I)V

    .line 673
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const v1, 0x7f090149

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateValueText(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;I)V

    .line 674
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const v1, 0x7f090141

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateValueText(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;I)V

    .line 675
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const v1, 0x7f09018b

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateValueText(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;I)V

    .line 677
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900f3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    .line 678
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->FIXED:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    const/4 v3, 0x0

    if-eq v1, v2, :cond_2

    .line 679
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusPage:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 680
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 681
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I

    move-result v2

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getFocusLabelEnabled()Z

    move-result v3

    .line 680
    invoke-virtual {v0, v1, v2, v3}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setFocusRange(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;IZ)V

    .line 683
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getFocusLabelPosition1st()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setFocusLabelPosition1st(I)V

    .line 684
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getFocusLabelPosition2nd()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setFocusLabelPosition2nd(I)V

    goto :goto_0

    .line 686
    :cond_2
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getFocusLabelEnabled()Z

    move-result v1

    invoke-virtual {v0, v3, v1}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->changeFocusRangeDisplay(ZZ)V

    .line 687
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusPage:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private consumeKeyMaualFocus(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 4

    .line 752
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    const/4 v2, 0x1

    .line 765
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    if-ne v0, v1, :cond_0

    return v2

    .line 756
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 760
    :cond_1
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x0

    if-eq p1, v2, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    goto :goto_0

    .line 773
    :cond_2
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_3

    .line 774
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_6

    .line 775
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsFocusingByVolumeKey:Z

    .line 776
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setFocusNearPressed(Ljava/lang/Boolean;)V

    goto :goto_0

    .line 779
    :cond_3
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsFocusingByVolumeKey:Z

    .line 780
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setFocusNearPressed(Ljava/lang/Boolean;)V

    goto :goto_0

    .line 762
    :cond_4
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_5

    .line 763
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_6

    .line 764
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsFocusingByVolumeKey:Z

    .line 765
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setFocusFarPressed(Ljava/lang/Boolean;)V

    goto :goto_0

    .line 768
    :cond_5
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsFocusingByVolumeKey:Z

    .line 769
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setFocusFarPressed(Ljava/lang/Boolean;)V

    :cond_6
    :goto_0
    return v2
.end method

.method private disableFragment()V
    .locals 1

    .line 658
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 659
    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    return-void
.end method

.method private getFocusLabelEnabled()Z
    .locals 1

    .line 609
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private getFocusLabelPosition1st()I
    .locals 1

    .line 613
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_1ST:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getFocusLabelPosition2nd()I
    .locals 1

    .line 617
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_2ND:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getFocusSpeed()F
    .locals 1

    .line 621
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 622
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->getFocusSpeedValue()F

    move-result p0

    return p0
.end method

.method private getNextDisp(Lcom/sonymobile/cinemapro/setting/parameters/Disp;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;
    .locals 0

    .line 456
    sget-object p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 462
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ON:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-object p0

    .line 460
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ON:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-object p0

    .line 458
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-object p0
.end method

.method private getNextPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 0

    .line 467
    sget-object p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 473
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0

    .line 471
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0

    .line 469
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0
.end method

.method private handleFocusRangeChanged(I)V
    .locals 2

    .line 647
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    if-eqz v0, :cond_0

    .line 648
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V

    .line 649
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_0
    return-void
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
    .locals 1

    .line 631
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_2

    .line 632
    const-string v0, "requestStopRecording"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 633
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->canStopRecording()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 634
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStopRecording()V

    .line 635
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    if-eqz v0, :cond_0

    .line 636
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/PreviewRequestable;->requestScaleDownAnimation()V

    .line 638
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->disableFragment()V

    goto :goto_0

    .line 640
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->handleRecordButtonCanceled()V

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private notifyKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 2

    .line 788
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 792
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->consumeKeyMaualFocus(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method private onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 809
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-nez v0, :cond_0

    .line 810
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 812
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->copyFrom(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    .line 813
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->setClipId(Landroid/view/View;)V

    .line 814
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->applyProjectSettingsToView(Landroid/view/View;)V

    return-void
.end method

.method private onProjectUpdated(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 818
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-nez v0, :cond_0

    return-void

    .line 821
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->copyFrom(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    .line 822
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->setClipId(Landroid/view/View;)V

    return-void
.end method

.method private setClipId(Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 799
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const v0, 0x7f0900b1

    .line 802
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 803
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 804
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getLastClipId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 803
    const-string v1, "%03d"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 805
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private updateLayout(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const p0, 0x7f0900dc

    .line 588
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 589
    new-instance p1, Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-direct {p1}, Landroidx/constraintlayout/widget/ConstraintSet;-><init>()V

    .line 591
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 592
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    .line 594
    sget-object v1, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 599
    :cond_1
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c006e

    invoke-virtual {p1, v0, v1}, Landroidx/constraintlayout/widget/ConstraintSet;->load(Landroid/content/Context;I)V

    goto :goto_0

    .line 596
    :cond_2
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/ConstraintLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c006c

    invoke-virtual {p1, v0, v1}, Landroidx/constraintlayout/widget/ConstraintSet;->load(Landroid/content/Context;I)V

    .line 605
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

    .line 1073
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 1074
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isExternalMicConnected()Z

    move-result p1

    if-eqz p1, :cond_1

    const p1, 0x7f100175

    .line 1075
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 1077
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->LR:Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    if-ne p1, v0, :cond_2

    const p1, 0x7f100176

    .line 1078
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_2
    const p1, 0x7f100177

    .line 1080
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(I)V

    :goto_0
    return-void
.end method

.method private updateStorageInfo(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090152

    .line 1012
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 1014
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    .line 1013
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->setRemainingMemoryFormatType(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)V

    .line 1015
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getMinRecordingFileSize()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/view/widget/MemoryView;->onRecordingFileSizeChanged(J)V

    return-void
.end method

.method private updateThermalAlertVisibility(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V
    .locals 1

    .line 724
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090228

    .line 729
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 731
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

    .line 733
    :goto_1
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    return-void
.end method

.method private updateTimeCode(J)V
    .locals 3

    .line 712
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f090203

    .line 716
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;

    .line 717
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 718
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 719
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr p0, v2

    long-to-float p1, p1

    mul-float/2addr p1, p0

    float-to-long p0, p1

    .line 720
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result p2

    invoke-virtual {v0, p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/TimeCodeTextView;->setTimeCode(JI)V

    return-void
.end method

.method private updateValueText(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;I)V
    .locals 1

    .line 692
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto :goto_0

    .line 695
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    if-nez p2, :cond_1

    return-void

    .line 699
    :cond_1
    instance-of v0, p1, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    if-eqz v0, :cond_2

    .line 700
    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->getShutterSpeedValue()F

    move-result p0

    .line 701
    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 702
    :cond_2
    instance-of v0, p1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    if-eqz v0, :cond_3

    .line 703
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(I)V

    .line 704
    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 705
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getFocalLengthContentDescription(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 704
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 707
    :cond_3
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(I)V

    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 479
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 481
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p1, :cond_0

    .line 482
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 484
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    if-eqz p1, :cond_1

    .line 485
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 486
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->registerSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    :cond_1
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    const p2, 0x7f0c0068

    const/4 p3, 0x0

    .line 187
    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 188
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateLayout(Landroid/view/View;)V

    .line 190
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    .line 192
    instance-of p3, p2, Lcom/sonymobile/cinemapro/CameraAccessor;

    const v0, 0x7f090152

    if-eqz p3, :cond_1

    .line 193
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/CameraAccessor;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 194
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 195
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;

    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V

    .line 196
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 197
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;

    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V

    .line 199
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p3}, Lcom/sonymobile/cinemapro/CameraAccessor;->getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 202
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 201
    invoke-interface {p3, v1}, Lcom/sonyericsson/cameracommon/storage/Storage;->addStorageStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageStateListener;)V

    .line 204
    :cond_0
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p3}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p3

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 205
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p3

    invoke-static {p3}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p3

    .line 207
    invoke-static {p3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isVideoSensitivitySmoothingModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p3

    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsSensitivitySmoothingModeSupported:Z

    .line 210
    :cond_1
    instance-of p3, p2, Lcom/sonymobile/cinemapro/PreviewRequestable;

    if-eqz p3, :cond_2

    .line 211
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/PreviewRequestable;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    .line 214
    :cond_2
    instance-of p3, p2, Lcom/sonymobile/cinemapro/Messageable;

    if-eqz p3, :cond_3

    .line 215
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/Messageable;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    .line 216
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 217
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;

    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/Messageable;->registerMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    .line 220
    :cond_3
    instance-of p3, p2, Lcom/sonymobile/cinemapro/SystemEventNotifier;

    const v1, 0x7f09008c

    if-eqz p3, :cond_4

    .line 221
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/SystemEventNotifier;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    .line 223
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;

    .line 222
    invoke-interface {p3, v2}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->registerSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    .line 226
    :cond_4
    instance-of p3, p2, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v2, 0x7f090086

    if-eqz p3, :cond_5

    .line 227
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v3, 0x7f090203

    .line 229
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 228
    invoke-interface {p3, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 230
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 231
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 230
    invoke-interface {p3, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 232
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v3, 0x7f0901f4

    .line 233
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 232
    invoke-interface {p3, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 234
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 235
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 234
    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 236
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 237
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 236
    invoke-interface {p3, v0}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 240
    :cond_5
    instance-of p3, p2, Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    if-eqz p3, :cond_6

    .line 241
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    .line 242
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 243
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;

    .line 244
    invoke-interface {p3, v0}, Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;->registerRecordButtonEventListener(Lcom/sonymobile/cinemapro/RecordButtonEventNotifier$RecordButtonEventListener;)V

    .line 247
    :cond_6
    instance-of p3, p2, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz p3, :cond_7

    .line 248
    check-cast p2, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    .line 249
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;

    invoke-virtual {p2, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 250
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;

    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->registerKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    .line 253
    :cond_7
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p2

    .line 254
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;

    .line 253
    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->registerAudioRecordListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;)V

    .line 255
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->registerAudioResourceChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;)V

    const p2, 0x7f0900f3

    .line 258
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    .line 259
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRangeSliderListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 260
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mPullFocusButton1stListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setOnPullFocus1stClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mPullFocusButton2ndListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setOnPullFocus2ndClickListener(Landroid/view/View$OnClickListener;)V

    .line 262
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$4;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$4;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setOnFocusFarPressListener(Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;)V

    .line 288
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusRange:Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->setOnFocusNearPressListener(Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;)V

    .line 315
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->setClipId(Landroid/view/View;)V

    .line 317
    new-instance p2, Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-direct {p2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusMovingController:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    .line 318
    new-instance p2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$6;

    invoke-direct {p2, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$6;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusMovingControlListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    const p2, 0x7f0900ea

    .line 326
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;

    .line 327
    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$7;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$7;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->setOnCheckedChangedListener(Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton$OnCheckedChangedListener;)V

    const p2, 0x7f0900d2

    .line 340
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 p3, 0x0

    .line 341
    invoke-virtual {p2, p3}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 342
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$8;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$8;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090230

    .line 350
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    const v0, 0x7f0900f2

    .line 351
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusPage:Landroid/widget/LinearLayout;

    const v0, 0x7f090132

    .line 352
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsoPage:Landroid/widget/LinearLayout;

    const v0, 0x7f090133

    .line 353
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901ae

    .line 354
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090134

    .line 355
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 356
    iget-boolean v3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsSensitivitySmoothingModeSupported:Z

    if-eqz v3, :cond_8

    const p2, 0x7f0901de

    .line 357
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsoSetting:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    .line 358
    new-instance p2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;

    invoke-direct {p2, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 379
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsoSetting:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->init(Lcom/sonymobile/cinemapro/CameraAccessor;)V

    .line 380
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsoSetting:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-virtual {v2, p2}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->setIsoSettingViewListener(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;)V

    const p2, 0x7f0900f7

    .line 382
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v2, 0x1

    .line 383
    invoke-virtual {p2, v2}, Landroid/view/View;->setSelected(Z)V

    .line 385
    new-instance v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$10;

    invoke-direct {v2, p0, v0, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$10;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    new-instance v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$11;

    invoke-direct {v2, p0, p2, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$11;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 413
    new-instance v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$12;

    invoke-direct {v2, p0, p2, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$12;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    :cond_8
    const/16 v3, 0x8

    .line 427
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 428
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 429
    invoke-virtual {v1, p3}, Landroid/view/View;->setClickable(Z)V

    .line 430
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f060074

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 433
    :goto_0
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 434
    invoke-interface {p2}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p2, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 433
    invoke-static {p2}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPeakingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p2

    if-eqz p2, :cond_9

    const p2, 0x7f0901af

    .line 435
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const v0, 0x7f09018b

    .line 436
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 437
    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 438
    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$13;

    invoke-direct {p3, p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$13;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Landroid/widget/TextView;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_9
    return-object p1
.end method

.method public onDestroyView()V
    .locals 7

    .line 508
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    const/4 v0, 0x0

    .line 510
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 512
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 513
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 514
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 515
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 516
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 517
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz v1, :cond_0

    .line 518
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$KeyEventListenerImpl;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->unregisterKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    .line 520
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object v1

    .line 521
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const v3, 0x7f090152

    if-eqz v2, :cond_3

    .line 522
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;

    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V

    .line 523
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mProjectInfoListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;

    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V

    .line 524
    iget-boolean v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsSensitivitySmoothingModeSupported:Z

    if-eqz v2, :cond_1

    .line 525
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mIsoSetting:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->finish()V

    :cond_1
    if-eqz v1, :cond_2

    .line 528
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 531
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/view/widget/MemoryView;

    .line 530
    invoke-interface {v2, v4}, Lcom/sonyericsson/cameracommon/storage/Storage;->removeStorageStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageStateListener;)V

    .line 534
    :cond_2
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 537
    :cond_3
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mPreviewRequestable:Lcom/sonymobile/cinemapro/PreviewRequestable;

    .line 539
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    if-eqz v2, :cond_4

    .line 540
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$MessageDialogListenerImpl;

    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/Messageable;->unregisterMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    .line 541
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    .line 544
    :cond_4
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    const v4, 0x7f09008c

    if-eqz v2, :cond_6

    .line 545
    iget-object v5, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$SystemEventListenerImpl;

    invoke-interface {v2, v5}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->unregisterSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    if-eqz v1, :cond_5

    .line 547
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    .line 548
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/cinemapro/view/widget/BatteryTextView;

    .line 547
    invoke-interface {v2, v5}, Lcom/sonymobile/cinemapro/SystemEventNotifier;->unregisterSystemEventListener(Lcom/sonymobile/cinemapro/SystemEventNotifier$SystemEventListener;)V

    .line 550
    :cond_5
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mSystemEventNotifier:Lcom/sonymobile/cinemapro/SystemEventNotifier;

    .line 553
    :cond_6
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v5, 0x7f090086

    if-eqz v2, :cond_8

    if-eqz v1, :cond_7

    .line 556
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 555
    invoke-interface {v2, v6}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 557
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v6, 0x7f0901f4

    .line 558
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 557
    invoke-interface {v2, v6}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 559
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v6, 0x7f090203

    .line 560
    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 559
    invoke-interface {v2, v6}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 561
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 562
    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 561
    invoke-interface {v2, v4}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 563
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 564
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 563
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 566
    :cond_7
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 569
    :cond_8
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    if-eqz v2, :cond_9

    .line 570
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordButtonEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;

    .line 571
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;->unregisterRecordButtonEventListener(Lcom/sonymobile/cinemapro/RecordButtonEventNotifier$RecordButtonEventListener;)V

    .line 572
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mRecordButtonEventNotifier:Lcom/sonymobile/cinemapro/RecordButtonEventNotifier;

    :cond_9
    if-eqz v1, :cond_a

    .line 576
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    .line 577
    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;

    .line 576
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->unregisterAudioRecordListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;)V

    .line 578
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->unregisterAudioResourceChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;)V

    :cond_a
    return-void
.end method

.method public onPause()V
    .locals 0

    .line 502
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 503
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->mFocusMovingController:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 492
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 494
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->applySettingsValueToViews()V

    .line 495
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->applyProjectSettingsToView(Landroid/view/View;)V

    .line 496
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateStorageInfo(Landroid/view/View;)V

    .line 497
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->updateMic(Landroid/view/View;)V

    return-void
.end method
