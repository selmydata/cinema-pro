.class Lcom/sonymobile/cinemapro/controller/StateMachine$1$1;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine$1;->notifyResult(Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$1;

.field final synthetic val$result:Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine$1;Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 335
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$1;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1$1;->val$result:Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 338
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$1;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_STORE_COMPLETED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1$1;->val$result:Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method
