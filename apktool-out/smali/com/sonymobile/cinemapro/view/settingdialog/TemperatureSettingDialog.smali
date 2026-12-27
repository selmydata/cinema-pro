.class public Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
.source "TemperatureSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$OnSeekBarChangeListener;
    }
.end annotation


# instance fields
.field private mAbGmValues:[F

.field private mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

.field private mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

.field private mIsAbGmFloatSupported:Z

.field private final mTempTitleId:I

.field mTemperatureValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final mTitleContentDescription:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)[F
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbGmValues:[F

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAbRangeSlider(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmGmRangeSlider(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcloseTemperatureWbDialog(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->closeTemperatureWbDialog(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;[F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setAbGmValues([F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAbValueText(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setAbValueText(F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetGmValueText(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;F)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setGmValueText(F)V

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 1

    .line 64
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;-><init>()V

    const/4 v0, 0x2

    .line 58
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbGmValues:[F

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    .line 65
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getMiddleStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTempTitleId:I

    .line 66
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getContentDescriptionResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTitleContentDescription:I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private adjustPickerSize(Landroid/view/View;)V
    .locals 6

    if-eqz p1, :cond_1

    const v0, 0x7f090177

    .line 417
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 418
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 419
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0700de

    .line 420
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 421
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 423
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a001f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    .line 422
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setRowCount(I)V

    .line 424
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f090289

    const v2, 0x7f090280

    const v3, 0x7f09028b

    const v4, 0x7f090282

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    const/16 v5, 0x1a4

    if-le v0, v5, :cond_0

    .line 426
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 427
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0700d8

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 429
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 430
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 434
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 436
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 437
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700d0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 439
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_0

    .line 442
    :cond_0
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 443
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0700d9

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    iput v4, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 445
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 446
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 450
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 452
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 453
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0700d1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 455
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :cond_1
    :goto_0
    return-void
.end method

.method private closeTemperatureWbDialog(I)V
    .locals 2

    .line 493
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getTargetFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 497
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 498
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getTargetRequestCode()I

    move-result p0

    invoke-virtual {v0, p0, p1, v1}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method private getOptions()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 507
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 508
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 509
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 510
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedWbTemperatureRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 511
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedWbTemperatureRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object p0

    invoke-virtual {p0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    .line 512
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v2

    if-eqz v2, :cond_0

    :goto_0
    cmpg-float v2, v1, p0

    if-gtz v2, :cond_0

    .line 515
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/high16 v2, 0x42c80000    # 100.0f

    add-float/2addr v1, v2

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getTemperatureDefaultIndex()I
    .locals 4

    .line 480
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 481
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 482
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 483
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 482
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getTemperature(Ljava/lang/String;)F

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    .line 484
    :goto_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 485
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    cmpl-float v3, v0, v3

    if-nez v3, :cond_0

    return v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private setAbGmValues([F)V
    .locals 3

    .line 359
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 360
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 361
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 362
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 361
    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->setAbGmValue(Ljava/lang/String;[F)V

    .line 363
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V

    .line 364
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method private setAbGmValuesToSlider()V
    .locals 4

    .line 368
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_0

    .line 369
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 370
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 371
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 372
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 371
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getAbGmValue(Ljava/lang/String;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbGmValues:[F

    const/4 v1, 0x0

    .line 373
    aget v1, v0, v1

    const/4 v2, 0x1

    .line 374
    aget v0, v0, v2

    .line 375
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iget-boolean v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mIsAbGmFloatSupported:Z

    .line 376
    invoke-static {v1, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertAbToProgress(FZ)I

    move-result v3

    .line 375
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 377
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iget-boolean v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mIsAbGmFloatSupported:Z

    .line 378
    invoke-static {v0, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertGmToProgress(FZ)I

    move-result v3

    .line 377
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 379
    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setAbValueText(F)V

    .line 380
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setGmValueText(F)V

    :cond_0
    return-void
.end method

.method private setAbValueText(F)V
    .locals 3

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    .line 385
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1002e9

    .line 386
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1002ea

    .line 387
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 389
    :goto_0
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    if-eqz v0, :cond_1

    .line 391
    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 393
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    const-string v0, "0+?$"

    .line 394
    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "[.]$"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 393
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 396
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    const p1, 0x7f090283

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 397
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setGmValueText(F)V
    .locals 3

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    .line 401
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1002ec

    .line 402
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1002eb

    .line 403
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 404
    :goto_0
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    if-eqz v0, :cond_1

    .line 406
    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 408
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    const-string v0, "0+?$"

    .line 409
    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "[.]$"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 408
    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 411
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    const p1, 0x7f09028c

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 412
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setNextFocus(Landroid/view/View;)V
    .locals 4

    .line 199
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_0

    const v0, 0x7f09023f

    .line 200
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09023b

    .line 201
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f090177

    .line 202
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f090285

    .line 203
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    if-eqz v2, :cond_0

    if-eqz p1, :cond_0

    const/4 v3, 0x0

    .line 205
    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    .line 206
    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setNextFocusUpId(I)V

    .line 207
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setNextFocusDownId(I)V

    .line 208
    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setNextFocusLeftId(I)V

    .line 209
    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setNextFocusRightId(I)V

    .line 211
    invoke-virtual {v1}, Landroid/widget/ImageView;->getId()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 212
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 213
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 214
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 216
    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setNextFocusUpId(I)V

    .line 217
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setNextFocusDownId(I)V

    .line 218
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setNextFocusLeftId(I)V

    .line 219
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setNextFocusRightId(I)V

    .line 221
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setNextFocusUpId(I)V

    .line 222
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setNextFocusDownId(I)V

    .line 224
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setNextFocusUpId(I)V

    .line 225
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setNextFocusDownId(I)V

    :cond_0
    return-void
.end method

.method private setTemperature(Ljava/lang/Float;)V
    .locals 3

    .line 319
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 320
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 321
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 322
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 323
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 321
    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->setTemperature(Ljava/lang/String;F)V

    .line 324
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V

    .line 326
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method private showAbGmSlider(Landroid/view/View;[F[FZ)V
    .locals 4

    const v0, 0x7f0901b8

    .line 332
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const v2, 0x7f090092

    .line 333
    iput v2, v1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    .line 334
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v0, 0x7f090286

    .line 335
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090281

    .line 337
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 339
    aget v3, p2, v1

    .line 340
    invoke-static {v3, p4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertAbToProgress(FZ)I

    move-result v3

    .line 339
    invoke-virtual {v0, v3}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMin(I)V

    .line 341
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    aget p2, p2, v2

    .line 342
    invoke-static {p2, p4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertAbToProgress(FZ)I

    move-result p2

    .line 341
    invoke-virtual {v0, p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMax(I)V

    :cond_0
    const p2, 0x7f09028a

    .line 344
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz p2, :cond_1

    .line 346
    aget v0, p3, v1

    .line 347
    invoke-static {v0, p4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertGmToProgress(FZ)I

    move-result v0

    .line 346
    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMin(I)V

    .line 348
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    aget p2, p3, v2

    .line 349
    invoke-static {p2, p4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertGmToProgress(FZ)I

    move-result p2

    .line 348
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMax(I)V

    :cond_1
    const p0, 0x7f090282

    .line 352
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    .line 353
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const p0, 0x7f09028b

    .line 354
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    .line 355
    invoke-virtual {p0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method private showTemperatureTitle(Landroid/view/View;)V
    .locals 3

    if-eqz p1, :cond_0

    const v0, 0x7f09023b

    .line 111
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x0

    .line 112
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 113
    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$1;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09023f

    .line 121
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 122
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0700ba

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f1001bc

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTempTitleId:I

    .line 128
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f10020b

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTitleContentDescription:I

    .line 131
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 132
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected getContentDescriptionValues()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 290
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 291
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    if-eqz v1, :cond_0

    .line 292
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 293
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getOptions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    .line 294
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f100208

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 297
    invoke-virtual {v2}, Ljava/lang/Float;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 295
    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 298
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p0, 0x7f0c004e

    const/4 v0, 0x0

    .line 232
    invoke-virtual {p1, p0, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method protected getDefaultIndex()I
    .locals 0

    .line 315
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getTemperatureDefaultIndex()I

    move-result p0

    return p0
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

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 275
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    if-eqz v1, :cond_0

    .line 276
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 277
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getOptions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    .line 278
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f1002ce

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 282
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected getEnabledItemList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 306
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 307
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getOptions()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    const/4 v1, 0x1

    .line 308
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 7

    .line 71
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onActivityCreated(Landroid/os/Bundle;)V

    .line 72
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getView()Landroid/view/View;

    move-result-object p1

    .line 73
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 74
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 75
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isAwbAbGmCompensationFloatSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mIsAbGmFloatSupported:Z

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    .line 77
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationAbFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    .line 78
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationAbFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v5

    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    .line 79
    new-array v6, v2, [F

    aput v5, v6, v4

    aput v1, v6, v3

    .line 81
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationGmFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v1, v5

    .line 82
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAwbColorCompensationGmFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    div-float/2addr v0, v5

    .line 83
    new-array v2, v2, [F

    aput v0, v2, v4

    aput v1, v2, v3

    .line 84
    invoke-direct {p0, p1, v6, v2, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->showAbGmSlider(Landroid/view/View;[F[FZ)V

    goto :goto_0

    .line 86
    :cond_0
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedAbRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[I

    move-result-object v1

    .line 87
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedGmRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[I

    move-result-object v0

    .line 88
    aget v5, v1, v4

    int-to-float v5, v5

    aget v1, v1, v3

    int-to-float v1, v1

    new-array v6, v2, [F

    aput v5, v6, v4

    aput v1, v6, v3

    .line 89
    aget v1, v0, v4

    int-to-float v1, v1

    aget v0, v0, v3

    int-to-float v0, v0

    new-array v2, v2, [F

    aput v1, v2, v4

    aput v0, v2, v3

    .line 90
    invoke-direct {p0, p1, v6, v2, v4}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->showAbGmSlider(Landroid/view/View;[F[FZ)V

    .line 92
    :goto_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->adjustPickerSize(Landroid/view/View;)V

    const v0, 0x7f09011d

    .line 95
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 96
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0700ce

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-void
.end method

.method protected onCloseDialog()V
    .locals 7

    .line 242
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getMarkedPosition()I

    move-result v0

    .line 243
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 244
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 245
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    .line 246
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 245
    const-string v4, "%1$.0fK"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 247
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v5, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 249
    invoke-interface {v5, v6}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v5

    invoke-interface {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v5

    .line 248
    invoke-virtual {v1, v5}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getTemperature(Ljava/lang/String;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 247
    invoke-static {v3, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, -0x1

    if-eq v0, v3, :cond_0

    .line 250
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v4, 0x2

    if-lt v0, v4, :cond_0

    .line 251
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object v4, Lcom/sonymobile/cinemapro/research/parameters/Event$Temperature;->TEMPERATURE:Lcom/sonymobile/cinemapro/research/parameters/Event$Temperature;

    .line 252
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/research/parameters/Event$Temperature;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 251
    invoke-virtual {v0, v4, v2, v1, v5}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendTemperatureChangeEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    .line 255
    :cond_0
    invoke-direct {p0, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->closeTemperatureWbDialog(I)V

    .line 256
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onCloseDialog()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 104
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    .line 105
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->showTemperatureTitle(Landroid/view/View;)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 0

    .line 237
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onDestroyView()V

    return-void
.end method

.method protected onPickerValueChanged(I)V
    .locals 2

    .line 261
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 265
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mTemperatureValues:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    .line 266
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setTemperature(Ljava/lang/Float;)V

    .line 267
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setAbGmValuesToSlider()V

    .line 268
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setNextFocus(Landroid/view/View;)V

    return-void
.end method

.method public onResume()V
    .locals 3

    .line 138
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onResume()V

    .line 140
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 141
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 142
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 143
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 142
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getTemperature(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 144
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setTemperature(Ljava/lang/Float;)V

    .line 146
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    if-eqz v0, :cond_0

    .line 148
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setAbGmValuesToSlider()V

    .line 150
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mAbRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 162
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->mGmRangeSlider:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$3;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$3;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 175
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    const v1, 0x7f090285

    .line 177
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->setNextFocus(Landroid/view/View;)V

    :cond_1
    return-void
.end method
