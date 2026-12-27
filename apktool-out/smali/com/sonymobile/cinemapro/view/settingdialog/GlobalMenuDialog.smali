.class public Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;
.source "GlobalMenuDialog.java"


# static fields
.field private static final FONT_SCALE_HUGE:F = 1.3f


# instance fields
.field private mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;


# direct methods
.method static bridge synthetic -$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextCameraKey(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;)Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getNextCameraKey(Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;)Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextPeaking(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getNextPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextPeakingColor(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getNextPeakingColor(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextRecordButtonPosition(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;)Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getNextRecordButtonPosition(Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;)Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextRemainingMemoryFormat(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getNextRemainingMemoryFormat(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextVolumeKey(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;)Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getNextVolumeKey(Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;)Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misStabilizerSupported(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->isStabilizerSupported()Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 65
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;-><init>()V

    return-void
.end method

.method private adjustLayout()V
    .locals 3

    const/16 v0, 0xc

    .line 652
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 667
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    .line 668
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$23;

    invoke-direct {v2, p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$23;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;[I)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void

    :array_0
    .array-data 4
        0x7f09017b
        0x7f0900ac
        0x7f0900d3
        0x7f0901f5
        0x7f090087
        0x7f0901bb
        0x7f090151
        0x7f090248
        0x7f0900ab
        0x7f090006
        0x7f0901f1
        0x7f09019e
    .end array-data
.end method

.method private getNextCameraKey(Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;)Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;
    .locals 0

    .line 711
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$24;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_2

    const/4 p1, 0x2

    if-eq p0, p1, :cond_1

    const/4 p1, 0x3

    if-eq p0, p1, :cond_0

    .line 719
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    return-object p0

    .line 717
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    return-object p0

    .line 715
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    return-object p0

    .line 713
    :cond_2
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->GRAB:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    return-object p0
.end method

.method private getNextPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 0

    .line 757
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$24;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 763
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0

    .line 761
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0

    .line 759
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0
.end method

.method private getNextPeakingColor(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
    .locals 0

    .line 768
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$24;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$PeakingColor:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_3

    const/4 p1, 0x2

    if-eq p0, p1, :cond_2

    const/4 p1, 0x3

    if-eq p0, p1, :cond_1

    const/4 p1, 0x4

    if-eq p0, p1, :cond_0

    .line 778
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->WHITE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object p0

    .line 776
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->WHITE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object p0

    .line 774
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->BLUE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object p0

    .line 772
    :cond_2
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->YELLOW:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object p0

    .line 770
    :cond_3
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->RED:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object p0
.end method

.method private getNextRecordButtonPosition(Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;)Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;
    .locals 0

    .line 700
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$24;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_0

    .line 706
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->LOWER:Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    return-object p0

    .line 702
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->UPPER:Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    return-object p0
.end method

.method private getNextRemainingMemoryFormat(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;
    .locals 0

    .line 746
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$24;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RemainingMemoryFormat:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 752
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->TIME:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    return-object p0

    .line 750
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->CAPACITY:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    return-object p0

    .line 748
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->TIME:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    return-object p0
.end method

.method private getNextVolumeKey(Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;)Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;
    .locals 0

    .line 724
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$24;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_5

    const/4 p1, 0x2

    if-eq p0, p1, :cond_4

    const/4 p1, 0x3

    if-eq p0, p1, :cond_2

    const/4 p1, 0x4

    if-eq p0, p1, :cond_1

    const/4 p1, 0x5

    if-eq p0, p1, :cond_0

    .line 740
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object p0

    .line 738
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object p0

    .line 736
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object p0

    .line 730
    :cond_2
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->isOpticalZoomSupported()Z

    move-result p0

    if-eqz p0, :cond_3

    .line 731
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ZOOM:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object p0

    .line 733
    :cond_3
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object p0

    .line 728
    :cond_4
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->FOCUS:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object p0

    .line 726
    :cond_5
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->VOLUME:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object p0
.end method

.method private isStabilizerSupported()Z
    .locals 5

    .line 640
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 642
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 643
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 644
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 645
    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 646
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 647
    invoke-interface {p0, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    .line 642
    invoke-static {v0, v1, v2, v3, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->isStabilizerSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p0, 0x7f0c0046

    const/4 v0, 0x0

    .line 691
    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method protected getTitleId()I
    .locals 0

    const p0, 0x7f1001a5

    return p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v6, p0

    .line 89
    invoke-super/range {p0 .. p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onActivityCreated(Landroid/os/Bundle;)V

    .line 91
    iget-object v0, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 92
    iget-object v0, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    iput-object v0, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 95
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_1

    return-void

    .line 100
    :cond_1
    iget-object v0, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 102
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 103
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    const v1, 0x7f09017a

    .line 106
    invoke-virtual {v7, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 108
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$1;

    invoke-direct {v2, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    const v1, 0x7f0900ac

    .line 117
    invoke-virtual {v7, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 119
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$2;

    invoke-direct {v2, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    const v1, 0x7f0901ff

    .line 129
    invoke-virtual {v7, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090200

    .line 130
    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/TextView;

    const v2, 0x3fa66666    # 1.3f

    cmpl-float v9, v0, v2

    const v10, 0x7f0700c2

    if-ltz v9, :cond_4

    .line 132
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 135
    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->isStabilizerSupported()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 137
    iget-object v2, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    goto :goto_0

    .line 138
    :cond_5
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    .line 136
    :goto_0
    invoke-static {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(I)V

    .line 139
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 140
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$3;

    invoke-direct {v0, v6, v8, v5}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$3;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Landroid/widget/TextView;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 182
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isMultiFrameHdrModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    .line 184
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090119

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 185
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090118

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    .line 186
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v2

    const v3, 0x7f09011a

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    const/16 v13, 0x8

    const/4 v14, 0x0

    if-nez v0, :cond_6

    .line 188
    invoke-virtual {v1, v13}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    .line 190
    :cond_6
    invoke-virtual {v1, v14}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    if-ltz v9, :cond_7

    .line 193
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v11, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 198
    :cond_7
    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    iget-object v1, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 199
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    iget-object v2, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 200
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 201
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v2

    .line 202
    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isHybridZoomSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    .line 197
    invoke-static {v0, v1, v2, v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isMultiFrameHdrModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;IZ)Z

    move-result v2

    .line 203
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09011b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/TextView;

    if-nez v2, :cond_8

    .line 205
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_2

    .line 207
    :cond_8
    iget-object v0, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 208
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    .line 207
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(I)V

    .line 210
    :goto_2
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 211
    new-instance v15, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object v3, v8

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;ZLcom/sonymobile/cinemapro/configuration/parameters/Lens;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v11, v15}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 250
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$5;

    invoke-direct {v0, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$5;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v12, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 261
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09028f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 263
    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    .line 262
    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isWbTemperatureSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 264
    invoke-virtual {v0, v14}, Landroid/view/View;->setVisibility(I)V

    .line 265
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090290

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-ltz v9, :cond_9

    .line 267
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_9
    if-eqz v1, :cond_b

    .line 271
    iget-object v2, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 272
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    .line 271
    invoke-static {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 273
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;

    invoke-direct {v2, v6, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    .line 302
    :cond_a
    invoke-virtual {v0, v13}, Landroid/view/View;->setVisibility(I)V

    .line 306
    :cond_b
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900e1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-ltz v9, :cond_c

    .line 308
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 313
    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901ab

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 315
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0901ac

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-ltz v9, :cond_d

    .line 317
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_d
    if-eqz v0, :cond_e

    if-eqz v1, :cond_e

    .line 322
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 323
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    .line 321
    invoke-static {v2}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 324
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$7;

    invoke-direct {v2, v6, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$7;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 341
    :cond_e
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0900d3

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 343
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$8;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$8;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 353
    :cond_f
    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 352
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPeakingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 354
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09010d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 355
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09010e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/ImageView;

    .line 356
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09010f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/TextView;

    .line 357
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090187

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 358
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09018b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    .line 359
    invoke-virtual {v8, v14}, Landroid/view/View;->setVisibility(I)V

    .line 360
    iget-object v0, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 361
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    .line 360
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(I)V

    .line 362
    new-instance v11, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;

    move-object v0, v11

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-virtual {v8, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-ltz v9, :cond_10

    .line 384
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {v8, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 389
    :cond_10
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090189

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 390
    invoke-virtual {v0, v14}, Landroid/view/View;->setVisibility(I)V

    .line 391
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f09018a

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 392
    iget-object v2, v6, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING_COLOR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 393
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    .line 392
    invoke-static {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 394
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$10;

    invoke-direct {v2, v6, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$10;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-ltz v9, :cond_11

    .line 408
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 414
    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901f5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 416
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$11;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$11;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_12
    const v0, 0x7f090248

    .line 427
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 429
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$12;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$12;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 439
    :cond_13
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090087

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 441
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$13;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$13;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_14
    const v0, 0x7f090006

    .line 461
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 463
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sonyericsson/cameracommon/utility/CommonUtility;->isCtaPackageInstalled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 464
    invoke-virtual {v0, v13}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 466
    :cond_15
    invoke-virtual {v0, v14}, Landroid/view/View;->setVisibility(I)V

    .line 467
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$14;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$14;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_16
    :goto_4
    const v0, 0x7f0900ab

    .line 479
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 481
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$15;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$15;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_17
    const v0, 0x7f09019e

    .line 498
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 501
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sonyericsson/cameracommon/utility/CommonUtility;->isCtaPackageInstalled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_18

    move v1, v14

    goto :goto_5

    :cond_18
    move v1, v13

    .line 500
    :goto_5
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 502
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$16;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$16;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_19
    const v0, 0x7f0901f1

    .line 518
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 521
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sonyericsson/cameracommon/utility/CommonUtility;->isSystemApp(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1a

    move v13, v14

    .line 520
    :cond_1a
    invoke-virtual {v0, v13}, Landroid/view/View;->setVisibility(I)V

    .line 522
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$17;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$17;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 533
    :cond_1b
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09009e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09009f

    .line 534
    invoke-virtual {v7, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-ltz v9, :cond_1c

    .line 536
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_1c
    if-eqz v0, :cond_1d

    if-eqz v1, :cond_1d

    .line 541
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    .line 540
    invoke-static {v2}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 542
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$18;

    invoke-direct {v2, v6, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$18;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 558
    :cond_1d
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09027e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09027f

    .line 559
    invoke-virtual {v7, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-ltz v9, :cond_1e

    .line 561
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_1e
    if-eqz v0, :cond_1f

    if-eqz v1, :cond_1f

    .line 566
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    .line 565
    invoke-static {v2}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 567
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$19;

    invoke-direct {v2, v6, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$19;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 584
    :cond_1f
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901b1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 586
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0901b2

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-ltz v9, :cond_20

    .line 588
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_20
    if-eqz v0, :cond_22

    if-eqz v1, :cond_22

    .line 593
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 594
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    .line 592
    invoke-static {v2}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 595
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$20;

    invoke-direct {v2, v6, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$20;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901bb

    .line 612
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 614
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$21;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$21;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_21
    const v0, 0x7f090151

    .line 623
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 625
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$22;

    invoke-direct {v1, v6}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$22;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_22
    if-ltz v9, :cond_23

    .line 635
    invoke-direct/range {p0 .. p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->adjustLayout()V

    :cond_23
    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 73
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onAttach(Landroid/content/Context;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 80
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const p1, 0x7f0901e0

    .line 82
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-object p0
.end method
