.class public Lcom/sonyericsson/cameracommon/storage/PhotoSavingRequest;
.super Lcom/sonyericsson/cameracommon/storage/SavingRequest;
.source "PhotoSavingRequest.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "PhotoSavingRequest"


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/sonyericsson/cameracommon/storage/SavingRequest;-><init>(Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;)V

    .line 35
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    const-string p1, "PhotoSavingRequest: at created."

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 36
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/storage/PhotoSavingRequest;->log()V

    return-void
.end method


# virtual methods
.method getCalculatedFileSize()I
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/sonyericsson/cameracommon/storage/PhotoSavingRequest;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p0

    return p0
.end method

.method getImageData()Landroid/graphics/Bitmap;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/sonyericsson/cameracommon/storage/PhotoSavingRequest;->mBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method hasImageSource()Z
    .locals 0

    .line 48
    iget-object p0, p0, Lcom/sonyericsson/cameracommon/storage/PhotoSavingRequest;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method setImageData(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/sonyericsson/cameracommon/storage/PhotoSavingRequest;->mBitmap:Landroid/graphics/Bitmap;

    return-void
.end method
