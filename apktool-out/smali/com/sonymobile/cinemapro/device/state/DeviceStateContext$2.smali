.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mVideoSavingRequestBuilder:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 1316
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1317
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->mVideoSavingRequestBuilder:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    return-void
.end method


# virtual methods
.method public getVideoSavingRequestBuilder()Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;
    .locals 0

    .line 1326
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->mVideoSavingRequestBuilder:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    return-object p0
.end method

.method public onRecordError(II)V
    .locals 3

    .line 1336
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmDeviceStateMachine(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_ON_VIDEO_RECORDING_DONE:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 1338
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->releaseRecorder()V

    .line 1339
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onRecordError(II)V

    return-void
.end method

.method public onRecordFinished(Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V
    .locals 3

    .line 1350
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmDeviceStateMachine(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_ON_VIDEO_RECORDING_DONE:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 1352
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->getVideoSavingRequestBuilder()Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onRecordFinished(Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V

    return-void
.end method

.method public onRecordProgress(J)V
    .locals 0

    .line 1331
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onRecordProgress(J)V

    return-void
.end method

.method public onRecordStopped(Z)V
    .locals 1

    .line 1344
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmDeviceStateMachine(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_ON_RECORDING_STOPPED:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public setSavingRequestBuilder(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
    .locals 1

    .line 1321
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1322
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$2;->mVideoSavingRequestBuilder:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    return-void
.end method
