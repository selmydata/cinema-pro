.class Lcom/sonymobile/cinemapro/CinemaProActivity$1;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 183
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmProjectLoadFuture(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/util/concurrent/Future;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 184
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmProjectLoadFuture(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/util/concurrent/Future;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 187
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_PROJECT_LOAD_TIMEOUT:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 188
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$1;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->PROJECT_LOAD_FAILED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method
