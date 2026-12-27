.class public Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
.source "ExposureSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;


# static fields
.field private static final EXPOSURE_STEP_EXPONENT:I = 0x2


# instance fields
.field private volatile mProperExposureGap:I

.field private final mRightHeaderClickListener:Landroid/view/View$OnClickListener;

.field private mScrollState:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmProperExposureGap(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mProperExposureGap:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmScrollState(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mScrollState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetProperIsoIndex(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;I)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getProperIsoIndex(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetProperShutterIndex(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;I)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getProperShutterIndex(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateTopButtonEnabled(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->updateTopButtonEnabled()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mScrollState:I

    .line 49
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mRightHeaderClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method private getProperExposureSettingIndex([FFILcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 4

    const/high16 p0, 0x3f800000    # 1.0f

    .line 225
    invoke-static {p4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getExposureCompensationStep(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F

    move-result p4

    div-float/2addr p0, p4

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    if-ltz p3, :cond_0

    int-to-float p3, p3

    div-float p4, p3, p0

    float-to-double v2, p4

    .line 229
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-int p4, v0

    int-to-float p4, p4

    div-float/2addr p2, p4

    const/high16 p4, 0x40000000    # 2.0f

    div-float p4, p2, p4

    rem-float/2addr p3, p0

    mul-float/2addr p4, p3

    div-float/2addr p4, p0

    sub-float/2addr p2, p4

    goto :goto_0

    .line 232
    :cond_0
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    int-to-float p3, p3

    div-float p4, p3, p0

    float-to-double v2, p4

    .line 233
    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-int p4, v0

    int-to-float p4, p4

    mul-float/2addr p2, p4

    rem-float/2addr p3, p0

    mul-float/2addr p3, p2

    div-float/2addr p3, p0

    add-float/2addr p2, p3

    .line 237
    :goto_0
    invoke-static {p1, p2}, Ljava/util/Arrays;->binarySearch([FF)I

    move-result p0

    if-ltz p0, :cond_1

    return p0

    :cond_1
    neg-int p0, p0

    add-int/lit8 p3, p0, -0x1

    if-nez p3, :cond_2

    const/4 p0, 0x0

    return p0

    .line 247
    :cond_2
    array-length p4, p1

    if-ne p3, p4, :cond_3

    .line 248
    array-length p0, p1

    add-int/lit8 p0, p0, -0x1

    return p0

    :cond_3
    add-int/lit8 p0, p0, -0x2

    .line 251
    aget p4, p1, p0

    sub-float p4, p2, p4

    aget p1, p1, p3

    sub-float/2addr p1, p2

    cmpg-float p1, p4, p1

    if-gtz p1, :cond_4

    return p0

    :cond_4
    return p3
.end method

.method private getProperIsoIndex(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;I)I
    .locals 3

    .line 213
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v0, v0

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 214
    :goto_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v2, v2

    if-ge v1, v2, :cond_0

    .line 215
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object v2, v2, v1

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getIsoValue()I

    move-result v2

    int-to-float v2, v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 217
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 218
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    .line 219
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getIsoValue()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getProperExposureSettingIndex([FFILcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p0

    return p0
.end method

.method private getProperShutterIndex(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;I)I
    .locals 5

    .line 201
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v0, v0

    new-array v1, v0, [F

    const/4 v2, 0x0

    .line 202
    :goto_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v3, v3

    if-ge v2, v3, :cond_0

    .line 203
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    sub-int v4, v0, v2

    add-int/lit8 v4, v4, -0x1

    aget-object v3, v3, v4

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->getShutterSpeedValue()F

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 205
    :cond_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 206
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    add-int/lit8 v0, v0, -0x1

    .line 208
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->getShutterSpeedValue()F

    move-result p1

    .line 207
    invoke-direct {p0, v1, p1, p2, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getProperExposureSettingIndex([FFILcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method

.method private isGapValueInCompensatedRange()Z
    .locals 3

    .line 259
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 260
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 261
    iget v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mProperExposureGap:I

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v2

    if-lt v1, v2, :cond_0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mProperExposureGap:I

    .line 262
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v0

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;
    .locals 2

    .line 89
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 90
    const-string v1, "UserSettingKey"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 91
    new-instance p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;-><init>()V

    .line 92
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private setTextColorEnabled(Z)V
    .locals 2

    .line 277
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09023e

    .line 278
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 279
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz p1, :cond_0

    const p1, 0x7f06004a

    goto :goto_0

    :cond_0
    const p1, 0x7f06004b

    .line 282
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    .line 279
    invoke-virtual {v1, p1, p0}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private updateTopButtonEnabled()V
    .locals 5

    .line 266
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 271
    :cond_0
    iget v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mScrollState:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    .line 272
    :goto_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->isGapValueInCompensatedRange()Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->setTextColorEnabled(Z)V

    const p0, 0x7f09023c

    .line 273
    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method protected getDisplayValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 167
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 168
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    .line 169
    sget-object v5, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$3;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v6

    aget v5, v5, v6

    const/4 v6, 0x1

    if-eq v5, v6, :cond_0

    .line 184
    invoke-static {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getMiddleStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 171
    :cond_0
    iget-object v5, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v7, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v5, v7}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 172
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v5

    .line 173
    check-cast v4, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->getShutterSpeedValue()F

    move-result v4

    .line 175
    sget-object v7, Ljava/math/BigDecimal;->ONE:Ljava/math/BigDecimal;

    new-instance v8, Ljava/math/BigDecimal;

    const/high16 v9, 0x43b40000    # 360.0f

    div-float v9, v4, v9

    div-float/2addr v9, v5

    float-to-double v9, v9

    invoke-direct {v8, v9, v10}, Ljava/math/BigDecimal;-><init>(D)V

    sget-object v5, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    .line 176
    invoke-virtual {v7, v8, v6, v5}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object v5

    sget-object v6, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    .line 177
    invoke-virtual {v5, v2, v6}, Ljava/math/BigDecimal;->setScale(ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object v5

    .line 180
    invoke-static {v4}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v4

    .line 181
    invoke-virtual {v5}, Ljava/math/BigDecimal;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    const v5, 0x7f1002cb

    .line 179
    invoke-virtual {p0, v5, v4}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method protected getPickerValues(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 4

    .line 138
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getOptions(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    .line 139
    sget-object v1, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$3;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v2, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    goto :goto_3

    .line 150
    :cond_0
    array-length p1, v0

    :goto_0
    if-ge v1, p1, :cond_4

    aget-object v2, v0, v1

    .line 152
    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    if-ne v2, v3, :cond_1

    .line 153
    invoke-virtual {p0, v0, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->remove([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    :goto_1
    move-object v0, p0

    goto :goto_3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 141
    :cond_2
    array-length p1, v0

    :goto_2
    if-ge v1, p1, :cond_4

    aget-object v2, v0, v1

    .line 143
    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    if-ne v2, v3, :cond_3

    .line 144
    invoke-virtual {p0, v0, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->remove([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    :goto_3
    return-object v0
.end method

.method public onPause()V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V

    .line 130
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onPause()V

    .line 131
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    if-ne p0, v0, :cond_0

    .line 132
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->clearAutoShutterSpeed()V

    :cond_0
    return-void
.end method

.method public onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 194
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;->getProperExposureGap()I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mProperExposureGap:I

    .line 196
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->updateTopButtonEnabled()V

    return-void
.end method

.method public onResume()V
    .locals 4

    .line 116
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onResume()V

    .line 118
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 121
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 120
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isMeteredManualSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    const v1, 0x7f100297

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mRightHeaderClickListener:Landroid/view/View$OnClickListener;

    const/4 v3, -0x1

    .line 119
    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->setRightHeader(ZIILandroid/view/View$OnClickListener;)V

    .line 124
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V

    return-void
.end method

.method public setPicker()V
    .locals 2

    .line 98
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->setPicker()V

    .line 99
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f090177

    .line 103
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 104
    new-instance v1, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method
