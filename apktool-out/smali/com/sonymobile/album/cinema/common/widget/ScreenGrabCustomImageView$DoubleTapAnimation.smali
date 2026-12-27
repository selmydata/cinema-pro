.class Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;
.super Landroid/view/animation/ScaleAnimation;
.source "ScreenGrabCustomImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DoubleTapAnimation"
.end annotation


# instance fields
.field mFromScale:F

.field mPivotX:F

.field mPivotY:F

.field mToScale:F

.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;


# direct methods
.method public constructor <init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;FFFF)V
    .locals 7

    .line 651
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 652
    invoke-direct/range {v0 .. v6}, Landroid/view/animation/ScaleAnimation;-><init>(FFFFFF)V

    .line 653
    iput p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->mFromScale:F

    .line 654
    iput p3, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->mToScale:F

    .line 655
    iput p4, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->mPivotX:F

    .line 656
    iput p5, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->mPivotY:F

    return-void
.end method


# virtual methods
.method protected applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 2

    const/16 p2, 0x9

    .line 661
    new-array p2, p2, [F

    .line 662
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->getValues([F)V

    .line 664
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->mFromScale:F

    iget v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->mToScale:F

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    const/4 p1, 0x0

    .line 665
    aget p1, p2, p1

    div-float/2addr v0, p1

    .line 667
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;

    move-result-object p1

    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->mPivotX:F

    iget v1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->mPivotY:F

    invoke-virtual {p1, v0, v0, p2, v1}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 668
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method
