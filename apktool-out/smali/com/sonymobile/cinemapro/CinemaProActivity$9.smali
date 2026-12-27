.class Lcom/sonymobile/cinemapro/CinemaProActivity$9;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->setup()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 733
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$9;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStorageReadyStateChanged(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyState;)V
    .locals 0

    .line 739
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$9;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object p1

    invoke-interface {p1}, Lcom/sonyericsson/cameracommon/storage/Storage;->isStorageReadable()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 740
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_0

    .line 741
    const-string p1, "onStorageReadyStateChanged: Storage can be readable, Got to setupAll"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 746
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/sonymobile/cinemapro/CinemaProActivity$9$1;

    invoke-direct {p2, p0, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$9$1;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity$9;Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
