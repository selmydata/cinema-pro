.class Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;
.super Ljava/lang/Object;
.source "DeviceStateMachine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

.field final synthetic val$event:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

.field final synthetic val$params:[Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 143
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$event:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoke EVENT:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$event:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", state:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCopiedCaptureRequestHolder(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCopiedCaptureRequestHolder(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setCaptureRequestHolder(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V

    .line 153
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$2;->$SwitchMap$com$sonymobile$cinemapro$device$DeviceStateMachine$DeviceTransitterEvent:[I

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$event:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown event. ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$event:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :pswitch_0
    return-void

    .line 272
    :pswitch_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleChangeZoomRatio(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 269
    :pswitch_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopMonitorZoom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 266
    :pswitch_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStartMonitorZoom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 263
    :pswitch_4
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleOnRecordingStopped(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 260
    :pswitch_5
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleOnRecordingDone(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 257
    :pswitch_6
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 254
    :pswitch_7
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopAudioRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 251
    :pswitch_8
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStartRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 248
    :pswitch_9
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handlePrepareRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 245
    :pswitch_a
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopWbCustom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 242
    :pswitch_b
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStartWbCustom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 239
    :pswitch_c
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopHistogramMonitoring(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 236
    :pswitch_d
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStartHistogramMonitoring(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 233
    :pswitch_e
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 230
    :pswitch_f
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStartFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 227
    :pswitch_10
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 224
    :pswitch_11
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStartFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 221
    :pswitch_12
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 218
    :pswitch_13
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStartObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 215
    :pswitch_14
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleChangeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 212
    :pswitch_15
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopMonitorPoseRotation(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 209
    :pswitch_16
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStartMonitorPoseRotation(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 206
    :pswitch_17
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleOnCaptureStarted(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 203
    :pswitch_18
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleOnObjectTracked(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 200
    :pswitch_19
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleOnObjectTrackingLost(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 197
    :pswitch_1a
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 194
    :pswitch_1b
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleUpdateRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 191
    :pswitch_1c
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleFinalizePreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 188
    :pswitch_1d
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStartPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 185
    :pswitch_1e
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleStopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 182
    :pswitch_1f
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleCreateSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 179
    :pswitch_20
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleCaptureSessionConfigured(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 176
    :pswitch_21
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleCaptureSessionReady(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 173
    :pswitch_22
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleCameraOpened(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto :goto_0

    .line 170
    :pswitch_23
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleEvfPrepared(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto :goto_0

    .line 167
    :pswitch_24
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto :goto_0

    .line 164
    :pswitch_25
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleFinalize(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto :goto_0

    .line 161
    :pswitch_26
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto :goto_0

    .line 158
    :pswitch_27
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleCameraOpen(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    goto :goto_0

    .line 155
    :pswitch_28
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->val$params:[Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->handleInitialize(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    .line 285
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->getNextState()Lcom/sonymobile/cinemapro/device/state/DeviceState;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
