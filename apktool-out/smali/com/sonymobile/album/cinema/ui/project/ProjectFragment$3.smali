.class Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;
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
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    .line 401
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateLoader(ILandroid/os/Bundle;)Landroidx/loader/content/Loader;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroidx/loader/content/Loader<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;>;"
        }
    .end annotation

    const/16 p2, 0x65

    if-ne p1, p2, :cond_0

    .line 408
    new-instance p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProjectName(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, v0, v1, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    return-object p1

    .line 411
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 401
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->onLoadFinished(Landroidx/loader/content/Loader;Ljava/util/Map;)V

    return-void
.end method

.method public onLoadFinished(Landroidx/loader/content/Loader;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;)V"
        }
    .end annotation

    .line 419
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fputmClipItems(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Ljava/util/Map;)V

    .line 421
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmIsRenaming(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 422
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$misDataNotFound(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 423
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void

    .line 427
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->get(Ljava/lang/Object;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmClipItems(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;->onContentShown(Ljava/lang/Integer;)V

    .line 429
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mupdateTitle(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 430
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$msyncAdapter(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    :cond_1
    return-void
.end method

.method public onLoaderReset(Landroidx/loader/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;>;)V"
        }
    .end annotation

    .line 437
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->clear()V

    return-void
.end method
