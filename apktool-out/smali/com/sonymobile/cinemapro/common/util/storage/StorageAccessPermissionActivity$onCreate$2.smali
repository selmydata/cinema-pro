.class public final Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$onCreate$2;
.super Ljava/lang/Object;
.source "StorageAccessPermissionActivity.kt"

# interfaces
.implements Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016\u00a8\u0006\u0005"
    }
    d2 = {
        "com/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$onCreate$2",
        "Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver$Listener;",
        "onMounted",
        "",
        "onUnmounted",
        "common_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$onCreate$2;->this$0:Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMounted()V
    .locals 0

    return-void
.end method

.method public onUnmounted()V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$onCreate$2;->this$0:Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->access$dismissDialog(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;)V

    .line 66
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$onCreate$2;->this$0:Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->access$finish(Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;I)V

    return-void
.end method
