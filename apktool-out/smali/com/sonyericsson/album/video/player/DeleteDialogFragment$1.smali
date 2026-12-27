.class Lcom/sonyericsson/album/video/player/DeleteDialogFragment$1;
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


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/DeleteDialogFragment;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$1;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 108
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method
