.class Lcom/sonymobile/album/cinema/ui/common/BaseActivity$1;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/common/BaseActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/common/BaseActivity;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMounted()V
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseActivity;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onStorageMounted()V

    return-void
.end method

.method public onUnmounted()V
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseActivity;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onStorageUnmounted()V

    return-void
.end method
