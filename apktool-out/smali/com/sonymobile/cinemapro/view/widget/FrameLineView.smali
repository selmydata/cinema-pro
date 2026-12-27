.class public Lcom/sonymobile/cinemapro/view/widget/FrameLineView;
.super Landroid/view/View;
.source "FrameLineView.java"


# instance fields
.field private mAspectRatio:F

.field private final mClipping:Landroid/graphics/Rect;

.field private final mFrame:Landroid/graphics/Rect;

.field private final mInnerCircle:Landroid/graphics/Path;

.field private mInnerRadius:I

.field private final mOuterCircle:Landroid/graphics/Path;

.field private mOuterRadius:I

.field private final mPaint:Landroid/graphics/Paint;

.field private mStrokeWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 43
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    .line 26
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    .line 28
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mClipping:Landroid/graphics/Rect;

    .line 30
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mInnerCircle:Landroid/graphics/Path;

    .line 32
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mOuterCircle:Landroid/graphics/Path;

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 48
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    .line 26
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    .line 28
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mClipping:Landroid/graphics/Rect;

    .line 30
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mInnerCircle:Landroid/graphics/Path;

    .line 32
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mOuterCircle:Landroid/graphics/Path;

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 24
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    .line 26
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    .line 28
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mClipping:Landroid/graphics/Rect;

    .line 30
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mInnerCircle:Landroid/graphics/Path;

    .line 32
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mOuterCircle:Landroid/graphics/Path;

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 58
    sget-object v0, Lcom/sonymobile/cinemapro/R$styleable;->FrameLineView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 59
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x3

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p2, 0x4

    const/4 v0, 0x1

    .line 60
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mStrokeWidth:I

    .line 61
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    int-to-float p2, p2

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 62
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    .line 63
    invoke-virtual {p1, v1, p2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p2

    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mAspectRatio:F

    .line 64
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mInnerRadius:I

    const/4 p2, 0x2

    .line 65
    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mOuterRadius:I

    .line 66
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 108
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 110
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 111
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mClipping:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 112
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 113
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 115
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 116
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mInnerCircle:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipOutPath(Landroid/graphics/Path;)Z

    .line 117
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mOuterCircle:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 118
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    int-to-float v3, v0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v4, v0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 119
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    int-to-float v2, v0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    int-to-float v4, v0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v0

    iget-object v6, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 120
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 2

    .line 71
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 72
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Rect;->set(IIII)V

    .line 73
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 74
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mAspectRatio:F

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    .line 76
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mAspectRatio:F

    div-float/2addr p1, v0

    float-to-int p1, p1

    .line 77
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    sub-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x2

    .line 78
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->left:I

    .line 79
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->right:I

    sub-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->right:I

    goto :goto_0

    .line 82
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mAspectRatio:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    .line 83
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sub-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x2

    .line 84
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->top:I

    .line 85
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v1, v0

    iput v1, p1, Landroid/graphics/Rect;->bottom:I

    .line 88
    :goto_0
    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mStrokeWidth:I

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p1, v0

    .line 89
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->left:I

    .line 90
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->top:I

    .line 91
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->right:I

    .line 92
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, p1

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    .line 94
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mClipping:Landroid/graphics/Rect;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Rect;->set(IIII)V

    .line 95
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mClipping:Landroid/graphics/Rect;

    iget p2, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->getPaddingLeft()I

    move-result p3

    add-int/2addr p2, p3

    iput p2, p1, Landroid/graphics/Rect;->left:I

    .line 96
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mClipping:Landroid/graphics/Rect;

    iget p2, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->getPaddingTop()I

    move-result p3

    add-int/2addr p2, p3

    iput p2, p1, Landroid/graphics/Rect;->top:I

    .line 97
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mClipping:Landroid/graphics/Rect;

    iget p2, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->getPaddingRight()I

    move-result p3

    sub-int/2addr p2, p3

    iput p2, p1, Landroid/graphics/Rect;->right:I

    .line 98
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mClipping:Landroid/graphics/Rect;

    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->getPaddingBottom()I

    move-result p3

    sub-int/2addr p2, p3

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    .line 100
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mInnerCircle:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 101
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mInnerCircle:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    int-to-float p2, p2

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->centerY()I

    move-result p3

    int-to-float p3, p3

    iget p4, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mInnerRadius:I

    int-to-float p4, p4

    sget-object p5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 102
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mOuterCircle:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 103
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mOuterCircle:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    int-to-float p2, p2

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mFrame:Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->centerY()I

    move-result p3

    int-to-float p3, p3

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mOuterRadius:I

    int-to-float p0, p0

    sget-object p4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, p2, p3, p0, p4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method public setAspectRatio(F)V
    .locals 0

    .line 149
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mAspectRatio:F

    .line 150
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->requestLayout()V

    return-void
.end method

.method public setInnerRadius(I)V
    .locals 0

    .line 159
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mInnerRadius:I

    .line 160
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->requestLayout()V

    return-void
.end method

.method public setOuterRadius(I)V
    .locals 0

    .line 169
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mOuterRadius:I

    .line 170
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->requestLayout()V

    return-void
.end method

.method public setStrokeColor(I)V
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->invalidate()V

    return-void
.end method

.method public setStrokeWidth(I)V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->mPaint:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 140
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FrameLineView;->requestLayout()V

    return-void
.end method
