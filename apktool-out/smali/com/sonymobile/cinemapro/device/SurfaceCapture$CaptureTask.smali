.class Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;
.super Ljava/lang/Object;
.source "SurfaceCapture.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/SurfaceCapture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CaptureTask"
.end annotation


# instance fields
.field private mCallback:Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;

.field private mCopiedBitmap:Landroid/graphics/Bitmap;

.field private mSensorOrientation:I

.field private mSurface:Landroid/view/Surface;

.field private mSurfaceRect:Landroid/graphics/Rect;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/SurfaceCapture;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/device/SurfaceCapture;ILandroid/view/Surface;Landroid/graphics/Rect;Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->this$0:Lcom/sonymobile/cinemapro/device/SurfaceCapture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput p2, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mSensorOrientation:I

    .line 76
    iput-object p3, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mSurface:Landroid/view/Surface;

    .line 77
    iput-object p4, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mSurfaceRect:Landroid/graphics/Rect;

    .line 78
    iput-object p5, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mCallback:Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/device/SurfaceCapture;ILandroid/view/Surface;Landroid/graphics/Rect;Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;-><init>(Lcom/sonymobile/cinemapro/device/SurfaceCapture;ILandroid/view/Surface;Landroid/graphics/Rect;Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;)V

    return-void
.end method


# virtual methods
.method public onPixelCopyFinished(I)V
    .locals 7

    .line 113
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mCallback:Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    .line 118
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mCopiedBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    goto :goto_0

    .line 127
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error in PixelCopy: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    const/4 p1, 0x0

    goto :goto_1

    .line 119
    :cond_2
    :goto_0
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    const/4 p1, 0x2

    .line 120
    iget v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mSensorOrientation:I

    if-ne p1, v0, :cond_3

    const/high16 p1, -0x3d4c0000    # -90.0f

    .line 121
    invoke-virtual {v5, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 123
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mCopiedBitmap:Landroid/graphics/Bitmap;

    .line 124
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mCopiedBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 123
    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 131
    :goto_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mCallback:Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;->onPreviewThumbnailCreated(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public run()V
    .locals 3

    .line 88
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mSurfaceRect:Landroid/graphics/Rect;

    .line 89
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mSurfaceRect:Landroid/graphics/Rect;

    .line 90
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 88
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mCopiedBitmap:Landroid/graphics/Bitmap;

    .line 95
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mSurface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 103
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mSurface:Landroid/view/Surface;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mCopiedBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->this$0:Lcom/sonymobile/cinemapro/device/SurfaceCapture;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/device/SurfaceCapture;)Landroid/os/Handler;

    move-result-object v2

    invoke-static {v0, v1, p0, v2}, Landroid/view/PixelCopy;->request(Landroid/view/Surface;Landroid/graphics/Bitmap;Landroid/view/PixelCopy$OnPixelCopyFinishedListener;Landroid/os/Handler;)V

    return-void

    .line 96
    :cond_1
    :goto_0
    const-string v0, "PixelCopy source Surface is not valid"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 97
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;->mCallback:Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;

    if-eqz p0, :cond_2

    const/4 v0, 0x0

    .line 98
    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;->onPreviewThumbnailCreated(Landroid/graphics/Bitmap;)V

    :cond_2
    return-void
.end method
