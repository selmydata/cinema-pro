.class Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;
.super Ljava/lang/Object;
.source "ScreenGrabCustomImageView.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->startScaleAnimation(ILandroid/view/MotionEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

.field final synthetic val$changeScale:F

.field final synthetic val$state:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 569
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->val$state:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    iput p3, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->val$changeScale:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 3

    .line 577
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmStateChangedListener(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 578
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmStateChangedListener(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->val$state:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;

    invoke-interface {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;->onStateChanged(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$ImageState;)V

    .line 581
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->val$changeScale:F

    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$msetValueToMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;IFLandroid/graphics/Matrix;)V

    .line 582
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->val$changeScale:F

    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {p1, v2, v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$msetValueToMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;IFLandroid/graphics/Matrix;)V

    .line 584
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 585
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmSavedImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmImageMatrix(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 587
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fputmAnimation(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$DoubleTapAnimation;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
