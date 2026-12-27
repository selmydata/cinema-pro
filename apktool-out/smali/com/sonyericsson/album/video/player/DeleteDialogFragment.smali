.class public Lcom/sonyericsson/album/video/player/DeleteDialogFragment;
.super Landroid/app/DialogFragment;
.source "DeleteDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;
    }
.end annotation


# static fields
.field public static final FRAGMENT_TAG:Ljava/lang/String; = "DeleteDialogFragment"

.field private static final KEY_CONTENT_URI:Ljava/lang/String; = "args_content_uri"

.field private static final KEY_URI:Ljava/lang/String; = "args_uri"


# instance fields
.field private mListener:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListener(Lcom/sonyericsson/album/video/player/DeleteDialogFragment;)Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->mListener:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    return-void
.end method

.method public static newInstance(Landroid/net/Uri;Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;)Landroid/app/DialogFragment;
    .locals 2

    .line 45
    new-instance v0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;

    invoke-direct {v0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;-><init>()V

    .line 46
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->setListener(Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;)V

    .line 47
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 48
    const-string v1, "args_content_uri"

    invoke-virtual {p1, v1, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 49
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 4

    .line 55
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->getActivity()Landroid/app/Activity;

    move-result-object p1

    .line 57
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 58
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    sget v2, Lcom/sonyericsson/album/video/R$string;->mv_dialog_body_delete_video_txt:I

    .line 59
    invoke-virtual {p1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    sget v2, Lcom/sonyericsson/album/video/R$string;->delete:I

    new-instance v3, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;

    invoke-direct {v3, p0, p1}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$2;-><init>(Lcom/sonyericsson/album/video/player/DeleteDialogFragment;Landroid/app/Activity;)V

    .line 60
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    sget v1, Lcom/sonyericsson/album/video/R$string;->option_cancel:I

    new-instance v2, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$1;

    invoke-direct {v2, p0}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment$1;-><init>(Lcom/sonyericsson/album/video/player/DeleteDialogFragment;)V

    .line 105
    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 112
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    return-object p0
.end method

.method setListener(Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->mListener:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;

    return-void
.end method
