.class public Lcom/sonymobile/cinemapro/view/widget/HistogramView;
.super Landroid/view/View;
.source "HistogramView.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;
.implements Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;


# static fields
.field private static final VERTICAL_LIMIT_RATIO:F = 0.0417f


# instance fields
.field private mBackgroundColor:I

.field private mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private mFrameColor:I

.field private mFrameThickness:I

.field private mHeight:F

.field private mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

.field private mIsUpdated:Z

.field private final mPaint:Landroid/graphics/Paint;

.field private mWidth:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 60
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mIsUpdated:Z

    const/4 v0, 0x0

    .line 61
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 50
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mIsUpdated:Z

    .line 51
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 31
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    const/4 p3, 0x0

    .line 47
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mIsUpdated:Z

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 65
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070199

    .line 67
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mFrameThickness:I

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f06007b

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mFrameColor:I

    .line 69
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/R$styleable;->HistogramView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    const/high16 v0, -0x1000000

    .line 70
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mBackgroundColor:I

    .line 71
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private updateHistogramChangedListener(Z)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 85
    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V

    goto :goto_0

    .line 87
    :cond_1
    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 119
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 122
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mBackgroundColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 125
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mFrameColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 126
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 127
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mFrameThickness:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 128
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mFrameThickness:I

    int-to-double v1, v0

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v1, v3

    double-to-float v6, v1

    int-to-double v1, v0

    mul-double/2addr v1, v3

    double-to-float v7, v1

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mWidth:F

    int-to-double v8, v0

    mul-double/2addr v8, v3

    double-to-float v2, v8

    sub-float v8, v1, v2

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHeight:F

    int-to-double v9, v0

    mul-double/2addr v9, v3

    double-to-float v0, v9

    sub-float v9, v1, v0

    iget-object v10, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 135
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    if-nez v0, :cond_0

    return-void

    .line 140
    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;->getHistogramBucketCount()I

    move-result v0

    .line 141
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mWidth:F

    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mFrameThickness:I

    int-to-float v3, v2

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    sub-float/2addr v1, v3

    int-to-float v0, v0

    div-float/2addr v1, v0

    .line 142
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHeight:F

    int-to-float v2, v2

    mul-float/2addr v2, v4

    sub-float/2addr v0, v2

    .line 143
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 145
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    .line 146
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f06007d

    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    .line 145
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v2, 0x0

    .line 151
    :goto_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;->getHistogram()[I

    move-result-object v3

    array-length v3, v3

    if-ge v2, v3, :cond_2

    int-to-float v3, v2

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    mul-float/2addr v3, v1

    .line 153
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;->getHistogram()[I

    move-result-object v4

    aget v4, v4, v2

    int-to-float v4, v4

    iget-object v5, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    .line 154
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;->getMaxHistogramCount()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    const v5, 0x3d2acd9f    # 0.0417f

    cmpg-float v6, v4, v5

    if-gtz v6, :cond_1

    div-float/2addr v4, v5

    goto :goto_1

    :cond_1
    const/high16 v4, 0x3f800000    # 1.0f

    .line 157
    :goto_1
    iget v5, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mFrameThickness:I

    int-to-float v6, v5

    add-float v8, v3, v6

    iget v6, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHeight:F

    int-to-float v7, v5

    sub-float v9, v6, v7

    int-to-float v5, v5

    add-float v10, v3, v5

    mul-float/2addr v4, v0

    sub-float v11, v0, v4

    iget-object v12, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mPaint:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    const/4 p1, 0x1

    .line 94
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mIsUpdated:Z

    return-void
.end method

.method public onSizeChanged(IIII)V
    .locals 0

    int-to-float p1, p1

    .line 107
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mWidth:F

    int-to-float p1, p2

    .line 108
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHeight:F

    return-void
.end method

.method public onUpdateDisplayRequested()V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mIsUpdated:Z

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->postInvalidate()V

    const/4 v0, 0x0

    .line 101
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mIsUpdated:Z

    :cond_0
    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .locals 0

    .line 113
    invoke-super {p0, p1}, Landroid/view/View;->onVisibilityAggregated(Z)V

    .line 114
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->updateHistogramChangedListener(Z)V

    return-void
.end method

.method public setCameraAccessor(Lcom/sonymobile/cinemapro/CameraAccessor;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 76
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/HistogramView;->updateHistogramChangedListener(Z)V

    return-void
.end method
