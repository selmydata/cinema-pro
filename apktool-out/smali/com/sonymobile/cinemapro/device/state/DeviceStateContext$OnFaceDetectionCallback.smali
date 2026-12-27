.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnFaceDetectionCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 1209
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method


# virtual methods
.method public onFaceDetection(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;ZZZ)V
    .locals 7

    .line 1217
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmVideoRecorder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/recorder/RecorderController;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmVideoRecorder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/recorder/RecorderController;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->isRecording()Z

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move v5, v0

    .line 1218
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnFaceDetectionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v1

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v6, p4

    invoke-interface/range {v1 .. v6}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onFaceDetected(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;ZZZZ)V

    return-void
.end method
