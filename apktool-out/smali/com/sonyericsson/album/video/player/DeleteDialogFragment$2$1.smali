.class Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;
.super Ljava/lang/Object;
.source "DeleteDialogFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;->this$1:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 69
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;->this$1:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;

    iget-object v0, v0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogFragment;

    .line 70
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "args_content_uri"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    if-nez v0, :cond_0

    return-void

    .line 79
    :cond_0
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;->this$1:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;

    iget-object v1, v1, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;->val$activity:Landroid/app/Activity;

    const/4 v2, 0x0

    .line 80
    invoke-static {v1, v2, v0}, Lcom/sonyericsson/album/video/common/DeleteUtils;->deleteItem(Landroid/content/Context;Lcom/sonyericsson/album/video/common/DeleteUtils$OnDeletedListener;Landroid/net/Uri;)Z

    move-result v0

    .line 82
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;->this$1:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;

    iget-object v1, v1, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;->val$activity:Landroid/app/Activity;

    new-instance v2, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1$1;

    invoke-direct {v2, p0, v0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1$1;-><init>(Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;Z)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
