.class Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;
.super Ljava/lang/Object;
.source "PlayerFragment.java"

# interfaces
.implements Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/album/video/player/PlayerFragment$5;->onDeleteSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonyericsson/album/video/player/PlayerFragment$5;

.field final synthetic val$relativePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/PlayerFragment$5;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 437
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;->this$1:Lcom/sonyericsson/album/video/player/PlayerFragment$5;

    iput-object p2, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;->val$relativePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 1

    .line 447
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;->val$relativePath:Ljava/lang/String;

    invoke-static {v0}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->trackDeleteEventIfNeeded(Ljava/lang/String;)Z

    .line 448
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;->this$1:Lcom/sonyericsson/album/video/player/PlayerFragment$5;

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mfinishMe(Lcom/sonyericsson/album/video/player/PlayerFragment;)V

    return-void
.end method

.method public onShowDialog(Landroid/app/DialogFragment;Ljava/lang/String;)V
    .locals 2

    .line 440
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;->this$1:Lcom/sonyericsson/album/video/player/PlayerFragment$5;

    iget-object v0, v0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmErrorDialogController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerErrorDialogController;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;->this$1:Lcom/sonyericsson/album/video/player/PlayerFragment$5;

    iget-object v1, v1, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    .line 441
    invoke-virtual {v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;->this$1:Lcom/sonyericsson/album/video/player/PlayerFragment$5;

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmIsSavedInstanceStateCalled(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result p0

    invoke-virtual {v0, v1, p1, p2, p0}, Lcom/sonyericsson/album/video/player/PlayerErrorDialogController;->showErrorDialogIfPossible(Landroid/app/FragmentManager;Landroid/app/DialogFragment;Ljava/lang/String;Z)V

    return-void
.end method
