.class Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ViewAnimatorUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;->injectBaseAnimationProps(Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$finalVisibility:I

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;I)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils$1;->val$view:Landroid/view/View;

    iput p2, p0, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils$1;->val$finalVisibility:I

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 46
    iget-object p1, p0, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils$1;->val$view:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    .line 47
    iget-object p1, p0, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils$1;->val$view:Landroid/view/View;

    iget p0, p0, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils$1;->val$finalVisibility:I

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
