.class Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1$1;
.super Ljava/lang/Object;
.source "DeleteDialogFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;

.field final synthetic val$success:Z


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1$1;->this$2:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;

    iput-boolean p2, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1$1;->val$success:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 85
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1$1;->val$success:Z

    if-nez v0, :cond_0

    .line 86
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1$1;->this$2:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;

    iget-object v0, v0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;->this$1:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;

    iget-object v0, v0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;->val$activity:Landroid/app/Activity;

    sget v1, Lcom/sonyericsson/album/video/R$string;->delete_failed_one:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 89
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1$1;->this$2:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;

    iget-object v0, v0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;->this$1:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;

    iget-object v0, v0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->-$$Nest$fgetmListener(Lcom/sonyericsson/album/video/player/DeleteDialogFragment;)Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 96
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1$1;->this$2:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;->this$1:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->-$$Nest$fgetmListener(Lcom/sonyericsson/album/video/player/DeleteDialogFragment;)Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;->onFinish()V

    :cond_1
    return-void
.end method
