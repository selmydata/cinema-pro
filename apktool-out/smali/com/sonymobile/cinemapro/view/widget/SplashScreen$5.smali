.class Lcom/sonymobile/cinemapro/view/widget/SplashScreen$5;
.super Ljava/lang/Object;
.source "SplashScreen.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$alpha:Landroid/view/animation/AlphaAnimation;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;Landroid/view/animation/AlphaAnimation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$5;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$5;->val$alpha:Landroid/view/animation/AlphaAnimation;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$5;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->-$$Nest$fgetmSplashScreenImageView(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$5;->val$alpha:Landroid/view/animation/AlphaAnimation;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
