.class Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$1;
.super Ljava/lang/Object;
.source "CinemaProFirstBootActivity.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$fgetmRootView(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$fgetmRootView(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$mopenTutorial(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V

    goto :goto_0

    .line 93
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$fputmIsFinishedPlaybackSplash(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;Z)V

    :goto_0
    return-void
.end method
