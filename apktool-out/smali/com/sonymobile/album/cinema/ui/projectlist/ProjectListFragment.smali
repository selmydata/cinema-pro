.class public Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;
.super Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;
.source "ProjectListFragment.java"

# interfaces
.implements Landroidx/loader/app/LoaderManager$LoaderCallbacks;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment<",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;",
        ">;",
        "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
        ">;>;",
        "Landroid/view/View$OnClickListener;"
    }
.end annotation


# static fields
.field private static final LOADER:I = 0x65


# instance fields
.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;-><init>()V

    .line 38
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method


# virtual methods
.method public getGridColumns(Landroid/content/Context;)I
    .locals 0

    .line 42
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$integer;->cine_arch_column_num_project_list:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method protected getLayoutId()I
    .locals 0

    .line 54
    sget p0, Lcom/sonymobile/album/cinema/R$layout;->fragment_project_list:I

    return p0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 123
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    .line 124
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-eqz p0, :cond_0

    .line 125
    sget v0, Lcom/sonymobile/album/cinema/R$id;->btn_launcher:I

    if-ne p1, v0, :cond_0

    .line 126
    check-cast p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;->startCinemaProActivity()V

    .line 127
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CAMERA:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;->to(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEvent;->send()V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 47
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onCreate(Landroid/os/Bundle;)V

    .line 49
    new-instance p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getLazyLoader()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p1, v0, v1, v2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method public onCreateLoader(ILandroid/os/Bundle;)Landroidx/loader/content/Loader;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroidx/loader/content/Loader<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
            ">;>;"
        }
    .end annotation

    const/16 p2, 0x65

    if-ne p1, p2, :cond_0

    .line 83
    new-instance p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p1, p2, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemLoader;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-object p1

    .line 85
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public onItemClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 1

    .line 105
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    const/4 p3, -0x1

    if-gt p1, p3, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    .line 110
    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->projectDirectoryName:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 112
    new-instance p2, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    const-class v0, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;

    invoke-direct {p2, p3, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 113
    const-string p3, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 114
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->startActivity(Landroid/content/Intent;)V

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 32
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->onLoadFinished(Landroidx/loader/content/Loader;Ljava/util/Map;)V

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
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
            ">;)V"
        }
    .end annotation

    .line 92
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->syncTo(Ljava/util/Map;)V

    .line 93
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->hideLoadingProgress()V

    .line 95
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->get(Ljava/lang/Object;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;

    move-result-object p0

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;->onContentShown(Ljava/lang/Integer;)V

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
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
            ">;>;)V"
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->clear()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 73
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onPause()V

    .line 75
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->doPause()V

    .line 76
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->hideLoadingProgress()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 66
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onResume()V

    .line 68
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->reloadListItems()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 59
    invoke-super {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 61
    sget p2, Lcom/sonymobile/album/cinema/R$id;->btn_launcher:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public reloadListItems()V
    .locals 4

    const/16 v0, 0x8

    .line 149
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->setEmptyViewVisibility(I)V

    .line 150
    new-instance v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getLazyLoader()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {v0, v1, v2, v3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 151
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/16 v2, 0x65

    invoke-virtual {v0, v2, v1, p0}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    const/4 v0, 0x1

    .line 152
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->showLoadingProgress(Z)V

    return-void
.end method

.method protected setEmptyViewVisibility()V
    .locals 4

    .line 133
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility()V

    .line 134
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mEmptyView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    .line 138
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 139
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mEmptyView:Landroid/view/View;

    sget v3, Lcom/sonymobile/album/cinema/R$id;->no_sd_card:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 140
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mEmptyView:Landroid/view/View;

    sget v0, Lcom/sonymobile/album/cinema/R$id;->no_contents:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 142
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mEmptyView:Landroid/view/View;

    sget v3, Lcom/sonymobile/album/cinema/R$id;->no_sd_card:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 143
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mEmptyView:Landroid/view/View;

    sget v0, Lcom/sonymobile/album/cinema/R$id;->no_contents:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method
