.class public Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;
.super Ljava/lang/Object;
.source "CaptureSavingRequestHolder.java"


# instance fields
.field private mCallback:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;

.field private mCommon:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->mCommon:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    .line 36
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->mCallback:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;

    return-void
.end method


# virtual methods
.method copy(Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V
    .locals 1

    .line 48
    iget-object v0, p1, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->mCommon:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->mCommon:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    .line 49
    iget-object p1, p1, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->mCallback:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->mCallback:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;

    return-void
.end method

.method public getCaptureCallback()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->mCallback:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;

    return-object p0
.end method

.method public getTakenStatusCommon()Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->mCommon:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    return-object p0
.end method
