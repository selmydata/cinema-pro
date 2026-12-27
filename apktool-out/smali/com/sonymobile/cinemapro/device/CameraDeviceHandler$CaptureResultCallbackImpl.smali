.class Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CaptureResultCallbackImpl;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CaptureResultCallbackImpl"
.end annotation


# instance fields
.field private mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

.field private mHolder:Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V
    .locals 1

    .line 3216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3213
    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CaptureResultCallbackImpl;->mHolder:Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;

    .line 3217
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CaptureResultCallbackImpl;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    .line 3218
    invoke-virtual {v0, p2}, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->copy(Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V

    return-void
.end method


# virtual methods
.method public onPreviewThumbnailCreated(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 3223
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CaptureResultCallbackImpl;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    if-eqz v0, :cond_0

    .line 3224
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CaptureResultCallbackImpl;->mHolder:Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;

    invoke-static {v0, p1, p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$monPreviewThumbnailCreated(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V

    :cond_0
    return-void
.end method
