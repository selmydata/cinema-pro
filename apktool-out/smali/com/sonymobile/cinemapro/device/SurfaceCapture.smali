.class Lcom/sonymobile/cinemapro/device/SurfaceCapture;
.super Ljava/lang/Object;
.source "SurfaceCapture.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;,
        Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;
    }
.end annotation


# static fields
.field private static final WORKER_THREAD_NAME:Ljava/lang/String; = "SurfaceCapture"

.field private static final WORKER_THREAD_PRIORITY:I = 0xa


# instance fields
.field private mHandler:Landroid/os/Handler;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private mSurface:Landroid/view/Surface;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/device/SurfaceCapture;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method createThumbnail(ILandroid/graphics/Rect;Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;)V
    .locals 9

    .line 57
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mHandler:Landroid/os/Handler;

    new-instance v8, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mSurface:Landroid/view/Surface;

    const/4 v7, 0x0

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask;-><init>(Lcom/sonymobile/cinemapro/device/SurfaceCapture;ILandroid/view/Surface;Landroid/graphics/Rect;Lcom/sonymobile/cinemapro/device/SurfaceCapture$ResultCallback;Lcom/sonymobile/cinemapro/device/SurfaceCapture$CaptureTask-IA;)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method initialize()V
    .locals 3

    .line 36
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mHandlerThread:Landroid/os/HandlerThread;

    if-nez v0, :cond_0

    .line 37
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SurfaceCapture"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mHandlerThread:Landroid/os/HandlerThread;

    .line 38
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mHandler:Landroid/os/Handler;

    :cond_0
    return-void
.end method

.method release()V
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mHandlerThread:Landroid/os/HandlerThread;

    if-eqz v0, :cond_0

    .line 45
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mHandlerThread:Landroid/os/HandlerThread;

    .line 47
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mHandler:Landroid/os/Handler;

    :cond_0
    return-void
.end method

.method setSurface(Landroid/view/Surface;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/SurfaceCapture;->mSurface:Landroid/view/Surface;

    return-void
.end method
