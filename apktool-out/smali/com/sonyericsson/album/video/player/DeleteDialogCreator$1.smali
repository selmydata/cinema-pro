.class Lcom/sonyericsson/album/video/player/DeleteDialogCreator$1;
.super Ljava/lang/Object;
.source "DeleteDialogCreator.java"

# interfaces
.implements Lcom/sonyericsson/album/video/player/DeleteDialogFragment$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/album/video/player/DeleteDialogCreator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/album/video/player/DeleteDialogCreator;


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/DeleteDialogCreator;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$1;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogCreator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$1;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogCreator;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->-$$Nest$fgetmListener(Lcom/sonyericsson/album/video/player/DeleteDialogCreator;)Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 31
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$1;->this$0:Lcom/sonyericsson/album/video/player/DeleteDialogCreator;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->-$$Nest$fgetmListener(Lcom/sonyericsson/album/video/player/DeleteDialogCreator;)Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;->onFinish()V

    :cond_0
    return-void
.end method
