.class public Lcom/sonyericsson/album/video/player/DeleteDialogCreator;
.super Ljava/lang/Object;
.source "DeleteDialogCreator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;
    }
.end annotation


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private final mContentUri:Landroid/net/Uri;

.field final mDeleteDialogFragmentListener:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;

.field private final mListener:Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListener(Lcom/sonyericsson/album/video/player/DeleteDialogCreator;)Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->mListener:Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;

    return-object p0
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;)V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$1;

    invoke-direct {v0, p0}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$1;-><init>(Lcom/sonyericsson/album/video/player/DeleteDialogCreator;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->mDeleteDialogFragmentListener:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 55
    invoke-virtual {p2}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p3, :cond_0

    .line 60
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->mActivity:Landroid/app/Activity;

    .line 61
    iput-object p3, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->mListener:Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;

    .line 62
    invoke-virtual {p2}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->mContentUri:Landroid/net/Uri;

    return-void

    .line 57
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Activity, uri and listener should not be null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private showDeleteDialog(Landroid/app/DialogFragment;Ljava/lang/String;)V
    .locals 2

    .line 73
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->mActivity:Landroid/app/Activity;

    new-instance v1, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$2;-><init>(Lcom/sonyericsson/album/video/player/DeleteDialogCreator;Landroid/app/DialogFragment;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method create()V
    .locals 2

    .line 66
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->mContentUri:Landroid/net/Uri;

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->mDeleteDialogFragmentListener:Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;

    .line 67
    invoke-static {v0, v1}, Lcom/sonyericsson/album/video/player/DeleteDialogFragment;->newInstance(Landroid/net/Uri;Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;)Landroid/app/DialogFragment;

    move-result-object v0

    .line 68
    const-string v1, "DeleteDialogFragment"

    invoke-direct {p0, v0, v1}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->showDeleteDialog(Landroid/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method
