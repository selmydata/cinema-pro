.class Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$1;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/utility/Accessor;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->prepareRecording(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/sonymobile/cinemapro/recorder/utility/Accessor<",
        "Lcom/sonymobile/cinemapro/device/CameraActionSound;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V
    .locals 0

    .line 957
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$1;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Lcom/sonymobile/cinemapro/device/CameraActionSound;
    .locals 0

    .line 959
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$1;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCameraActionSound(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraActionSound;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 957
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$1;->get()Lcom/sonymobile/cinemapro/device/CameraActionSound;

    move-result-object p0

    return-object p0
.end method
