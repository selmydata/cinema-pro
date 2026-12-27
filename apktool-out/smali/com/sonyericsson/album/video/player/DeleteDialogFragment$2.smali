.class Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;
.super Ljava/lang/Object;
.source "DeleteDialogFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/album/video/player/DeleteDialogFragment;

.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/DeleteDialogFragment;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogFragment;

    iput-object p2, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 64
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    .line 65
    new-instance p2, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;

    invoke-direct {p2, p0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2$1;-><init>(Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 102
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method
