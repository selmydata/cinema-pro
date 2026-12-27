.class Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$2;
.super Ljava/lang/Object;
.source "CinemaProFirstBootActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnWindowAttachListener;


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

    .line 99
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$2;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onWindowAttached()V
    .locals 1

    .line 102
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 103
    const-string v0, "onWindowAttached() E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$2;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$fgetmIsFinishedPlaybackSplash(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 106
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$2;->this$0:Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->-$$Nest$mopenTutorial(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V

    .line 108
    :cond_1
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    .line 109
    const-string p0, "onWindowAttached() X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public onWindowDetached()V
    .locals 0

    .line 115
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    .line 116
    const-string p0, "onWindowDetached() E"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 119
    :cond_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    .line 120
    const-string p0, "onWindowDetached() X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void
.end method
