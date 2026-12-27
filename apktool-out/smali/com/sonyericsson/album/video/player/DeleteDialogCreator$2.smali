.class Lcom/sonyericsson/album/video/player/DeleteDialogCreator$2;
.super Ljava/lang/Object;
.source "DeleteDialogCreator.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->showDeleteDialog(Landroid/app/DialogFragment;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/album/video/player/DeleteDialogCreator;

.field final synthetic val$fragment:Landroid/app/DialogFragment;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/DeleteDialogCreator;Landroid/app/DialogFragment;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 73
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$2;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogCreator;

    iput-object p2, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$2;->val$fragment:Landroid/app/DialogFragment;

    iput-object p3, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$2;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$2;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogCreator;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->-$$Nest$fgetmListener(Lcom/sonyericsson/album/video/player/DeleteDialogCreator;)Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$2;->val$fragment:Landroid/app/DialogFragment;

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$2;->val$tag:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;->onShowDialog(Landroid/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method
