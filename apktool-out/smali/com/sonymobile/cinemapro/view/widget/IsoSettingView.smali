.class public Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;
.super Landroid/widget/FrameLayout;
.source "IsoSettingView.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;,
        Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;
    }
.end annotation


# static fields
.field private static final EXPOSURE_STEP_EXPONENT:I = 0x2

.field private static final PICKER_ROW_COUNT:I = 0x3

.field private static final WAIT_SCROLL_STATE_STABLED_TIME_MILLIS:I = 0x64


# instance fields
.field private mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private mIsAutoPressed:Z

.field mListener:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;

.field private mNotifyScrollStateChangedTask:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;

.field private mPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

.field private volatile mProperExposureGap:I

.field private mPullAutoButton:Landroid/widget/Button;

.field private mScrollState:I

.field private mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

.field protected mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/CameraAccessor;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsAutoPressed(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mIsAutoPressed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mNotifyScrollStateChangedTask:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPicker(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProperExposureGap(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mProperExposureGap:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsAutoPressed(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mIsAutoPressed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mNotifyScrollStateChangedTask:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$NotifyScrollStateChangedTask;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScrollState(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mScrollState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTopButtonEnabled(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->updateTopButtonEnabled()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const/4 p1, 0x0

    .line 57
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mScrollState:I

    .line 65
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mIsAutoPressed:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 101
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const/4 p1, 0x0

    .line 57
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mScrollState:I

    .line 65
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mIsAutoPressed:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 106
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const/4 p1, 0x0

    .line 57
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mScrollState:I

    .line 65
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mIsAutoPressed:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 111
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const/4 p1, 0x0

    .line 57
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mScrollState:I

    .line 65
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mIsAutoPressed:Z

    return-void
.end method

.method private getContentDescriptionValues()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 322
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getPickerIsoValues()[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 323
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getContentDescriptionValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private getContentDescriptionValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 332
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 333
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 334
    invoke-static {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getContentDescriptionResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    .line 336
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getDefaultIndex(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 308
    :goto_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 309
    aget-object v2, v2, v1

    if-ne p1, v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private getDisplayValues()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 317
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getPickerIsoValues()[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 318
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getDisplayValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private getDisplayValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 343
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 344
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 345
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 346
    invoke-static {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getMiddleStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v3

    .line 345
    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getEnabledItemList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 327
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getPickerIsoValues()[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 328
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getEnabledItemListInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private getEnabledItemListInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 352
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 353
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    const/4 v2, 0x1

    .line 354
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method private getProperExposureSettingIndex([FFILcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 4

    const/high16 p0, 0x3f800000    # 1.0f

    .line 274
    invoke-static {p4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getExposureCompensationStep(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F

    move-result p4

    div-float/2addr p0, p4

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    if-ltz p3, :cond_0

    int-to-float p3, p3

    div-float p4, p3, p0

    float-to-double v2, p4

    .line 278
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

    .line 281
    :cond_0
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result p3

    int-to-float p3, p3

    div-float p4, p3, p0

    float-to-double v2, p4

    .line 282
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

    .line 286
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

    .line 296
    :cond_2
    array-length p4, p1

    if-ne p3, p4, :cond_3

    .line 297
    array-length p0, p1

    add-int/lit8 p0, p0, -0x1

    return p0

    :cond_3
    add-int/lit8 p0, p0, -0x2

    .line 300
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

.method private isGapValueInCompensatedRange()Z
    .locals 3

    .line 223
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 224
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 225
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mProperExposureGap:I

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v2

    if-lt v1, v2, :cond_0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mProperExposureGap:I

    .line 226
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

.method private setTextColorEnabled(Z)V
    .locals 2

    .line 236
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mPullAutoButton:Landroid/widget/Button;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz p1, :cond_0

    const p1, 0x7f06004a

    goto :goto_0

    :cond_0
    const p1, 0x7f06004b

    .line 239
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    .line 236
    invoke-virtual {v1, p1, p0}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setTextColor(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private updateTopButtonEnabled()V
    .locals 4

    .line 230
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mScrollState:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 231
    :goto_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->isGapValueInCompensatedRange()Z

    move-result v3

    if-eqz v3, :cond_1

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->setTextColorEnabled(Z)V

    .line 232
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mPullAutoButton:Landroid/widget/Button;

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method public finish()V
    .locals 2

    const/4 v0, 0x0

    .line 200
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 201
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v1, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V

    .line 202
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    return-void
.end method

.method protected getPickerIsoValues()[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 5

    .line 243
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getOptions(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    .line 244
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 246
    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    if-ne v3, v4, :cond_0

    .line 247
    invoke-virtual {p0, v0, v3}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->remove([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v0
.end method

.method public getProperIsoIndex(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;I)I
    .locals 4

    .line 262
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v0, v0

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 263
    :goto_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    .line 264
    aget-object v2, v2, v1

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getIsoValue()I

    move-result v2

    int-to-float v2, v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 266
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 267
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    .line 268
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getIsoValue()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, v0, p1, p2, v1}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getProperExposureSettingIndex([FFILcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p0

    return p0
.end method

.method public init(Lcom/sonymobile/cinemapro/CameraAccessor;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 190
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V

    .line 191
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    .line 192
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->setIsoView()V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 117
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 118
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c00c2

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f090177

    .line 119
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    const/4 v1, 0x3

    .line 120
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setRowCount(I)V

    .line 121
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    const/high16 v1, 0x40000

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setDescendantFocusability(I)V

    .line 122
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setOnValueChangedListener(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;)V

    .line 132
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$2;-><init>(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    const v0, 0x7f09023c

    .line 157
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mPullAutoButton:Landroid/widget/Button;

    .line 158
    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$3;-><init>(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onPickerScrollEnd()V
    .locals 0

    return-void
.end method

.method protected onPickerScrollStart()V
    .locals 0

    return-void
.end method

.method public onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 216
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;->getProperExposureGap()I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mProperExposureGap:I

    .line 218
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->updateTopButtonEnabled()V

    return-void
.end method

.method protected remove([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0

    .line 255
    new-instance p0, Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 256
    invoke-interface {p0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    .line 257
    new-array p1, p1, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-interface {p0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    return-object p0
.end method

.method public setIsoSettingViewListener(Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mListener:Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;

    return-void
.end method

.method public setIsoView()V
    .locals 4

    .line 206
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getDisplayValues()Ljava/util/List;

    move-result-object v0

    .line 207
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getContentDescriptionValues()Ljava/util/List;

    move-result-object v1

    .line 208
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getDefaultIndex(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    .line 209
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->getEnabledItemList()Ljava/util/List;

    move-result-object v3

    .line 210
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/IsoSettingView;->mPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-virtual {p0, v0, v1, v3, v2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setItems(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)V

    return-void
.end method
