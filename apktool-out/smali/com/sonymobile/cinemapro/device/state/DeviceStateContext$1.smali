.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$1;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$1;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 126
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$1;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmDeviceStateMachine(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_ON_EVF_PREPARE_TIMEOUT:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v1, -0x1

    .line 127
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "Timeout onEvfPrepared!!"

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 126
    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method
