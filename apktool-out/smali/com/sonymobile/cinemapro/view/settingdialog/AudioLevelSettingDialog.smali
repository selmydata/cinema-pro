.class public Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
.source "AudioLevelSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;
    }
.end annotation


# static fields
.field private static final PICKER_ROW_COUNT:I = 0x3


# instance fields
.field private final mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;

.field private mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

.field private mValues:[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;


# direct methods
.method static bridge synthetic -$$Nest$mUpdateMicSetting(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->UpdateMicSetting()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetNextMic(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;Lcom/sonymobile/cinemapro/setting/parameters/Mic;)Lcom/sonymobile/cinemapro/setting/parameters/Mic;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getNextMic(Lcom/sonymobile/cinemapro/setting/parameters/Mic;)Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 45
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;-><init>()V

    .line 53
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;

    return-void
.end method

.method private UpdateMicSetting()V
    .locals 2

    .line 236
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 238
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    const v0, 0x7f090160

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 239
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isExternalMicConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f100216

    .line 240
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    const/4 v0, 0x0

    .line 241
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    goto :goto_0

    .line 244
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    .line 243
    invoke-static {v0}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/Mic;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    .line 245
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isRearMicSupported()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 246
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method private getNextMic(Lcom/sonymobile/cinemapro/setting/parameters/Mic;)Lcom/sonymobile/cinemapro/setting/parameters/Mic;
    .locals 0

    .line 330
    sget-object p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$4;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1

    const/4 p1, 0x2

    if-eq p0, p1, :cond_0

    .line 336
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->LR:Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    return-object p0

    .line 334
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->REAR:Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    return-object p0

    .line 332
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->LR:Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    return-object p0
.end method

.method private getValues()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;
    .locals 2

    .line 281
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    if-nez v0, :cond_0

    .line 282
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 284
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    return-object p0
.end method

.method private setAudioLevelMeter(Landroid/view/View;)V
    .locals 3

    const v0, 0x7f090086

    .line 317
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 318
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    .line 319
    instance-of v2, v1, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    if-eqz v2, :cond_0

    .line 320
    check-cast v1, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    .line 322
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 321
    invoke-interface {v1, p0}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->registerUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 324
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p0

    .line 325
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;

    .line 324
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->registerAudioRecordListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;)V

    return-void
.end method


# virtual methods
.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p0, 0x7f0c0041

    const/4 v0, 0x0

    .line 254
    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method protected getDefaultIndex()I
    .locals 4

    .line 289
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioLevel()Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 290
    :goto_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v3

    array-length v3, v3

    if-ge v2, v3, :cond_1

    .line 291
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v3

    aget-object v3, v3, v2

    if-ne v0, v3, :cond_0

    return v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method protected getDisplayValues()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 264
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 265
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 266
    invoke-static {v4}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected getEnabledItemList()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 273
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 274
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    const/4 v3, 0x1

    .line 275
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected getTitleId()I
    .locals 0

    const p0, 0x7f1001ac

    return p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 12

    .line 91
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onActivityCreated(Landroid/os/Bundle;)V

    .line 92
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090177

    .line 97
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 98
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f09015f

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 99
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getView()Landroid/view/View;

    move-result-object v3

    const v4, 0x7f09012e

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getView()Landroid/view/View;

    move-result-object v4

    const v5, 0x7f090160

    invoke-virtual {v4, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 103
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x7f09009a

    .line 105
    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 107
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x7f090296

    .line 109
    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    const v9, 0x7f090060

    .line 111
    invoke-virtual {p1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    const v10, 0x7f09023f

    .line 113
    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 114
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v10

    if-eqz v10, :cond_1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    iget v10, v10, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v11, 0x1a4

    if-le v10, v11, :cond_1

    .line 116
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f0700e3

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 118
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v10, 0x7f0700a2

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 120
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 122
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 124
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v9, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 126
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    goto :goto_0

    .line 129
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f0700e4

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 131
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v10, 0x7f0700a3

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 133
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 135
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 137
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v9, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 139
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 144
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v2, 0x8

    if-eqz p1, :cond_3

    .line 146
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isWindNoiseReductionSupported()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 147
    new-instance v5, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$1;

    invoke-direct {v5, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;)V

    invoke-virtual {p1, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 155
    :cond_2
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 160
    :cond_3
    :goto_1
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isRearMicSupported()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_4

    .line 161
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$2;

    invoke-direct {v2, p0, v4}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$3;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$3;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    const/4 p0, 0x1

    .line 194
    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 195
    invoke-virtual {v1, p0}, Landroid/view/View;->setEnabled(Z)V

    .line 198
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setNextFocusUpId(I)V

    .line 199
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 200
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 201
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 202
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 203
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 204
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 205
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 206
    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v3, p0}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 207
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 208
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 209
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 210
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setNextFocusRightId(I)V

    goto :goto_2

    .line 213
    :cond_4
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v5, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v5}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    .line 212
    invoke-static {p0}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/Mic;)I

    move-result p0

    invoke-virtual {v4, p0}, Landroid/widget/TextView;->setText(I)V

    .line 214
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 215
    invoke-virtual {v1, v6}, Landroid/view/View;->setEnabled(Z)V

    const/4 p0, 0x0

    .line 216
    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 220
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setNextFocusUpId(I)V

    .line 221
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 222
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 223
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 224
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setNextFocusRightId(I)V

    :goto_2
    return-void
.end method

.method protected onCloseDialog()V
    .locals 5

    .line 305
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getMarkedPosition()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 307
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v1

    aget-object v0, v1, v0

    .line 308
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioLevel()Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v1

    .line 309
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v4, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {v2, v0, v1, v3, v4}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAudioLevelChange(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    .line 313
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onCloseDialog()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 60
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    const p2, 0x7f090177

    .line 62
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    const/4 p3, 0x3

    .line 63
    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setRowCount(I)V

    .line 64
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->setAudioLevelMeter(Landroid/view/View;)V

    .line 65
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p2

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;

    invoke-virtual {p2, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->registerAudioResourceChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;)V

    :cond_0
    return-object p1
.end method

.method public onDestroyView()V
    .locals 4

    .line 73
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onDestroyView()V

    .line 75
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 77
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->mUpdateDisplayMonitor:Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;

    const v2, 0x7f090086

    if-eqz v1, :cond_0

    .line 79
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;

    .line 78
    invoke-interface {v1, v3}, Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;->unregisterUpdateDisplayListener(Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;)V

    .line 81
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v1

    .line 82
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;

    .line 81
    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->unregisterAudioRecordListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;)V

    .line 84
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->mAudioResourceChangedListener:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$AudioResourceChangedListenerImpl;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->unregisterAudioResourceChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;)V

    :cond_1
    return-void
.end method

.method protected onPickerValueChanged(I)V
    .locals 1

    .line 300
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getValues()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object p0

    aget-object p0, p0, p1

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->setAudioLevel(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 230
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->UpdateMicSetting()V

    .line 232
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onResume()V

    return-void
.end method
