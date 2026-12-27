.class public Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;
.source "DispCustomDialog.java"


# instance fields
.field private mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;


# direct methods
.method static bridge synthetic -$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextFrameLine(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;)Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->getNextFrameLine(Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;)Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextGridLine(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Lcom/sonymobile/cinemapro/setting/parameters/GridLine;)Lcom/sonymobile/cinemapro/setting/parameters/GridLine;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->getNextGridLine(Lcom/sonymobile/cinemapro/setting/parameters/GridLine;)Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextHistogram(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->getNextHistogram(Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetNextMeteredManual(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->getNextMeteredManual(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;-><init>()V

    return-void
.end method

.method private getNextFrameLine(Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;)Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;
    .locals 0

    .line 208
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_4

    const/4 p1, 0x2

    if-eq p0, p1, :cond_3

    const/4 p1, 0x3

    if-eq p0, p1, :cond_2

    const/4 p1, 0x4

    if-eq p0, p1, :cond_1

    const/4 p1, 0x5

    if-eq p0, p1, :cond_0

    .line 220
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object p0

    .line 218
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_39_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object p0

    .line 216
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object p0

    .line 214
    :cond_2
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_4_3:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object p0

    .line 212
    :cond_3
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_16_9:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object p0

    .line 210
    :cond_4
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_00_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object p0
.end method

.method private getNextGridLine(Lcom/sonymobile/cinemapro/setting/parameters/GridLine;)Lcom/sonymobile/cinemapro/setting/parameters/GridLine;
    .locals 0

    .line 225
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 231
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    return-object p0

    .line 229
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ON:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    return-object p0

    .line 227
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    return-object p0
.end method

.method private getNextHistogram(Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;
    .locals 0

    .line 236
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 242
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    return-object p0

    .line 240
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->LUMINANCE:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    return-object p0

    .line 238
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    return-object p0
.end method

.method private getNextMeteredManual(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
    .locals 0

    .line 247
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$5;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 253
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-object p0

    .line 251
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-object p0

    .line 249
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-object p0
.end method

.method private setNextFocus(Landroid/view/View;)V
    .locals 4

    const p0, 0x7f090139

    .line 180
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    if-eqz p0, :cond_4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 183
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 184
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 185
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_0

    .line 186
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v1, v2, :cond_3

    if-eqz v0, :cond_3

    .line 187
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setNextFocusDownId(I)V

    goto :goto_2

    :cond_0
    if-nez v0, :cond_1

    const v0, 0x7f09023f

    .line 192
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 193
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 194
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setNextFocusUpId(I)V

    goto :goto_1

    .line 196
    :cond_1
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 197
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 199
    :goto_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne v1, v0, :cond_2

    .line 200
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setNextFocusDownId(I)V

    :cond_2
    move-object v0, v2

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method


# virtual methods
.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p0, 0x7f0c0043

    const/4 v0, 0x0

    .line 166
    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method protected getTitleId()I
    .locals 0

    const p0, 0x7f100122

    return p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 6

    .line 50
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onActivityCreated(Landroid/os/Bundle;)V

    .line 52
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p1, :cond_0

    .line 53
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 60
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 64
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    .line 63
    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHistogramSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    const v1, 0x7f09011f

    .line 65
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v3, 0x7f090120

    .line 66
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v1, :cond_2

    if-eqz v3, :cond_2

    .line 68
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 69
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->HISTOGRAM:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 70
    invoke-interface {v4, v5}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v4

    .line 69
    invoke-static {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    .line 71
    new-instance v4, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$1;

    invoke-direct {v4, p0, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Landroid/widget/TextView;)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 88
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isMeteredManualSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 90
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09015e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 91
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->getView()Landroid/view/View;

    move-result-object v1

    const v3, 0x7f09015d

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 92
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 93
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->METERED_MANUAL:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 94
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    .line 93
    invoke-static {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 95
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->METERED_MANUAL:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 96
    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    .line 95
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->initMeteredManual(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V

    .line 97
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$2;

    invoke-direct {v2, p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    const v0, 0x7f090110

    .line 112
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090111

    .line 113
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    .line 116
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    .line 115
    invoke-static {v2}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/GridLine;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 117
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$3;

    invoke-direct {v2, p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$3;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_4
    const v0, 0x7f090105

    .line 133
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090106

    .line 134
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz v0, :cond_5

    if-eqz p1, :cond_5

    .line 137
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    .line 136
    invoke-static {v1}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 138
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$4;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$4;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_5
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 40
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const p1, 0x7f0901e0

    .line 42
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-object p0
.end method

.method public onDestroyView()V
    .locals 0

    .line 171
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onDestroyView()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 156
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onResume()V

    .line 157
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 160
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->setNextFocus(Landroid/view/View;)V

    :cond_0
    return-void
.end method
