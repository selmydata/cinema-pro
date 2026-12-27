.class public Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;
.super Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;
.source "ProjectPickerFragment.java"

# interfaces
.implements Landroidx/loader/app/LoaderManager$LoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment<",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;",
        ">;",
        "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
        ">;>;"
    }
.end annotation


# static fields
.field private static final DEFAULT_PROJECT_NAME_TIME_FORMAT:Ljava/lang/String; = "yyyy-MM-dd_HH-mm-ss"

.field private static final LOADER:I = 0x65

.field private static final REQUEST_INPUT_PROJECT_NAME:Ljava/lang/String; = "REQUEST_INPUT_PROJECT_NAME"


# instance fields
.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;-><init>()V

    .line 42
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method private finish(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 2

    .line 183
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 184
    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 185
    const-string p1, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 186
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 p2, -0x1

    invoke-virtual {p1, p2, v0}, Landroidx/fragment/app/FragmentActivity;->setResult(ILandroid/content/Intent;)V

    .line 187
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void
.end method

.method private getDefaultCreateProjectName()Ljava/lang/String;
    .locals 1

    .line 175
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object p0

    .line 176
    const-string v0, "yyyy-MM-dd_HH-mm-ss"

    .line 177
    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    .line 179
    invoke-virtual {v0, p0}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private showProjectCreateDialog()V
    .locals 3

    .line 167
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v0

    .line 168
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getDefaultCreateProjectName()Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, v2, p0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newProjectCreateDialog(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    move-result-object p0

    const-string v1, "REQUEST_INPUT_PROJECT_NAME"

    .line 167
    invoke-virtual {v0, p0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getGridColumns(Landroid/content/Context;)I
    .locals 0

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$integer;->cine_arch_column_num_project_list:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method protected getLayoutId()I
    .locals 0

    .line 58
    sget p0, Lcom/sonymobile/album/cinema/R$layout;->fragment_project_picker:I

    return p0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 51
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onCreate(Landroid/os/Bundle;)V

    .line 53
    new-instance p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getLazyLoader()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p1, v0, v1, v2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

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
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
            ">;>;"
        }
    .end annotation

    const/16 p2, 0x65

    if-ne p1, p2, :cond_0

    .line 81
    new-instance p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p1, p2, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-object p1

    .line 83
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 1

    .line 106
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "REQUEST_INPUT_PROJECT_NAME"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 118
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    if-eqz p3, :cond_1

    .line 111
    sget-object p1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_RESULT:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 112
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->finish(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onItemClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 0

    .line 125
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 128
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    .line 130
    iget-boolean p2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->isNewProjectPickerItem:Z

    if-eqz p2, :cond_1

    .line 131
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->showProjectCreateDialog()V

    goto :goto_0

    .line 133
    :cond_1
    iget-object p2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->projectDirectoryName:Ljava/lang/String;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->projectVolumeName:Ljava/lang/String;

    .line 134
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getStorageTypeFromVolumeName(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    .line 133
    invoke-direct {p0, p2, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->finish(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 33
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->onLoadFinished(Landroidx/loader/content/Loader;Ljava/util/Map;)V

    return-void
.end method

.method public onLoadFinished(Landroidx/loader/content/Loader;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
            ">;)V"
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->syncTo(Ljava/util/Map;)V

    .line 91
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    .line 92
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getGridColumns(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getItemCount()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    .line 91
    invoke-virtual {p1, v1, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->notifyItemRangeChanged(II)V

    .line 93
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->hideLoadingProgress()V

    .line 95
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->get(Ljava/lang/Object;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;

    move-result-object p0

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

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
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
            ">;>;)V"
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->clear()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 70
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onPause()V

    .line 72
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->doPause()V

    .line 73
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->hideLoadingProgress()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 63
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onResume()V

    .line 65
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->reloadListItems()V

    return-void
.end method

.method public reloadListItems()V
    .locals 4

    const/16 v0, 0x8

    .line 156
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->setEmptyViewVisibility(I)V

    .line 157
    new-instance v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getLazyLoader()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {v0, v1, v2, v3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 158
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/16 v2, 0x65

    invoke-virtual {v0, v2, v1, p0}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    const/4 v0, 0x1

    .line 159
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->showLoadingProgress(Z)V

    return-void
.end method

.method protected setEmptyViewVisibility()V
    .locals 2

    .line 142
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility()V

    .line 143
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mEmptyView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    .line 147
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 148
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mEmptyView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 150
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mEmptyView:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method
