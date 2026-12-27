.class public Lcom/sonymobile/cinemapro/view/widget/SliderView;
.super Landroidx/appcompat/widget/AppCompatSeekBar;
.source "SliderView.java"


# static fields
.field private static final SNAP_RANGE_RATE:F = 0.07f

.field private static final SNAP_RATIO_LEFT:F = 0.9f

.field private static final SNAP_RATIO_RIGHT:F = 0.100000024f


# instance fields
.field private final mBounds:Landroid/graphics/RectF;

.field private mOnSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private final mOnSeekBarChangeListenerImpl:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private final mOnSeekBarKeyListenerImpl:Landroid/view/View$OnKeyListener;

.field private mScaledTouchSlopHalf:I

.field private mSnapInterpolationCurve:[Landroid/graphics/PointF;

.field private mSnapProgress:I

.field private mSnapRange:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmOnSeekBarChangeListener(Lcom/sonymobile/cinemapro/view/widget/SliderView;)Landroid/widget/SeekBar$OnSeekBarChangeListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mOnSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 29
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mBounds:Landroid/graphics/RectF;

    .line 215
    new-instance p2, Lcom/sonymobile/cinemapro/view/widget/SliderView$1;

    invoke-direct {p2, p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/SliderView;)V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mOnSeekBarChangeListenerImpl:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 240
    new-instance p3, Lcom/sonymobile/cinemapro/view/widget/SliderView$2;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView$2;-><init>(Lcom/sonymobile/cinemapro/view/widget/SliderView;)V

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mOnSeekBarKeyListenerImpl:Landroid/view/View$OnKeyListener;

    .line 51
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mScaledTouchSlopHalf:I

    .line 52
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->resetProgressInterpolator()V

    .line 53
    invoke-super {p0, p2}, Landroidx/appcompat/widget/AppCompatSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 54
    invoke-super {p0, p3}, Landroidx/appcompat/widget/AppCompatSeekBar;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method private static constrain(III)I
    .locals 0

    .line 212
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private getInterpolatedProgress()I
    .locals 7

    .line 186
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v0

    .line 190
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    :goto_0
    sub-int v4, v1, v3

    if-le v4, v2, :cond_1

    add-int v4, v3, v1

    .line 192
    div-int/lit8 v4, v4, 0x2

    int-to-float v5, v0

    .line 193
    iget-object v6, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object v6, v6, v4

    iget v6, v6, Landroid/graphics/PointF;->x:F

    cmpg-float v5, v5, v6

    if-gez v5, :cond_0

    move v1, v4

    goto :goto_0

    :cond_0
    move v3, v4

    goto :goto_0

    .line 200
    :cond_1
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object v2, v2, v1

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object v4, v4, v3

    iget v4, v4, Landroid/graphics/PointF;->x:F

    cmpl-float v2, v2, v4

    if-nez v2, :cond_2

    .line 201
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object p0, p0, v3

    iget p0, p0, Landroid/graphics/PointF;->y:F

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 205
    :cond_2
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object v2, v2, v1

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object v4, v4, v3

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float/2addr v2, v4

    .line 206
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object v1, v4, v1

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object v4, v4, v3

    iget v4, v4, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v4

    int-to-float v0, v0

    .line 207
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object v4, v4, v3

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v4

    div-float/2addr v0, v2

    .line 208
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    aget-object p0, p0, v3

    iget p0, p0, Landroid/graphics/PointF;->y:F

    mul-float/2addr v1, v0

    add-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private resetProgressInterpolator()V
    .locals 7

    .line 167
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 168
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 169
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapRange:I

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    .line 170
    invoke-virtual {v0, v1, v1}, Landroid/graphics/Path;->lineTo(FF)V

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    .line 171
    iget v3, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    int-to-float v4, v3

    const v5, 0x3dccccd0    # 0.100000024f

    mul-float/2addr v4, v5

    add-float/2addr v1, v4

    int-to-float v4, v3

    int-to-float v6, v3

    int-to-float v3, v3

    .line 172
    invoke-virtual {v0, v1, v4, v6, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 173
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    iget v3, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapRange:I

    add-int/2addr v1, v3

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    .line 174
    iget v3, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    int-to-float v4, v3

    mul-float/2addr v4, v5

    mul-float/2addr v2, v1

    add-float/2addr v4, v2

    int-to-float v2, v3

    .line 175
    invoke-virtual {v0, v4, v2, v1, v1}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 176
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 178
    invoke-virtual {v0, v1}, Landroid/graphics/Path;->approximate(F)[F

    move-result-object v0

    .line 179
    array-length v1, v0

    div-int/lit8 v1, v1, 0x3

    new-array v1, v1, [Landroid/graphics/PointF;

    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    const/4 v1, 0x0

    move v2, v1

    .line 180
    :goto_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapInterpolationCurve:[Landroid/graphics/PointF;

    array-length v4, v3

    if-ge v1, v4, :cond_0

    .line 181
    new-instance v4, Landroid/graphics/PointF;

    add-int/lit8 v5, v2, 0x1

    aget v5, v0, v5

    add-int/lit8 v6, v2, 0x2

    aget v6, v0, v6

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    aput-object v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, 0x3

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 61
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 62
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getThumb()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 63
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mBounds:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mScaledTouchSlopHalf:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 64
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mBounds:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mScaledTouchSlopHalf:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 65
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mBounds:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mScaledTouchSlopHalf:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 66
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mBounds:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mScaledTouchSlopHalf:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 67
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mBounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x0

    .line 73
    invoke-super {p0, v0}, Landroidx/appcompat/widget/AppCompatSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 75
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSeekBar;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 78
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_4

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    goto :goto_0

    .line 85
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getInterpolatedProgress()I

    move-result p1

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSeekBar;->setProgress(I)V

    .line 86
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mOnSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_5

    .line 87
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v2

    invoke-interface {p1, p0, v2, v1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    goto :goto_0

    .line 92
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result p1

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    sub-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapRange:I

    if-ge p1, v1, :cond_3

    .line 93
    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSeekBar;->setProgress(I)V

    .line 95
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mOnSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_5

    .line 96
    invoke-interface {p1, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    goto :goto_0

    .line 80
    :cond_4
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mOnSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    if-eqz p1, :cond_5

    .line 81
    invoke-interface {p1, p0}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Landroid/widget/SeekBar;)V

    .line 105
    :cond_5
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mOnSeekBarChangeListenerImpl:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return v0
.end method

.method public declared-synchronized setMax(I)V
    .locals 2

    monitor-enter p0

    .line 113
    :try_start_0
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSeekBar;->setMax(I)V

    .line 114
    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->constrain(III)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    .line 115
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->resetProgressInterpolator()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 116
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setMin(I)V
    .locals 2

    monitor-enter p0

    .line 121
    :try_start_0
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSeekBar;->setMin(I)V

    .line 122
    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->constrain(III)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    .line 123
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->resetProgressInterpolator()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mOnSeekBarChangeListener:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    return-void
.end method

.method public setSnapProgress(I)V
    .locals 2

    .line 138
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->constrain(III)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapProgress:I

    .line 139
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result p1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3d8f5c29    # 0.07f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView;->mSnapRange:I

    .line 140
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->resetProgressInterpolator()V

    return-void
.end method
