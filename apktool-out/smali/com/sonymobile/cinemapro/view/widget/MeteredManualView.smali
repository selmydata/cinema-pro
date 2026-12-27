.class public Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;
.super Landroidx/appcompat/widget/AppCompatSeekBar;
.source "MeteredManualView.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;
.implements Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;
.implements Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;


# instance fields
.field private mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private final mFrame:Landroid/graphics/Paint;

.field private volatile mIsNeedUpdate:Z

.field private mIsVisibleMerterText:Z

.field private final mMinusText:Ljava/lang/String;

.field private final mPlusText:Ljava/lang/String;

.field private volatile mProperExposureGap:I

.field private final mTextPaint:Landroid/graphics/Paint;

.field private final mTickDrawable:Landroid/graphics/drawable/Drawable;

.field private final mUiStep:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 60
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 64
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 6

    .line 68
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 35
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    .line 37
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mFrame:Landroid/graphics/Paint;

    .line 40
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getContext()Landroid/content/Context;

    move-result-object p3

    const v0, 0x7f0800d1

    invoke-virtual {p3, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTickDrawable:Landroid/graphics/drawable/Drawable;

    .line 43
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10029c

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mPlusText:Ljava/lang/String;

    .line 46
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f10029b

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mMinusText:Ljava/lang/String;

    const/4 v0, 0x3

    .line 49
    iput v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mUiStep:I

    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mIsVisibleMerterText:Z

    .line 69
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    .line 70
    invoke-virtual {p3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    if-ltz v1, :cond_0

    .line 71
    div-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    if-ltz v2, :cond_1

    .line 72
    div-int/lit8 v2, v2, 0x2

    goto :goto_1

    :cond_1
    move v2, v0

    .line 74
    :goto_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0701db

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    neg-int v4, v1

    neg-int v5, v2

    .line 76
    invoke-virtual {p3, v4, v5, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 78
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v1, 0x7f0701da

    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    int-to-float p3, p3

    .line 77
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 79
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getContext()Landroid/content/Context;

    move-result-object p3

    const v1, 0x7f060098

    invoke-virtual {p3, v1}, Landroid/content/Context;->getColor(I)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 82
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    int-to-float p1, v3

    .line 83
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 84
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 85
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p3, 0x7f060097

    invoke-virtual {p1, p3}, Landroid/content/Context;->getColor(I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x0

    .line 87
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->setEnabled(Z)V

    return-void
.end method

.method private convert(I)I
    .locals 4

    .line 268
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 269
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 271
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v0

    .line 272
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 273
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getExposureCompensationStep(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F

    move-result p0

    div-float/2addr v2, p0

    float-to-int p0, v2

    const/high16 v2, 0x40400000    # 3.0f

    if-ge p1, v0, :cond_0

    int-to-float p1, v0

    int-to-float p0, p0

    div-float/2addr v2, p0

    mul-float/2addr p1, v2

    float-to-int p0, p1

    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_0
    if-le p1, v1, :cond_1

    int-to-float p1, v1

    int-to-float p0, p0

    div-float/2addr v2, p0

    mul-float/2addr p1, v2

    float-to-int p0, p1

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 281
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    int-to-float p0, p0

    div-float/2addr v2, p0

    mul-float/2addr v0, v2

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    .line 282
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    int-to-float p0, p1

    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result p0

    float-to-double p0, p0

    mul-double/2addr v0, p0

    double-to-int p0, v0

    :goto_0
    return p0
.end method

.method private drawCursor()V
    .locals 4

    .line 216
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 217
    instance-of v1, v0, Landroid/graphics/drawable/AnimationDrawable;

    if-nez v1, :cond_0

    return-void

    .line 221
    :cond_0
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mProperExposureGap:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMin()I

    move-result v2

    const/4 v3, 0x0

    if-lt v1, v2, :cond_2

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mProperExposureGap:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMax()I

    move-result v2

    if-le v1, v2, :cond_1

    goto :goto_0

    .line 226
    :cond_1
    move-object v1, v0

    check-cast v1, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    .line 227
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/AnimationDrawable;->selectDrawable(I)Z

    goto :goto_1

    .line 223
    :cond_2
    :goto_0
    move-object v1, v0

    check-cast v1, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 229
    :goto_1
    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/AnimationDrawable;->getFrame(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mIsVisibleMerterText:Z

    return-void
.end method

.method private drawRuler(Landroid/graphics/Canvas;)V
    .locals 12

    .line 138
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    .line 139
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getHeight()I

    move-result v0

    int-to-float v5, v0

    .line 141
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMax()I

    move-result v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMin()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    return-void

    .line 146
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    int-to-float v2, v0

    div-float/2addr v1, v2

    .line 147
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    .line 148
    iget v3, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v6, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v6

    neg-float v3, v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    .line 150
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 151
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getPaddingLeft()I

    move-result v7

    int-to-float v7, v7

    .line 152
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getHeight()I

    move-result v8

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getPaddingBottom()I

    move-result v9

    sub-int/2addr v8, v9

    int-to-float v8, v8

    iget v9, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v8, v9

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    sub-float/2addr v8, v2

    div-float/2addr v8, v6

    .line 151
    invoke-virtual {p1, v7, v8}, Landroid/graphics/Canvas;->translate(FF)V

    .line 155
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->drawCursor()V

    .line 158
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMin()I

    move-result v2

    div-int/lit8 v2, v2, 0x3

    .line 159
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMax()I

    move-result v7

    div-int/lit8 v7, v7, 0x3

    const/4 v8, 0x0

    :goto_0
    if-gt v8, v0, :cond_5

    if-nez v8, :cond_1

    neg-float v9, v1

    goto :goto_1

    :cond_1
    move v9, v1

    :goto_1
    const/4 v10, 0x0

    .line 162
    invoke-virtual {p1, v9, v10}, Landroid/graphics/Canvas;->translate(FF)V

    .line 163
    rem-int/lit8 v9, v8, 0x3

    if-nez v9, :cond_4

    .line 164
    div-int/lit8 v9, v8, 0x3

    add-int/2addr v9, v2

    if-eq v9, v2, :cond_3

    if-ne v9, v7, :cond_2

    goto :goto_2

    .line 169
    :cond_2
    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    .line 170
    iget-object v10, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    neg-float v10, v10

    div-float/2addr v10, v6

    iget-object v11, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v9, v10, v3, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 167
    :cond_3
    :goto_2
    invoke-direct {p0, p1, v9, v1, v3}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->drawSignedNumber(Landroid/graphics/Canvas;IFF)V

    goto :goto_3

    .line 173
    :cond_4
    iget-object v9, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTickDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v9, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 177
    :cond_5
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const/4 v3, 0x0

    .line 179
    iget-object v6, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mFrame:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawSignedNumber(Landroid/graphics/Canvas;IFF)V
    .locals 5

    if-lez p2, :cond_0

    .line 233
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mPlusText:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mMinusText:Ljava/lang/String;

    .line 234
    :goto_0
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 236
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->isBlinkOn(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 238
    const-string v0, ""

    move-object v1, v0

    .line 241
    :cond_1
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mPlusText:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz p2, :cond_2

    .line 242
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    neg-float p2, p2

    div-float/2addr p2, v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, p2, p4, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 244
    invoke-virtual {p1, p3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 245
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    neg-float p2, p2

    div-float/2addr p2, v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p4, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 247
    :cond_2
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    neg-float p2, p2

    div-float/2addr p2, v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p4, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 248
    invoke-virtual {p1, p3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 249
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    neg-float p2, p2

    div-float/2addr p2, v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, p2, p4, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_1
    return-void
.end method

.method private isBlinkOn(I)Z
    .locals 2

    .line 256
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mIsVisibleMerterText:Z

    if-nez v0, :cond_2

    if-lez p1, :cond_0

    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mProperExposureGap:I

    .line 257
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMax()I

    move-result v1

    if-gt v0, v1, :cond_1

    :cond_0
    if-gez p1, :cond_2

    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mProperExposureGap:I

    .line 258
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMin()I

    move-result p0

    if-ge p1, p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private updateProperExposureGapChangedListener(Z)V
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 188
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->updateRange()V

    .line 189
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V

    .line 190
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V

    goto :goto_0

    .line 192
    :cond_1
    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V

    .line 193
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V

    :goto_0
    return-void
.end method

.method private updateRange()V
    .locals 4

    .line 198
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 202
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 203
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 204
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v1

    .line 205
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    .line 206
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getExposureCompensationStep(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F

    move-result v0

    div-float/2addr v3, v0

    float-to-int v0, v3

    int-to-float v1, v1

    const/high16 v3, 0x40400000    # 3.0f

    int-to-float v0, v0

    div-float/2addr v3, v0

    mul-float/2addr v1, v3

    float-to-int v0, v1

    .line 208
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->setMin(I)V

    int-to-float v0, v2

    mul-float/2addr v0, v3

    float-to-int v0, v0

    .line 209
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->setMax(I)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    monitor-enter p0

    .line 118
    :try_start_0
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSeekBar;->onDraw(Landroid/graphics/Canvas;)V

    .line 119
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->drawRuler(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 120
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public onFinished()V
    .locals 0

    .line 129
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->updateRange()V

    return-void
.end method

.method public onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 99
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;->getProperExposureGap()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->convert(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mProperExposureGap:I

    const/4 p1, 0x1

    .line 100
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mIsNeedUpdate:Z

    :cond_0
    return-void
.end method

.method public onStarted()V
    .locals 0

    return-void
.end method

.method public onUpdateDisplayRequested()V
    .locals 2

    .line 106
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mIsNeedUpdate:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 107
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mIsNeedUpdate:Z

    .line 108
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mProperExposureGap:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->setProgress(I)V

    .line 109
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mProperExposureGap:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMin()I

    move-result v1

    if-lt v0, v1, :cond_0

    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mProperExposureGap:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getMax()I

    move-result v1

    if-le v0, v1, :cond_1

    .line 111
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->invalidate()V

    :cond_1
    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .locals 0

    .line 92
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSeekBar;->onVisibilityAggregated(Z)V

    .line 93
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->updateProperExposureGapChangedListener(Z)V

    return-void
.end method

.method public setCameraAccessor(Lcom/sonymobile/cinemapro/CameraAccessor;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 134
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/MeteredManualView;->updateProperExposureGapChangedListener(Z)V

    return-void
.end method
