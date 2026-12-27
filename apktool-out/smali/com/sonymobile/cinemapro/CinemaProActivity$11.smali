.class Lcom/sonymobile/cinemapro/CinemaProActivity$11;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V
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

    .line 2026
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$11;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2029
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$11;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmIsPaused(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2032
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$11;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_RESUME:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method
