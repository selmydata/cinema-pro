.class Lcom/sonymobile/album/cinema/service/VideoCombineService$2;
.super Ljava/lang/Object;
.source "VideoCombineService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/service/VideoCombineService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

.field final synthetic val$command:Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;

.field final synthetic val$content:Landroid/app/PendingIntent;

.field final synthetic val$format:Landroid/os/Bundle;

.field final synthetic val$inputUriList:Ljava/util/ArrayList;

.field final synthetic val$outputUri:Landroid/net/Uri;

.field final synthetic val$storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/service/VideoCombineService;Landroid/app/PendingIntent;Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 204
    iput-object p1, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$content:Landroid/app/PendingIntent;

    iput-object p3, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$tag:Ljava/lang/String;

    iput-object p4, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$format:Landroid/os/Bundle;

    iput-object p5, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$outputUri:Landroid/net/Uri;

    iput-object p6, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$inputUriList:Ljava/util/ArrayList;

    iput-object p7, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object p8, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$command:Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 207
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$content:Landroid/app/PendingIntent;

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$mstartForeground(Lcom/sonymobile/album/cinema/service/VideoCombineService;Landroid/app/PendingIntent;)V

    .line 208
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmCancelled(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 209
    iget-object v2, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$tag:Ljava/lang/String;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$format:Landroid/os/Bundle;

    iget-object v5, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$outputUri:Landroid/net/Uri;

    iget-object v6, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$inputUriList:Ljava/util/ArrayList;

    iget-object v7, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$content:Landroid/app/PendingIntent;

    iget-object v8, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$storageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static/range {v2 .. v8}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$mdoCombineVideos(Lcom/sonymobile/album/cinema/service/VideoCombineService;Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 211
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmCancelled(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 212
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->stopForeground(I)V

    .line 213
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmTaskTags(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$tag:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 214
    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;->val$command:Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;->done()V

    return-void
.end method
