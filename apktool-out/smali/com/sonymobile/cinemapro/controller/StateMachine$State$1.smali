.class Lcom/sonymobile/cinemapro/controller/StateMachine$State$1;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine$State;->onCaptureCompleted(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

.field final synthetic val$callback:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine$State;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1041
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State$1;->val$callback:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 1044
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State$1;->val$callback:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;->onCaptureCompleted()V

    return-void
.end method
