.class Lcom/sonymobile/cinemapro/view/widget/SplashScreen$4;
.super Ljava/lang/Object;
.source "SplashScreen.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->show(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$4;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 105
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$4;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->-$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 106
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$4;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->-$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;->onFinish()V

    .line 108
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$4;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->-$$Nest$fgetmSplashScreenImageView(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 109
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$4;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->-$$Nest$fgetmSplashScreenImageView(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Landroid/widget/ImageView;

    move-result-object p0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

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
