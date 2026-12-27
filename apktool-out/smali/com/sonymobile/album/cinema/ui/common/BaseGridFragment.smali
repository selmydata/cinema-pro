.class public Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;
.super Landroidx/fragment/app/Fragment;
.source "BaseGridFragment.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;
.implements Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<A:",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        ">",
        "Landroidx/fragment/app/Fragment;",
        "Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;",
        "Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;"
    }
.end annotation


# static fields
.field private static final CACHE_TAG:Ljava/lang/String; = "com.sonymobile.album.cinema.ui.common.BaseGridFragment:cache"

.field private static final GRID_COLUMNS:I = 0x2

.field private static final LOADER_CAPACITY_FACTOR:I = 0xf

.field private static final LOADER_PARALLEL:I = 0x5

.field private static final LOADING_PROGRESS_TAG:Ljava/lang/String; = "progress"

.field public static final REQUEST_MEMORY_ERROR:Ljava/lang/String; = "REQUEST_MEMORY_ERROR"

.field protected static final THREAD_NAME:Ljava/lang/String; = "ActionTask"


# instance fields
.field protected mActionExecutor:Ljava/util/concurrent/ExecutorService;

.field private mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TA;"
        }
    .end annotation
.end field

.field private final mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

.field private mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

.field private mDatabaseCopyResultListener:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;

.field private mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

.field protected mEmptyView:Landroid/view/View;

.field private final mItemClickHelper:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

.field private mLazyLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 76
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;-><init>(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mItemClickHelper:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    .line 84
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;-><init>(Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mDatabaseCopyResultListener:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;

    .line 276
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$2;-><init>(Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    return-void
.end method


# virtual methods
.method public getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TA;"
        }
    .end annotation

    .line 226
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    return-object p0
.end method

.method public getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;
    .locals 0

    .line 201
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    check-cast p0, Landroidx/appcompat/app/AppCompatActivity;

    return-object p0
.end method

.method public getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 0

    .line 234
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-object p0
.end method

.method public getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;
    .locals 0

    .line 205
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    return-object p0
.end method

.method public getGridColumns(Landroid/content/Context;)I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method protected getLayoutId()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getLazyLoader()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;
    .locals 0

    .line 230
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mLazyLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    return-object p0
.end method

.method protected hideLoadingProgress()V
    .locals 1

    .line 323
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 324
    const-string v0, "progress"

    .line 325
    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/dialog/LoadingProgressFragment;

    if-eqz p0, :cond_0

    .line 327
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/LoadingProgressFragment;->dismiss()V

    :cond_0
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 150
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 152
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->from(Landroidx/fragment/app/FragmentManager;)Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    .line 153
    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->setOnDialogResultListener(Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 105
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 108
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getGridColumns(Landroid/content/Context;)I

    move-result p1

    mul-int/lit8 p1, p1, 0xf

    const/4 v0, 0x5

    .line 107
    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Factory;->newLoaderManager(II)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mLazyLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 109
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.ui.common.BaseGridFragment:cache"

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->getInstance(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    .line 110
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mDatabaseCopyResultListener:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;->registerListener(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 117
    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez p3, :cond_0

    .line 119
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "ActionTask"

    invoke-static {p3, v0}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object p3

    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    .line 121
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getLayoutId()I

    move-result p0

    const/4 p3, 0x0

    invoke-virtual {p1, p0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public onDestroy()V
    .locals 1

    .line 190
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mLazyLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->shutdown()V

    .line 192
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_0

    .line 193
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->clear()V

    .line 196
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mDatabaseCopyResultListener:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier;->unregisterListener(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;)V

    .line 197
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    return-void
.end method

.method public onDestroyView()V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 175
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mItemClickHelper:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->detachFromRecyclerView()V

    .line 176
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 177
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mEmptyView:Landroid/view/View;

    .line 179
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_0

    .line 180
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 181
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    .line 184
    :cond_0
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    return-void
.end method

.method public onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onItemClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onItemLongClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onItemTouch(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onStart()V
    .locals 0

    .line 158
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    .line 160
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mLazyLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->resume()V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mLazyLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->pause()V

    .line 168
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 3

    .line 130
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x102000a

    .line 131
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 132
    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    .line 133
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getGridColumns(Landroid/content/Context;)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    .line 132
    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 134
    new-instance p2, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 135
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getGridColumns(Landroid/content/Context;)I

    move-result v1

    invoke-direct {p2, v0, v1}, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;-><init>(Landroid/content/Context;I)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 136
    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/view/Dimensions;->dp(F)I

    move-result v0

    .line 137
    invoke-virtual {p2, v0}, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->setFirstColumnOffset(I)V

    .line 138
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p2}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 139
    new-instance p2, Landroidx/recyclerview/widget/DefaultItemAnimator;

    invoke-direct {p2}, Landroidx/recyclerview/widget/DefaultItemAnimator;-><init>()V

    const/4 v0, 0x0

    .line 140
    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/DefaultItemAnimator;->setSupportsChangeAnimations(Z)V

    .line 141
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p2}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    const p2, 0x1020004

    .line 142
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mEmptyView:Landroid/view/View;

    .line 144
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 145
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mItemClickHelper:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TA;)V"
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    if-eqz v0, :cond_0

    .line 214
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V

    .line 216
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    if-eqz p1, :cond_1

    .line 218
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V

    .line 220
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_2

    .line 221
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    :cond_2
    return-void
.end method

.method protected setEmptyViewVisibility()V
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    if-lez v0, :cond_0

    const/16 v0, 0x8

    .line 264
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 266
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility(I)V

    :goto_0
    return-void
.end method

.method protected setEmptyViewVisibility(I)V
    .locals 0

    .line 271
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->mEmptyView:Landroid/view/View;

    if-eqz p0, :cond_0

    .line 272
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method protected showLoadingProgress(Z)V
    .locals 1

    .line 307
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->isResumed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 312
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->hideLoadingProgress()V

    .line 314
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 315
    invoke-static {}, Lcom/sonymobile/album/cinema/common/dialog/LoadingProgressFragment;->newInstance()Lcom/sonymobile/album/cinema/common/dialog/LoadingProgressFragment;

    move-result-object v0

    .line 316
    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/common/dialog/LoadingProgressFragment;->setCancelable(Z)V

    .line 317
    const-string p1, "progress"

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/LoadingProgressFragment;->showNow(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
