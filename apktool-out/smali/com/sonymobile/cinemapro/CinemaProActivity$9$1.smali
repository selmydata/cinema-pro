.class Lcom/sonymobile/cinemapro/CinemaProActivity$9$1;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity$9;->onStorageReadyStateChanged(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyState;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$9;

.field final synthetic val$listener:Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity$9;Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 746
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$9$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$9;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$9$1;->val$listener:Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 749
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$9$1;->this$1:Lcom/sonymobile/cinemapro/CinemaProActivity$9;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity$9;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$9$1;->val$listener:Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;

    invoke-interface {v0, p0}, Lcom/sonyericsson/cameracommon/storage/Storage;->removeStorageReadyStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;)V

    return-void
.end method
