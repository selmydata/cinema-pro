.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapChangedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnProperExposureGapChangedCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 1283
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method


# virtual methods
.method public onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 0

    .line 1286
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnProperExposureGapChangedCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V

    return-void
.end method
