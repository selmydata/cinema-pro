.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->startAnimation(ZLjava/lang/Runnable;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

.field final synthetic val$endAction:Ljava/lang/Runnable;

.field final synthetic val$isScaleUp:Z


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;ZLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 539
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->val$isScaleUp:Z

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->val$endAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 547
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->val$endAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 548
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 550
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->val$isScaleUp:Z

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$fputmIsScaleUpCompleted(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V

    .line 551
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$fputmAnimation(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Landroid/view/animation/Animation;)V

    .line 552
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->val$isScaleUp:Z

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mupdateDispItem(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    .line 542
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$4;->val$isScaleUp:Z

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$mupdateDispItem(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Z)V

    return-void
.end method
