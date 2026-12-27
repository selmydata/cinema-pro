.class Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;
.super Ljava/lang/Object;
.source "ProjectFragment.java"

# interfaces
.implements Landroidx/loader/app/LoaderManager$LoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
        "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    .line 442
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateLoader(ILandroid/os/Bundle;)Landroidx/loader/content/Loader;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroidx/loader/content/Loader<",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ">;"
        }
    .end annotation

    const/16 p2, 0x66

    if-ne p1, p2, :cond_0

    .line 449
    new-instance p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProjectName(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, v0, p0}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    return-object p1

    .line 451
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public onLoadFinished(Landroidx/loader/content/Loader;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ">;",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ")V"
        }
    .end annotation

    .line 458
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fputmScreenGrabItem(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    .line 460
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmIsRenaming(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 461
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$misDataNotFound(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 462
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void

    .line 466
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mupdateTitle(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 467
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$msyncAdapter(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 442
    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->onLoadFinished(Landroidx/loader/content/Loader;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    return-void
.end method

.method public onLoaderReset(Landroidx/loader/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ">;)V"
        }
    .end annotation

    .line 473
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->setScreenGrabItem(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    return-void
.end method
