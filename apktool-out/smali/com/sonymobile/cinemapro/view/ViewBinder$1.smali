.class Lcom/sonymobile/cinemapro/view/ViewBinder$1;
.super Landroid/os/Handler;
.source "ViewBinder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;-><init>(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Landroid/os/Looper;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$1;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 133
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 135
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 136
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 137
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$1;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_FULL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_0

    .line 138
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, v0, :cond_1

    .line 139
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$1;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_FULL_SD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
