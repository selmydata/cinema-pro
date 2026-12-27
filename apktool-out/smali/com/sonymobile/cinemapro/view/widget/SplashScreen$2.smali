.class Lcom/sonymobile/cinemapro/view/widget/SplashScreen$2;
.super Ljava/lang/Object;
.source "SplashScreen.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    .line 74
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 77
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->-$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 78
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->-$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;->onFinish()V

    .line 80
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->-$$Nest$fgetmSplashScreenVideoView(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Landroid/widget/VideoView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 81
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SplashScreen$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->-$$Nest$fgetmSplashScreenVideoView(Lcom/sonymobile/cinemapro/view/widget/SplashScreen;)Landroid/widget/VideoView;

    move-result-object p0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/VideoView;->setVisibility(I)V

    return-void
.end method
