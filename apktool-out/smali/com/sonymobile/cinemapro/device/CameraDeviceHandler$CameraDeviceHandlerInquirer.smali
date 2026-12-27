.class public Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CameraDeviceHandlerInquirer"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V
    .locals 0

    .line 3103
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;
    .locals 0

    .line 3113
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCaptureRequestHolder(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object p0

    return-object p0
.end method

.method public getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;
    .locals 0

    .line 3105
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$mgetParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    return-object p0
.end method

.method public isIgnoreCameraError()Z
    .locals 0

    .line 3109
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmActivityIsInForeground(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Z

    move-result p0

    return p0
.end method
