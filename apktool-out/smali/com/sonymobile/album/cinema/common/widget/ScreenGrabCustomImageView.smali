.class public Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "ScreenGrabCustomImageView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;,
        Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener;,
        Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;,
        Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;
    }
.end annotation


# static fields
.field private static final ANIMATION_SCALE_DURATION:I = 0xc8

.field private static final APPROXIMATE_SCALE:F = 0.1f

.field private static final DEFAULT_SCALE:F = 1.0f

.field private static final DOUBLE_TAP_SCALE:F = 2.0f

.field private static final IMAGE_SIZE:I = 0x800

.field private static final MATRIX_VALUES_NUM:I = 0x9

.field private static final MAX_SCALE:F = 5.0f

.field private static final MODE_DRAG:I = 0x1

.field private static final MODE_NONE:I = 0x0

.field private static final MODE_ZOOM:I = 0x2

.field private static final SPAN_LIMIT:F = 10.0f

.field private static final SWIPE_DOWN_THRESHOLD_PX:I = 0x190

.field private static final TAG:Ljava/lang/String; = "ScreenGrabCustomImageView"


# instance fields
.field private mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mDownPoint:Landroid/graphics/PointF;

.field private mGestureDetector:Landroidx/core/view/GestureDetectorCompat;

.field private mImageMatrix:Landroid/graphics/Matrix;

.field private mImageUri:Landroid/net/Uri;

.field private mInitialScale:F

.field private mIsBroken:Z

.field private mMidPoint:Landroid/graphics/PointF;

.field private mMode:I

.field private mMovePoint:Landroid/graphics/PointF;

.field private mSavedImageMatrix:Landroid/graphics/Matrix;

.field private mSpan:F

.field private mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsBroken(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mIsBroken:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSavedImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateChangedListener(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmAnimation(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    return-void
.end method

.method static bridge synthetic -$$Nest$msetValueToMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;IFLandroid/graphics/Matrix;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setValueToMatrix(IFLandroid/graphics/Matrix;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartScaleAnimation(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;ILandroid/view/MotionEvent;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->startScaleAnimation(ILandroid/view/MotionEvent;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 92
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageUri:Landroid/net/Uri;

    .line 75
    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    .line 76
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMidPoint:Landroid/graphics/PointF;

    .line 77
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMovePoint:Landroid/graphics/PointF;

    .line 78
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mDownPoint:Landroid/graphics/PointF;

    .line 79
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    .line 80
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    const/4 v0, 0x0

    .line 81
    iput v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSpan:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 82
    iput v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    const/4 v0, 0x0

    .line 85
    iput v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMode:I

    .line 86
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mIsBroken:Z

    .line 93
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->initialize(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 74
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageUri:Landroid/net/Uri;

    .line 75
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    .line 76
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMidPoint:Landroid/graphics/PointF;

    .line 77
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMovePoint:Landroid/graphics/PointF;

    .line 78
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mDownPoint:Landroid/graphics/PointF;

    .line 79
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    .line 80
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    const/4 p2, 0x0

    .line 81
    iput p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSpan:F

    const/high16 p2, 0x3f800000    # 1.0f

    .line 82
    iput p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    const/4 p2, 0x0

    .line 85
    iput p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMode:I

    .line 86
    iput-boolean p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mIsBroken:Z

    .line 98
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->initialize(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 102
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 74
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageUri:Landroid/net/Uri;

    .line 75
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    .line 76
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMidPoint:Landroid/graphics/PointF;

    .line 77
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMovePoint:Landroid/graphics/PointF;

    .line 78
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mDownPoint:Landroid/graphics/PointF;

    .line 79
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    .line 80
    new-instance p2, Landroid/graphics/Matrix;

    invoke-direct {p2}, Landroid/graphics/Matrix;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    const/4 p2, 0x0

    .line 81
    iput p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSpan:F

    const/high16 p2, 0x3f800000    # 1.0f

    .line 82
    iput p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    const/4 p2, 0x0

    .line 85
    iput p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMode:I

    .line 86
    iput-boolean p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mIsBroken:Z

    .line 103
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->initialize(Landroid/content/Context;)V

    return-void
.end method

.method private actionCancel(Landroid/view/MotionEvent;)V
    .locals 1

    .line 484
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->isScaled()Z

    move-result p1

    if-nez p1, :cond_0

    .line 485
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    sget-object v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->NONE:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    invoke-interface {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;->onStateChanged(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;)V

    const/4 p1, 0x0

    .line 486
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setTranslationY(F)V

    :cond_0
    return-void
.end method

.method private actionDown(Landroid/view/MotionEvent;)V
    .locals 3

    .line 438
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMovePoint:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 439
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mDownPoint:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V

    .line 440
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, p0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    return-void
.end method

.method private actionMove(Landroid/view/MotionEvent;)V
    .locals 3

    .line 444
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 446
    iget v1, v0, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMovePoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    .line 447
    iget v0, v0, Landroid/graphics/PointF;->y:F

    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMovePoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, v2

    .line 449
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->isScaled()Z

    move-result v2

    if-nez v2, :cond_1

    .line 450
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mDownPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    sub-float/2addr v0, p1

    float-to-int p1, v0

    if-gez p1, :cond_0

    .line 451
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I

    move-result v1

    if-le v0, v1, :cond_0

    neg-int p1, p1

    int-to-float p1, p1

    .line 452
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setTranslationY(F)V

    .line 453
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    sget-object v0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->TRANSLATING:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    invoke-interface {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;->onStateChanged(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;)V

    .line 454
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;->onSwipeDownStarted()V

    :cond_0
    return-void

    .line 459
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    const/16 p1, 0x9

    .line 461
    new-array p1, p1, [F

    .line 462
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->getValues([F)V

    .line 464
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    aget v1, p1, v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-direct {p0, v0, v1, v2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->checkAndSetXPosition(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V

    .line 465
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x4

    aget p1, p1, v1

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-direct {p0, v0, p1, v1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->checkAndSetYPosition(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V

    .line 467
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method

.method private actionPointerDown(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 491
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getSpan(Landroid/view/MotionEvent;)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    cmpg-float v1, v0, v1

    const/4 v2, 0x0

    if-gez v1, :cond_0

    return v2

    .line 495
    :cond_0
    iput v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSpan:F

    .line 497
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    add-float/2addr v0, v3

    .line 498
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v2, p1

    .line 500
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMidPoint:Landroid/graphics/PointF;

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    div-float/2addr v2, v3

    invoke-virtual {p1, v0, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 501
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    return v1
.end method

.method private actionPointerMove(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 507
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 509
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v0

    .line 510
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getScale(Landroid/view/MotionEvent;)F

    move-result p1

    mul-float/2addr v0, p1

    .line 513
    iget-boolean v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mIsBroken:Z

    if-nez v1, :cond_1

    iget v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_1

    const/high16 v1, 0x40a00000    # 5.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    .line 517
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMidPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMidPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, p1, p1, v1, v2}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 518
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private actionUp(Landroid/view/MotionEvent;)V
    .locals 2

    .line 472
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->isScaled()Z

    move-result v0

    if-nez v0, :cond_1

    .line 473
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    sget-object v1, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->NONE:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    invoke-interface {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;->onStateChanged(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;)V

    .line 474
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mDownPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    sub-float/2addr v0, p1

    float-to-int p1, v0

    if-gez p1, :cond_0

    .line 475
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 v0, 0x190

    if-le p1, v0, :cond_0

    .line 476
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;->onSwipeDownFinished()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 478
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setTranslationY(F)V

    :cond_1
    :goto_0
    return-void
.end method

.method private checkAndSetXPosition(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 391
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 392
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    const/16 p2, 0x9

    .line 394
    new-array p2, p2, [F

    .line 395
    invoke-virtual {p3, p2}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v1, 0x2

    .line 397
    aget p2, p2, v1

    cmpl-float v2, v0, p1

    if-lez v2, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    cmpl-float v3, p2, v2

    if-lez v3, :cond_2

    .line 404
    invoke-direct {p0, v1, v2, p3}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setValueToMatrix(IFLandroid/graphics/Matrix;)V

    goto :goto_0

    :cond_2
    add-float/2addr p1, p2

    cmpg-float v2, p1, v0

    if-gez v2, :cond_3

    sub-float/2addr v0, p1

    add-float/2addr p2, v0

    .line 407
    invoke-direct {p0, v1, p2, p3}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setValueToMatrix(IFLandroid/graphics/Matrix;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private checkAndSetYPosition(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 416
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 417
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    const/16 p2, 0x9

    .line 420
    new-array p2, p2, [F

    .line 421
    invoke-virtual {p3, p2}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v1, 0x5

    .line 423
    aget p2, p2, v1

    cmpl-float v2, v0, p1

    if-lez v2, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    cmpl-float v3, p2, v2

    if-lez v3, :cond_2

    .line 430
    invoke-direct {p0, v1, v2, p3}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setValueToMatrix(IFLandroid/graphics/Matrix;)V

    goto :goto_0

    :cond_2
    add-float/2addr p1, p2

    cmpg-float v2, p1, v0

    if-gez v2, :cond_3

    sub-float/2addr v0, p1

    add-float/2addr p2, v0

    .line 433
    invoke-direct {p0, v1, p2, p3}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setValueToMatrix(IFLandroid/graphics/Matrix;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private drawInitialize()V
    .locals 4

    .line 212
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 213
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 216
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageUri:Landroid/net/Uri;

    if-nez v0, :cond_1

    return-void

    .line 220
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageUri:Landroid/net/Uri;

    const/16 v2, 0x800

    invoke-static {v0, v1, v2}, Lcom/sonymobile/album/cinema/util/ThumbnailUtils;->getImageThumbnail(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_2

    .line 223
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$drawable;->cine_arch_image_broken_thumb:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    .line 225
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mIsBroken:Z

    .line 228
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-super {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/16 v0, 0x9

    .line 231
    new-array v0, v0, [F

    .line 232
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 233
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getInitialScale(Landroid/graphics/Bitmap;)F

    move-result v1

    iput v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    .line 234
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-direct {p0, v2, v1, v3}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setCenteringY(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V

    const/4 v1, 0x0

    .line 236
    aget v0, v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3

    .line 237
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 238
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 240
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-super {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method

.method private dumpMatrix(Landroid/graphics/Matrix;)V
    .locals 6

    const/16 p0, 0x9

    .line 621
    new-array v0, p0, [F

    .line 622
    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 p1, 0x0

    move v1, p1

    :goto_0
    if-ge p1, p0, :cond_0

    .line 624
    aget v2, v0, p1

    .line 625
    sget-object v3, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "matrix value["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getInitialScale(Landroid/graphics/Bitmap;)F
    .locals 2

    if-nez p1, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 248
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 249
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getHeight()I

    move-result p0

    int-to-float p0, p0

    .line 251
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 252
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v0, v1

    div-float/2addr p0, p1

    .line 257
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method private getMatrixScale(Landroid/graphics/Matrix;)F
    .locals 0

    const/16 p0, 0x9

    .line 529
    new-array p0, p0, [F

    .line 530
    invoke-virtual {p1, p0}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 p1, 0x0

    .line 532
    aget p0, p0, p1

    const/4 p1, 0x0

    cmpl-float p1, p0, p1

    if-nez p1, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    :cond_0
    return p0
.end method

.method private getScale(Landroid/view/MotionEvent;)F
    .locals 0

    .line 524
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getSpan(Landroid/view/MotionEvent;)F

    move-result p1

    .line 525
    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSpan:F

    div-float/2addr p1, p0

    return p1
.end method

.method private getSpan(Landroid/view/MotionEvent;)F
    .locals 3

    const/4 p0, 0x0

    .line 540
    invoke-virtual {p1, p0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    sub-float/2addr v0, v2

    .line 541
    invoke-virtual {p1, p0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr p0, p1

    mul-float/2addr v0, v0

    mul-float/2addr p0, p0

    add-float/2addr v0, p0

    float-to-double p0, v0

    .line 543
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private initialize(Landroid/content/Context;)V
    .locals 3

    .line 200
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 201
    invoke-virtual {p0, p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 202
    new-instance v0, Landroidx/core/view/GestureDetectorCompat;

    new-instance v1, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener;-><init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener-IA;)V

    invoke-direct {v0, p1, v1}, Landroidx/core/view/GestureDetectorCompat;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mGestureDetector:Landroidx/core/view/GestureDetectorCompat;

    return-void
.end method

.method private isScaled()Z
    .locals 2

    .line 547
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getMatrixScale(Landroid/graphics/Matrix;)F

    move-result v0

    .line 548
    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    const v1, 0x3dcccccd    # 0.1f

    add-float/2addr p0, v1

    cmpl-float p0, v0, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private onTouchDragEvent(Landroid/view/MotionEvent;I)Z
    .locals 3

    const/4 v0, 0x1

    if-eqz p2, :cond_4

    const/4 v1, 0x0

    if-eq p2, v0, :cond_3

    const/4 v2, 0x2

    if-eq p2, v2, :cond_1

    const/4 v2, 0x3

    if-eq p2, v2, :cond_0

    goto :goto_0

    .line 283
    :cond_0
    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setMode(I)V

    .line 284
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->actionCancel(Landroid/view/MotionEvent;)V

    .line 285
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    goto :goto_1

    .line 270
    :cond_1
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMode:I

    if-ne p2, v0, :cond_2

    .line 271
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->actionMove(Landroid/view/MotionEvent;)V

    .line 272
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMovePoint:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, p2, p1}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v1

    goto :goto_1

    .line 277
    :cond_3
    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setMode(I)V

    .line 278
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->actionUp(Landroid/view/MotionEvent;)V

    .line 279
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    goto :goto_1

    .line 265
    :cond_4
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->actionDown(Landroid/view/MotionEvent;)V

    .line 266
    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setMode(I)V

    :goto_1
    return v0
.end method

.method private onTouchPointerEvent(Landroid/view/MotionEvent;I)Z
    .locals 5

    .line 296
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eq p2, v1, :cond_5

    const/4 v3, 0x5

    const/4 v4, 0x1

    if-eq p2, v3, :cond_3

    const/4 p1, 0x6

    if-eq p2, p1, :cond_0

    goto :goto_2

    .line 313
    :cond_0
    invoke-direct {p0, v2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setMode(I)V

    .line 315
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    if-eqz p1, :cond_2

    .line 316
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->isScaled()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 317
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    sget-object p2, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->TRANSLATING:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;->onStateChanged(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;)V

    goto :goto_0

    .line 319
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    invoke-virtual {p1, p2, p2}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 320
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    sget-object p2, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->NONE:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;->onStateChanged(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;)V

    .line 321
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 324
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    if-eqz v0, :cond_4

    .line 327
    invoke-interface {v0, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_1

    .line 300
    :cond_3
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->actionPointerDown(Landroid/view/MotionEvent;)Z

    .line 301
    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setMode(I)V

    if-eqz v0, :cond_4

    .line 303
    invoke-interface {v0, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_4
    :goto_1
    move v2, v4

    goto :goto_2

    .line 308
    :cond_5
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMode:I

    if-ne p2, v1, :cond_6

    .line 309
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->actionPointerMove(Landroid/view/MotionEvent;)Z

    move-result v2

    :cond_6
    :goto_2
    return v2
.end method

.method private setCenteringX(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 351
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 353
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    const/16 p2, 0x9

    .line 356
    new-array p2, p2, [F

    .line 357
    invoke-virtual {p3, p2}, Landroid/graphics/Matrix;->getValues([F)V

    sub-float/2addr v0, p1

    const/4 p1, 0x0

    cmpl-float p1, v0, p1

    if-lez p1, :cond_1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v0, p1

    const/4 p1, 0x2

    .line 362
    invoke-direct {p0, p1, v0, p3}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setValueToMatrix(IFLandroid/graphics/Matrix;)V

    :cond_1
    return-void
.end method

.method private setCenteringY(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 371
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    .line 373
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    const/16 p2, 0x9

    .line 376
    new-array p2, p2, [F

    .line 377
    invoke-virtual {p3, p2}, Landroid/graphics/Matrix;->getValues([F)V

    sub-float/2addr v0, p1

    const/4 p1, 0x0

    cmpl-float p1, v0, p1

    if-lez p1, :cond_1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v0, p1

    const/4 p1, 0x5

    .line 382
    invoke-direct {p0, p1, v0, p3}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setValueToMatrix(IFLandroid/graphics/Matrix;)V

    :cond_1
    return-void
.end method

.method private setMode(I)V
    .locals 0

    .line 208
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMode:I

    return-void
.end method

.method private setValueToMatrix(IFLandroid/graphics/Matrix;)V
    .locals 0

    const/16 p0, 0x9

    .line 339
    new-array p0, p0, [F

    .line 340
    invoke-virtual {p3, p0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 342
    aput p2, p0, p1

    .line 343
    invoke-virtual {p3, p0}, Landroid/graphics/Matrix;->setValues([F)V

    return-void
.end method

.method private startScaleAnimation(ILandroid/view/MotionEvent;)V
    .locals 9

    .line 555
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->hasStarted()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 559
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mSavedImageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 561
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->isScaled()Z

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_1

    .line 562
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    .line 563
    sget-object v2, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->NONE:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    goto :goto_0

    .line 565
    :cond_1
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    mul-float/2addr v0, v1

    .line 566
    sget-object v2, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;->TRANSLATING:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    .line 569
    :goto_0
    new-instance v6, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;

    invoke-direct {v6, p0, v2, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;-><init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;F)V

    .line 596
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->isScaled()Z

    move-result v0

    const/4 v7, 0x0

    if-eqz v0, :cond_3

    const/16 v0, 0x9

    .line 597
    new-array v0, v0, [F

    .line 598
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v2, v0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 599
    aget v2, v0, v7

    cmpl-float v1, v2, v1

    if-lez v1, :cond_2

    .line 600
    new-instance v8, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    aget v2, v0, v7

    iget v3, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    .line 601
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;-><init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;FFFF)V

    iput-object v8, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    goto :goto_1

    .line 603
    :cond_2
    new-instance v8, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    aget v2, v0, v7

    iget v3, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    const/4 v1, 0x2

    aget v1, v0, v1

    .line 605
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/4 v1, 0x5

    aget v0, v0, v1

    .line 606
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v5

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;-><init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;FFFF)V

    iput-object v8, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    goto :goto_1

    .line 609
    :cond_3
    new-instance v8, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    iget v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mInitialScale:F

    mul-float v3, v2, v1

    .line 610
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;-><init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;FFFF)V

    iput-object v8, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    .line 613
    :goto_1
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->setDuration(J)V

    .line 614
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->setFillEnabled(Z)V

    .line 615
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    invoke-virtual {v0, v7}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->setRepeatCount(I)V

    .line 616
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    invoke-virtual {v0, v6}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 617
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mAnimation:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 157
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    const/16 v1, 0x9

    .line 158
    new-array v1, v1, [F

    .line 160
    iget v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mMode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    .line 161
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 162
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    const/high16 v2, -0x1000000

    .line 163
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 166
    :cond_0
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->getValues([F)V

    .line 168
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    aget v4, v1, v3

    invoke-direct {p0, v2, v4, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setCenteringY(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V

    .line 169
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    aget v4, v1, v3

    invoke-direct {p0, v2, v4, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setCenteringX(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V

    .line 170
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    aget v3, v1, v3

    invoke-direct {p0, v2, v3, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->checkAndSetXPosition(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V

    .line 171
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    const/4 v3, 0x4

    aget v1, v1, v3

    invoke-direct {p0, v2, v1, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->checkAndSetYPosition(Landroid/graphics/Bitmap;FLandroid/graphics/Matrix;)V

    .line 173
    invoke-super {p0, v0}, Landroidx/appcompat/widget/AppCompatImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 174
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 142
    invoke-super/range {p0 .. p5}, Landroidx/appcompat/widget/AppCompatImageView;->onLayout(ZIIII)V

    .line 144
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->getWidth()I

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 148
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    .line 149
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 152
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->drawInitialize()V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 130
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    .line 132
    invoke-direct {p0, p2, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->onTouchDragEvent(Landroid/view/MotionEvent;I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 134
    invoke-direct {p0, p2, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->onTouchPointerEvent(Landroid/view/MotionEvent;I)Z

    move-result v0

    .line 136
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mGestureDetector:Landroidx/core/view/GestureDetectorCompat;

    invoke-virtual {p0, p2}, Landroidx/core/view/GestureDetectorCompat;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method public setImageUri(Landroid/net/Uri;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 187
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mImageUri:Landroid/net/Uri;

    return-void
.end method

.method public setOnStateChangedListener(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    return-void
.end method
