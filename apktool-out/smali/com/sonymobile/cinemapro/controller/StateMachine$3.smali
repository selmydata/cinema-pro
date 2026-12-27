.class Lcom/sonymobile/cinemapro/controller/StateMachine$3;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;->onRecordingStarted(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    .line 3081
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$3;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3085
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isNagaraBoard()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSagamiBoard()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$3;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    .line 3086
    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mgetCurrentStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v2, :cond_0

    .line 3087
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$3;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_SD_CARD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_0

    .line 3089
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$3;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_ANOTHER_APPLICATION:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 3091
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$3;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v2, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$3;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning-IA;)V

    new-array p0, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method
