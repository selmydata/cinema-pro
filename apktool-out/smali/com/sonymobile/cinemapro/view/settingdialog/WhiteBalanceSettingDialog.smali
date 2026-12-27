.class public Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
.source "WhiteBalanceSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$OnSeekBarChangeListener;
    }
.end annotation


# instance fields
.field private mAbGmValues:[F

.field private mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

.field private mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

.field private mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

.field private mIsAbGmFloatSupported:Z

.field private final mRightHeaderClickListener:Landroid/view/View$OnClickListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbGmValues:[F

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAbRangeSlider(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGmRangeSlider(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsAbGmFloatSupported(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mIsAbGmFloatSupported:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleOnClickRightHeader(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->handleOnClickRightHeader(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;[F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setAbGmValues([F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAbValueText(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setAbValueText(F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetGmValueText(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setGmValueText(F)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;-><init>()V

    const/4 v0, 0x2

    .line 49
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbGmValues:[F

    .line 53
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mRightHeaderClickListener:Landroid/view/View$OnClickListener;

    .line 60
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private adjustLayout(Landroid/view/View;)V
    .locals 6

    if-eqz p1, :cond_2

    const v0, 0x7f090177

    .line 455
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 456
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 457
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-ne v2, v3, :cond_0

    const v2, 0x7f090292

    .line 458
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    const v2, 0x7f09028e

    .line 459
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 460
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 461
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0700dd

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 464
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f0a0020

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 463
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setRowCount(I)V

    .line 465
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 466
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700dc

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    const v0, 0x7f090286

    .line 468
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 469
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700d7

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_0

    .line 472
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0700de

    .line 473
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 474
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 475
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a001f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setRowCount(I)V

    .line 478
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f090289

    const v2, 0x7f090280

    const v3, 0x7f09028b

    const v4, 0x7f090282

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v5, 0x1a4

    if-le v0, v5, :cond_1

    .line 480
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 481
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0700d8

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 483
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 484
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 488
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 490
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 491
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700d0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 493
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_1

    .line 496
    :cond_1
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 497
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0700d9

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 499
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 500
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 504
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 506
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 507
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700d1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 509
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :cond_2
    :goto_1
    return-void
.end method

.method private handleOnClickRightHeader(Landroid/view/View;)V
    .locals 4

    .line 307
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 308
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceCustom()Z

    move-result v1

    const/16 v2, 0x65

    const-string v3, "setting_dialog"

    if-eqz v1, :cond_0

    .line 309
    new-instance p1, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;-><init>()V

    invoke-virtual {p0, p1, v3, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->showDialog(Landroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    goto :goto_0

    .line 310
    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceTemperature()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 311
    new-instance p1, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-direct {p1, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;-><init>(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    invoke-virtual {p0, p1, v3, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->showDialog(Landroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    goto :goto_0

    .line 313
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isAwbLocked()Z

    move-result v0

    if-nez v0, :cond_2

    const v0, 0x7f100230

    .line 314
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->updateRightHeaderValue(Landroid/view/View;I)V

    .line 315
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const/4 p1, 0x1

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestSwitchAwbLock(Z)V

    goto :goto_0

    :cond_2
    const v0, 0x7f10022f

    .line 317
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->updateRightHeaderValue(Landroid/view/View;I)V

    .line 318
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestSwitchAwbLock(Z)V

    :goto_0
    return-void
.end method

.method public static newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;
    .locals 2

    .line 75
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 76
    const-string v1, "UserSettingKey"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 77
    new-instance p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;-><init>()V

    .line 78
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private saveWbModeWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V
    .locals 3

    .line 396
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 397
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;

    .line 398
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 399
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    .line 398
    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;->setWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V

    .line 401
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V

    return-void
.end method

.method private setAbGmValues([F)V
    .locals 3

    .line 387
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 388
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 389
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 390
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 389
    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->setAbGmValue(Ljava/lang/String;[F)V

    .line 391
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V

    .line 392
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method private setAbGmValuesToSlider()V
    .locals 4

    .line 406
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_0

    .line 407
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 408
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 409
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 410
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 409
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getAbGmValue(Ljava/lang/String;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbGmValues:[F

    const/4 v1, 0x0

    .line 411
    aget v1, v0, v1

    const/4 v2, 0x1

    .line 412
    aget v0, v0, v2

    .line 413
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iget-boolean v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mIsAbGmFloatSupported:Z

    .line 414
    invoke-static {v1, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertAbToProgress(FZ)I

    move-result v3

    .line 413
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 415
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iget-boolean v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mIsAbGmFloatSupported:Z

    .line 416
    invoke-static {v0, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertGmToProgress(FZ)I

    move-result v3

    .line 415
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 417
    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setAbValueText(F)V

    .line 418
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setGmValueText(F)V

    :cond_0
    return-void
.end method

.method private setAbValueText(F)V
    .locals 3

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    .line 423
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1002e9

    .line 424
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1002ea

    .line 425
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 427
    :goto_0
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    if-eqz v0, :cond_1

    .line 429
    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 431
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    const-string v0, "0+?$"

    .line 432
    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "[.]$"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 431
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 434
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    const p1, 0x7f090283

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 435
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setGmValueText(F)V
    .locals 3

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    .line 439
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1002ec

    .line 440
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1002eb

    .line 441
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 442
    :goto_0
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    if-eqz v0, :cond_1

    .line 444
    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 446
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    const-string v0, "0+?$"

    .line 447
    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "[.]$"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 446
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 449
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    const p1, 0x7f09028c

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 450
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setNextFocus()V
    .locals 3

    .line 226
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 231
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v1, :cond_1

    const v1, 0x7f090177

    .line 232
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090285

    .line 233
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    .line 235
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 237
    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 238
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 239
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 240
    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 242
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setNextFocusUpId(I)V

    .line 243
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setNextFocusDownId(I)V

    .line 245
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setNextFocusUpId(I)V

    .line 246
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setNextFocusDownId(I)V

    :cond_1
    return-void
.end method

.method private showAbGmSlider(Landroid/view/View;[F[FZ)V
    .locals 4

    const v0, 0x7f0901b8

    .line 360
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const v2, 0x7f090092

    .line 361
    iput v2, v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    .line 362
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f090286

    .line 363
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090281

    .line 365
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 367
    aget v3, p2, v1

    .line 368
    invoke-static {v3, p4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertAbToProgress(FZ)I

    move-result v3

    .line 367
    invoke-virtual {v0, v3}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMin(I)V

    .line 369
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    aget p2, p2, v2

    .line 370
    invoke-static {p2, p4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertAbToProgress(FZ)I

    move-result p2

    .line 369
    invoke-virtual {v0, p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMax(I)V

    :cond_0
    const p2, 0x7f09028a

    .line 372
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz p2, :cond_1

    .line 374
    aget v0, p3, v1

    .line 375
    invoke-static {v0, p4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertGmToProgress(FZ)I

    move-result v0

    .line 374
    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMin(I)V

    .line 376
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    aget p2, p3, v2

    .line 377
    invoke-static {p2, p4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertGmToProgress(FZ)I

    move-result p2

    .line 376
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMax(I)V

    :cond_1
    const p0, 0x7f090282

    .line 380
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    .line 381
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const p0, 0x7f09028b

    .line 382
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    .line 383
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method private showTemperature()V
    .locals 6

    .line 324
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 328
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 329
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-ne v2, v3, :cond_2

    const v2, 0x7f090292

    .line 330
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 331
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 332
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    .line 333
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 334
    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 335
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getTemperature(Ljava/lang/String;)F

    move-result v3

    .line 338
    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-ne v1, v4, :cond_1

    const v1, 0x7f10017a

    .line 339
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    goto :goto_0

    .line 342
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const v4, 0x7f1002ce

    invoke-static {v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getTemperatureDisplayText(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FI)Ljava/lang/String;

    move-result-object v1

    .line 345
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f100208

    .line 344
    invoke-static {v4, v2, v3, v5}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getTemperatureContentDescriptionText(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FI)Ljava/lang/String;

    move-result-object v2

    :goto_0
    const v3, 0x7f090291

    .line 348
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    const v4, 0x7f090293

    .line 349
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 350
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f100209

    .line 352
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 351
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 353
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method


# virtual methods
.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p0, 0x7f0c004f

    const/4 v0, 0x0

    .line 253
    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 7

    .line 84
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onActivityCreated(Landroid/os/Bundle;)V

    .line 85
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    const v0, 0x7f09023f

    .line 87
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f10020b

    .line 88
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 87
    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 91
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 92
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isAwbAbGmCompensationFloatSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mIsAbGmFloatSupported:Z

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    .line 94
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationAbFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 95
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationAbFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v5

    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    .line 96
    new-array v6, v2, [F

    aput v5, v6, v4

    aput v1, v6, v3

    .line 98
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationGmFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v1, v5

    .line 99
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationGmFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    div-float/2addr v0, v5

    .line 100
    new-array v2, v2, [F

    aput v0, v2, v4

    aput v1, v2, v3

    .line 101
    invoke-direct {p0, p1, v6, v2, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->showAbGmSlider(Landroid/view/View;[F[FZ)V

    goto :goto_0

    .line 103
    :cond_1
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedAbRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[I

    move-result-object v1

    .line 104
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedGmRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[I

    move-result-object v0

    .line 105
    aget v5, v1, v4

    int-to-float v5, v5

    aget v1, v1, v3

    int-to-float v1, v1

    new-array v6, v2, [F

    aput v5, v6, v4

    aput v1, v6, v3

    .line 106
    aget v1, v0, v4

    int-to-float v1, v1

    aget v0, v0, v3

    int-to-float v0, v0

    new-array v2, v2, [F

    aput v1, v2, v4

    aput v0, v2, v3

    .line 107
    invoke-direct {p0, p1, v6, v2, v4}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->showAbGmSlider(Landroid/view/View;[F[FZ)V

    .line 109
    :goto_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->adjustLayout(Landroid/view/View;)V

    const v0, 0x7f09011d

    .line 112
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 113
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0700ce

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 130
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onActivityResult(IILandroid/content/Intent;)V

    .line 131
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x65

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    if-eqz p3, :cond_2

    .line 137
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setPicker()V

    .line 138
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->showTemperature()V

    .line 139
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setAbGmValuesToSlider()V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onCloseDialog()V
    .locals 5

    .line 266
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->isAbGmChanged()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 267
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbGmValues:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    const/4 v4, 0x2

    new-array v4, v4, [F

    aput v2, v4, v1

    aput v0, v4, v3

    .line 268
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 269
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    .line 268
    invoke-virtual {v0, v4, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendChangeAbGmEvent([FLcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 271
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onCloseDialog()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    .line 121
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 122
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentManager;->registerFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V

    .line 125
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public onDestroyView()V
    .locals 2

    .line 258
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 259
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->unregisterFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;)V

    .line 261
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onDestroyView()V

    return-void
.end method

.method protected onPickerValueChanged(I)V
    .locals 4

    .line 276
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onPickerValueChanged(I)V

    .line 277
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 281
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 282
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 281
    :goto_0
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->updateRightHeaderVisibility(Landroid/view/View;Z)V

    .line 283
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 284
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceCustom()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    const v0, 0x7f100184

    .line 285
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mRightHeaderClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v2, v1, v0, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setRightHeader(ZIILandroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 287
    :cond_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceTemperature()Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, 0x7f100228

    .line 288
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mRightHeaderClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v2, v1, v0, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setRightHeader(ZIILandroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 290
    :cond_3
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-ne p1, v0, :cond_5

    .line 292
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isAwbLocked()Z

    move-result v0

    if-eqz v0, :cond_4

    const v0, 0x7f100230

    goto :goto_1

    :cond_4
    const v0, 0x7f10022f

    :goto_1
    const v1, 0x7f1001bb

    .line 297
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mRightHeaderClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v2, v1, v0, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setRightHeader(ZIILandroid/view/View$OnClickListener;)V

    .line 301
    :cond_5
    :goto_2
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->showTemperature()V

    .line 302
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->saveWbModeWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V

    .line 303
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setAbGmValuesToSlider()V

    return-void
.end method

.method public onResume()V
    .locals 5

    .line 149
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onResume()V

    .line 151
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isAwbLocked()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f100230

    goto :goto_0

    :cond_0
    const v0, 0x7f10022f

    .line 153
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 154
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceCustom()Z

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    const v0, 0x7f100184

    .line 155
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mRightHeaderClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v4, v3, v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setRightHeader(ZIILandroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 157
    :cond_1
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceTemperature()Z

    move-result v2

    if-eqz v2, :cond_2

    const v0, 0x7f100228

    .line 158
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mRightHeaderClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v4, v3, v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setRightHeader(ZIILandroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 160
    :cond_2
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-ne v1, v2, :cond_3

    const v1, 0x7f1001bb

    .line 161
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mRightHeaderClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v4, v1, v0, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setRightHeader(ZIILandroid/view/View$OnClickListener;)V

    .line 165
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->showTemperature()V

    .line 167
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_4

    .line 169
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setAbGmValuesToSlider()V

    .line 171
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$3;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$3;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 183
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$4;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$4;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 196
    :cond_4
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090285

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 222
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->setNextFocus()V

    return-void
.end method
