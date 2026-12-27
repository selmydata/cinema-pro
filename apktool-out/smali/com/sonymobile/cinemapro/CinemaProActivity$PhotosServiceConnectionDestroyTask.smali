.class final Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PhotosServiceConnectionDestroyTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 1290
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1293
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmBackgroundWorkLock(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1294
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$PhotosServiceConnectionDestroyTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fputmPhotosServiceConnection(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonyericsson/cameracommon/systemmonitor/PhotosServiceConnection;)V

    .line 1295
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
