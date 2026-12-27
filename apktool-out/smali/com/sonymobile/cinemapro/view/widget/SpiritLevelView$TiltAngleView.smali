.class public Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;
.super Landroid/view/View;
.source "SpiritLevelView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TiltAngleView"
.end annotation


# static fields
.field public static final AXIS_HORIZONTAL:I = 0x0

.field public static final AXIS_HORIZONTAL_REVERSE:I = 0x1

.field public static final AXIS_VERTICAL:I = 0x2

.field public static final AXIS_VERTICAL_REVERSE:I = 0x3

.field private static final CENTER_RANGE:F = 1.0f

.field private static final DRAWABLE_STATE_ACTIVE:[I

.field private static final DRAWABLE_STATE_NONE:[I

.field private static final FINENESS:F = 0.01f

.field private static final INDICATOR_RANGE:F = 20.0f


# instance fields
.field private final DEBUG:Z

.field private mAngle:F

.field private final mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

.field private final mIndicatorDrawable:Landroid/graphics/drawable/Drawable;

.field private mOrientation:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 137
    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->DRAWABLE_STATE_NONE:[I

    const v0, 0x10100a2

    .line 139
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->DRAWABLE_STATE_ACTIVE:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 153
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 157
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 161
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 141
    sget-object p2, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;

    .line 142
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isShowSpiritLevelInDegrees(Landroid/content/Context;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->DEBUG:Z

    const/4 p2, 0x0

    .line 148
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mOrientation:I

    const/high16 p2, 0x7fc00000    # Float.NaN

    .line 150
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mAngle:F

    const p2, 0x7f080172

    .line 162
    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    const p2, 0x7f080173

    .line 163
    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mIndicatorDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private static constrain(FFF)F
    .locals 0

    .line 286
    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private drawIndicator(Landroid/graphics/Canvas;II)V
    .locals 6

    .line 223
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mAngle:F

    .line 224
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v1, :cond_0

    const v1, 0x3c23d70a    # 0.01f

    div-float/2addr v0, v1

    float-to-int v0, v0

    int-to-float v0, v0

    mul-float/2addr v0, v1

    .line 226
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v1, v1, v3

    if-gez v1, :cond_0

    move v0, v2

    :cond_0
    cmpl-float v1, v0, v2

    if-nez v1, :cond_1

    .line 232
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    sget-object v2, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->DRAWABLE_STATE_ACTIVE:[I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 233
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mIndicatorDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_0

    .line 235
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    sget-object v2, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->DRAWABLE_STATE_NONE:[I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 236
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mIndicatorDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 239
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, p2, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 240
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    int-to-float p2, p2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    int-to-float p3, p3

    div-float/2addr p3, v1

    const/high16 v2, 0x41a00000    # 20.0f

    div-float/2addr v0, v2

    const/high16 v2, -0x40800000    # -1.0f

    .line 245
    invoke-static {v0, v2, v3}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->constrain(FFF)F

    move-result v0

    sub-float/2addr v3, v0

    mul-float/2addr p2, v3

    .line 246
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mIndicatorDrawable:Landroid/graphics/drawable/Drawable;

    .line 247
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    sub-float v2, p2, v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mIndicatorDrawable:Landroid/graphics/drawable/Drawable;

    .line 248
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    sub-float v3, p3, v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mIndicatorDrawable:Landroid/graphics/drawable/Drawable;

    .line 249
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v1

    add-float/2addr p2, v4

    float-to-double v4, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int p2, v4

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mIndicatorDrawable:Landroid/graphics/drawable/Drawable;

    .line 250
    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v1

    add-float/2addr p3, v4

    float-to-double v4, p3

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int p3, v4

    .line 246
    invoke-virtual {v0, v2, v3, p2, p3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 251
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mIndicatorDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private drawText(Landroid/graphics/Canvas;)V
    .locals 6

    .line 256
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 258
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getHeight()I

    move-result v0

    .line 259
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mOrientation:I

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-eq v1, v2, :cond_0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    :cond_0
    const/high16 v0, 0x42b40000    # 90.0f

    .line 260
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    .line 261
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 262
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getWidth()I

    move-result v0

    .line 265
    :cond_1
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 266
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 267
    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v2, 0x418c0000    # 17.5f

    .line 268
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v2, 0x1

    .line 269
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 270
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mAngle:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v4, "%+06.2f\u00b0"

    invoke-static {v2, v4, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 272
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 273
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, p0, v5, v4, v2}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 274
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v4

    sub-int v4, v0, v4

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Rect;->offsetTo(II)V

    const/4 v4, -0x5

    const/4 v5, -0x3

    .line 275
    invoke-virtual {v2, v4, v5}, Landroid/graphics/Rect;->inset(II)V

    const/high16 v4, -0x1000000

    .line 276
    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 277
    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const v2, -0xff0001

    .line 279
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v0, v0

    .line 280
    invoke-virtual {p1, p0, v3, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 282
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 168
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 170
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getWidth()I

    move-result v0

    .line 171
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getHeight()I

    move-result v1

    .line 172
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getPaddingLeft()I

    move-result v2

    .line 173
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getPaddingTop()I

    move-result v3

    sub-int v4, v0, v2

    .line 174
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    sub-int v5, v1, v3

    .line 175
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->getPaddingBottom()I

    move-result v6

    sub-int/2addr v5, v6

    .line 177
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v6

    .line 178
    iget v7, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mOrientation:I

    if-eqz v7, :cond_3

    const/4 v8, 0x1

    if-eq v7, v8, :cond_2

    const/4 v8, 0x2

    if-eq v7, v8, :cond_1

    const/4 v0, 0x3

    if-eq v7, v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x43870000    # 270.0f

    .line 194
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    neg-int v0, v1

    add-int/2addr v0, v3

    int-to-float v0, v0

    int-to-float v1, v2

    .line 195
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 196
    invoke-direct {p0, p1, v5, v4}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->drawIndicator(Landroid/graphics/Canvas;II)V

    goto :goto_0

    :cond_1
    const/high16 v1, 0x42b40000    # 90.0f

    .line 184
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->rotate(F)V

    int-to-float v1, v3

    neg-int v0, v0

    add-int/2addr v0, v2

    int-to-float v0, v0

    .line 185
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 186
    invoke-direct {p0, p1, v5, v4}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->drawIndicator(Landroid/graphics/Canvas;II)V

    goto :goto_0

    :cond_2
    const/high16 v7, 0x43340000    # 180.0f

    .line 189
    invoke-virtual {p1, v7}, Landroid/graphics/Canvas;->rotate(F)V

    neg-int v0, v0

    add-int/2addr v0, v2

    int-to-float v0, v0

    neg-int v1, v1

    add-int/2addr v1, v3

    int-to-float v1, v1

    .line 190
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 191
    invoke-direct {p0, p1, v4, v5}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->drawIndicator(Landroid/graphics/Canvas;II)V

    goto :goto_0

    :cond_3
    int-to-float v0, v2

    int-to-float v1, v3

    .line 180
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 181
    invoke-direct {p0, p1, v4, v5}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->drawIndicator(Landroid/graphics/Canvas;II)V

    .line 201
    :goto_0
    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 203
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->DEBUG:Z

    if-eqz v0, :cond_4

    .line 204
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->drawText(Landroid/graphics/Canvas;)V

    :cond_4
    return-void
.end method

.method public setAngle(IF)V
    .locals 0

    .line 217
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mOrientation:I

    .line 218
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->mAngle:F

    .line 219
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SpiritLevelView$TiltAngleView;->invalidate()V

    return-void
.end method
