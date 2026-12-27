.class public Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;
.super Ljava/lang/Object;
.source "ViewAnimatorUtils.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createFadeInAnimator(Landroid/view/View;)Landroid/view/ViewPropertyAnimator;
    .locals 2

    .line 28
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 29
    invoke-static {v0, p0, v1}, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;->injectBaseAnimationProps(Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V

    const/high16 p0, 0x3f800000    # 1.0f

    .line 30
    invoke-virtual {v0, p0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    return-object v0
.end method

.method public static createFadeOutAnimator(Landroid/view/View;I)Landroid/view/ViewPropertyAnimator;
    .locals 1

    .line 21
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 22
    invoke-static {v0, p0, p1}, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;->injectBaseAnimationProps(Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V

    const/4 p0, 0x0

    .line 23
    invoke-virtual {v0, p0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    return-object v0
.end method

.method private static injectBaseAnimationProps(Landroid/view/ViewPropertyAnimator;Landroid/view/View;I)V
    .locals 2

    const/4 v0, 0x0

    .line 36
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 37
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 39
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x10e0000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    int-to-long v0, v0

    .line 40
    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    .line 41
    new-instance v0, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v0}, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    .line 42
    new-instance v0, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils$1;

    invoke-direct {v0, p1, p2}, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils$1;-><init>(Landroid/view/View;I)V

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method
