.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnHistogramChangedCallback;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnHistogramChangedCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 1263
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnHistogramChangedCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnHistogramChangedCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnHistogramChangedCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method


# virtual methods
.method public onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V
    .locals 0

    .line 1269
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnHistogramChangedCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V

    return-void
.end method
