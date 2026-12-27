.class public Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;
.super Landroidx/fragment/app/Fragment;
.source "ScreenGrabPagerFragment.java"

# interfaces
.implements Landroidx/loader/app/LoaderManager$LoaderCallbacks;
.implements Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;
.implements Landroidx/appcompat/widget/ActionMenuView$OnMenuItemClickListener;
.implements Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/fragment/app/Fragment;",
        "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
        ">;>;",
        "Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;",
        "Landroidx/appcompat/widget/ActionMenuView$OnMenuItemClickListener;",
        "Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;"
    }
.end annotation


# static fields
.field private static final EXTRA_IS_SHOW_OTHER_CONTENT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.is_show_other_content"

.field private static final EXTRA_SCREEN_GRAB_DIR:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.screen_grab_dir"

.field private static final LOADER:I = 0x65

.field private static final REQUEST_CONFIRM_DELETE_ITEMS:Ljava/lang/String; = "REQUEST_CONFIRM_DELETE_ITEMS"

.field private static final REQUEST_VIEW_ITEM_DETAILS:Ljava/lang/String; = "REQUEST_VIEW_ITEM_DETAILS"

.field private static final THREAD_NAME:Ljava/lang/String; = "ActionTask"


# instance fields
.field private mActionExecutor:Ljava/util/concurrent/ExecutorService;

.field private mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

.field private final mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

.field private mContentUri:Landroid/net/Uri;

.field private mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

.field private mEmptyView:Landroid/view/View;

.field private mGrabUriList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private mIsOtherShowContent:Z

.field private final mItemClickHelper:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

.field private final mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

.field private mProjectName:Ljava/lang/String;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private mRotate:I

.field private mRotateActionTask:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

.field private final mRotateProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

.field private final mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method static bridge synthetic -$$Nest$fgetmItemSnapHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRotateActionTask(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotateActionTask:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmRotateActionTask(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotateActionTask:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetContentType(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContentType()Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minitRecyclerView(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->initRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetEmptyViewVisibility(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->setEmptyViewVisibility()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 83
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mGrabUriList:Ljava/util/List;

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mIsOtherShowContent:Z

    .line 132
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    new-instance v1, Landroidx/recyclerview/widget/PagerSnapHelper;

    invoke-direct {v1}, Landroidx/recyclerview/widget/PagerSnapHelper;-><init>()V

    invoke-direct {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;-><init>(Landroidx/recyclerview/widget/SnapHelper;Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    .line 134
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$1;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;-><init>(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemClickHelper:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    .line 164
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$2;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    .line 192
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$3;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    .line 218
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotateProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    return-void
.end method

.method private getContentType()Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;
    .locals 1

    .line 740
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 741
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;

    .line 742
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getContentType()Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private initRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 2

    .line 714
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 715
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 717
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 719
    new-instance p0, Landroidx/recyclerview/widget/DefaultItemAnimator;

    invoke-direct {p0}, Landroidx/recyclerview/widget/DefaultItemAnimator;-><init>()V

    .line 720
    invoke-virtual {p0, v1}, Landroidx/recyclerview/widget/DefaultItemAnimator;->setSupportsChangeAnimations(Z)V

    .line 721
    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    .line 723
    new-instance p0, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;-><init>()V

    .line 724
    invoke-virtual {p0, v1, v1}, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->setMaxRecycledViews(II)V

    .line 725
    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->setRecycledViewPool(Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;)V

    const/4 p0, 0x1

    .line 726
    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    return-void
.end method

.method public static newInstance(Ljava/lang/String;Landroid/net/Uri;Ljava/util/ArrayList;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            ")",
            "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;"
        }
    .end annotation

    .line 246
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 247
    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    const-string p0, "com.sonymobile.album.cinema.intent.extra.screen_grab_dir"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 249
    const-string p0, "play_list"

    invoke-virtual {v0, p0, p2}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 250
    const-string p0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    invoke-virtual {v0, p0, p3}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 251
    new-instance p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;-><init>()V

    .line 252
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private setAdapter(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;)V
    .locals 2

    .line 700
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    if-eqz v0, :cond_0

    .line 701
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V

    .line 703
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    if-eqz p1, :cond_1

    .line 705
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapterDataObserver:Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V

    .line 707
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_2

    .line 708
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 710
    :cond_2
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->setEmptyViewVisibility()V

    return-void
.end method

.method private setEmptyViewVisibility()V
    .locals 1

    .line 730
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 731
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->getItemCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 732
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mEmptyView:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 734
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mEmptyView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private startAddFavoriteAction()V
    .locals 5

    .line 628
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 630
    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    .line 631
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v0

    invoke-virtual {v4, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    filled-new-array {v0}, [Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    move-result-object v0

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v3, v0}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;-><init>(Landroid/content/Context;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    .line 632
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 635
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 637
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {p0, v1, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 639
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object v1

    .line 640
    invoke-virtual {v1, v0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object v0

    .line 641
    invoke-virtual {v0, p0, v4}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object p0

    .line 642
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->send()V

    :cond_0
    return-void
.end method

.method private startLatestShareAction()V
    .locals 8

    .line 612
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 616
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 618
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 620
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    .line 621
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->getLatestSendActionDestination(Landroid/content/Context;)Landroid/content/ComponentName;

    move-result-object v3

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    .line 622
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->uri:Landroid/net/Uri;

    const-string v5, "image/*"

    .line 620
    invoke-static/range {v2 .. v7}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startSendActivity(Landroid/content/Context;Landroid/content/ComponentName;Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    :cond_0
    return-void
.end method

.method private startRemoveFavoriteAction()V
    .locals 5

    .line 647
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 649
    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    .line 650
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v0

    invoke-virtual {v4, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    filled-new-array {v0}, [Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    move-result-object v0

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3, v0}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;-><init>(Landroid/content/Context;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    .line 651
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_0
    return-void
.end method

.method private startRotateAction(ILcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)V
    .locals 5

    .line 672
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotateActionTask:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    if-eqz v0, :cond_0

    return-void

    .line 676
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutFrozen(Z)V

    .line 678
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 679
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 680
    iput p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotate:I

    .line 681
    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$6;

    invoke-direct {v3, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$6;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    .line 691
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v0

    invoke-virtual {v4, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->uri:Landroid/net/Uri;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p1

    invoke-direct {v1, v2, v3, p1}, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;-><init>(Landroid/content/Context;Lcom/sonymobile/album/cinema/ui/action/RotateActionTask$Callback;Landroidx/core/util/Pair;)V

    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotateActionTask:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    .line 692
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotateProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    invoke-virtual {v1, p1}, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->registerProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V

    .line 693
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotateActionTask:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    invoke-interface {p1, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 694
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;->setDirection(Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddActionRotateEvent;->send()V

    :cond_1
    return-void
.end method

.method private startShareAction()V
    .locals 5

    .line 597
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 601
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 603
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class v4, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 605
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    .line 606
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->uri:Landroid/net/Uri;

    const-string v0, "image/*"

    .line 605
    invoke-static {v3, p0, v0, v1, v2}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startSendChooserActivity(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    :cond_0
    return-void
.end method

.method private startUseAsAction()V
    .locals 8

    .line 656
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 660
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 662
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 664
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 665
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_menu_use_as_txt:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    .line 666
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->uri:Landroid/net/Uri;

    const-string v5, "image/*"

    .line 664
    invoke-static/range {v2 .. v7}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startAttachDataChooserActivity(Landroid/content/Context;Ljava/lang/CharSequence;Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 323
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 325
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->from(Landroidx/fragment/app/FragmentManager;)Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    .line 326
    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->setOnDialogResultListener(Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 573
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p3, 0x3e8

    if-eq p1, p3, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_4

    .line 578
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    .line 579
    iget p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotate:I

    const/16 p3, 0x5a

    if-ne p2, p3, :cond_1

    .line 580
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->RIGHT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    goto :goto_0

    :cond_1
    const/16 p3, 0xb4

    if-ne p2, p3, :cond_2

    .line 582
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->UPSIDE_DOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    goto :goto_0

    :cond_2
    const/16 p3, 0x10e

    if-ne p2, p3, :cond_3

    .line 584
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->LEFT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    .line 586
    :cond_3
    :goto_0
    iget p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotate:I

    invoke-direct {p0, p2, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startRotateAction(ILcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 258
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 260
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->setHasOptionsMenu(Z)V

    .line 261
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->setRetainInstance(Z)V

    .line 263
    new-instance p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    invoke-direct {p1, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;-><init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;)V

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->setAdapter(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;)V

    .line 265
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getString(Landroid/os/Bundle;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mProjectName:Ljava/lang/String;

    .line 267
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-class v0, Landroid/net/Uri;

    const-string v1, "play_list"

    .line 266
    invoke-static {p1, v0, v1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getParcelableArrayList(Landroid/os/Bundle;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mGrabUriList:Ljava/util/List;

    .line 269
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-class v0, Landroid/net/Uri;

    const/4 v1, 0x0

    .line 268
    const-string v2, "com.sonymobile.album.cinema.intent.extra.screen_grab_dir"

    invoke-static {p1, v2, v0, v1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getParcelable(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;Landroid/os/Parcelable;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mContentUri:Landroid/net/Uri;

    .line 271
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    .line 272
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 273
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.is_show_other_content"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getBoolean(Landroid/os/Bundle;Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mIsOtherShowContent:Z

    return-void
.end method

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
            "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
            ">;>;"
        }
    .end annotation

    const/16 p2, 0x65

    if-ne p1, p2, :cond_0

    .line 501
    new-instance p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mProjectName:Ljava/lang/String;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mGrabUriList:Ljava/util/List;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p1, p2, v0, v1, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-object p1

    .line 504
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    .line 373
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    .line 374
    sget v0, Lcom/sonymobile/album/cinema/R$menu;->fragment_screengrab_pager:I

    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 375
    sget v0, Lcom/sonymobile/album/cinema/R$id;->menu_group_action:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->removeGroup(I)V

    .line 376
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getView()Landroid/view/View;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_menu_wrapper:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;

    .line 377
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->getActionMenuView()Landroidx/appcompat/widget/ActionMenuView;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/appcompat/widget/ActionMenuView;->getMenu()Landroid/view/Menu;

    move-result-object p0

    .line 378
    invoke-interface {p0}, Landroid/view/Menu;->clear()V

    .line 379
    sget p1, Lcom/sonymobile/album/cinema/R$menu;->fragment_screengrab_pager:I

    invoke-virtual {p2, p1, p0}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 380
    sget p1, Lcom/sonymobile/album/cinema/R$id;->menu_group_option:I

    invoke-interface {p0, p1}, Landroid/view/Menu;->removeGroup(I)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 281
    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez p3, :cond_0

    .line 283
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "ActionTask"

    invoke-static {p3, v0}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object p3

    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    .line 285
    :cond_0
    sget p0, Lcom/sonymobile/album/cinema/R$layout;->fragment_screengrab_pager:I

    const/4 p3, 0x0

    invoke-virtual {p1, p0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public onDestroyView()V
    .locals 2

    .line 356
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 357
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 358
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 360
    :cond_0
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mEmptyView:Landroid/view/View;

    .line 361
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->detachFromRecyclerView()V

    .line 362
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemClickHelper:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->detachFromRecyclerView()V

    .line 364
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    .line 365
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 366
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    .line 368
    :cond_1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    return-void
.end method

.method public onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 2

    .line 542
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string p3, "REQUEST_CONFIRM_DELETE_ITEMS"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 546
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    .line 547
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutFrozen(Z)V

    if-eqz p1, :cond_1

    .line 549
    new-instance p2, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    .line 550
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    filled-new-array {p1}, [Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    move-result-object p1

    invoke-direct {p2, p3, v0, p1}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    .line 551
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 554
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string p2, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class p3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 556
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string p2, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class p3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {p0, p2, p3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 558
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p2

    .line 559
    invoke-virtual {p2, p1}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p1

    const/4 p2, 0x1

    .line 560
    invoke-virtual {p1, p0, p2}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    .line 561
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->send()V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 83
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->onLoadFinished(Landroidx/loader/content/Loader;Ljava/util/Map;)V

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
            "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
            ">;)V"
        }
    .end annotation

    .line 512
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 513
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void

    .line 517
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    .line 519
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->isEmpty()Z

    move-result v0

    .line 520
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    invoke-virtual {v1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->syncTo(Ljava/util/Map;)V

    .line 521
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_1

    .line 523
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mContentUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->indexOfKey(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 524
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->getItemCount()I

    move-result v0

    if-lt p1, v0, :cond_2

    .line 525
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 528
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->invalidateOptionsMenu()V

    .line 529
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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
            "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
            ">;>;)V"
        }
    .end annotation

    .line 535
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->clear()V

    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 0

    .line 411
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 11

    .line 416
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 420
    :cond_0
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 421
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startShareAction()V

    return v2

    .line 423
    :cond_1
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_latest_share:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 424
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startLatestShareAction()V

    return v2

    .line 426
    :cond_2
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 427
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startAddFavoriteAction()V

    return v2

    .line 429
    :cond_3
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 430
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startRemoveFavoriteAction()V

    return v2

    .line 432
    :cond_4
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_5

    .line 433
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newDeleteDialog(Landroid/content/Context;I)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v0, "REQUEST_CONFIRM_DELETE_ITEMS"

    invoke-virtual {p1, p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return v2

    .line 436
    :cond_5
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_use_as:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_6

    .line 437
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startUseAsAction()V

    return v2

    .line 439
    :cond_6
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_rotate_right:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_7

    const/16 p1, 0x5a

    .line 440
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->RIGHT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startRotateAction(ILcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)V

    return v2

    .line 442
    :cond_7
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_rotate_180:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_8

    const/16 p1, 0xb4

    .line 443
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->UPSIDE_DOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startRotateAction(ILcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)V

    return v2

    .line 445
    :cond_8
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_rotate_left:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_9

    const/16 p1, 0x10e

    .line 446
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->LEFT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->startRotateAction(ILcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;)V

    return v2

    .line 448
    :cond_9
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_detail:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_b

    .line 449
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 452
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    .line 453
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-wide v4, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->dateTaken:J

    iget v6, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->size:I

    iget-object v7, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->uri:Landroid/net/Uri;

    iget v8, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->width:I

    iget v9, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->height:I

    iget-object v10, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->contentRecordSettingsItem:Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    invoke-static/range {v3 .. v10}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newDetailDialog(Landroid/content/Context;JILandroid/net/Uri;IILcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string p1, "REQUEST_VIEW_ITEM_DETAILS"

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialog(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    :cond_a
    return v2

    .line 459
    :cond_b
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)V
    .locals 6

    .line 385
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V

    .line 386
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getView()Landroid/view/View;

    move-result-object p1

    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_menu_wrapper:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;

    .line 387
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->getActionMenuView()Landroidx/appcompat/widget/ActionMenuView;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionMenuView;->getMenu()Landroid/view/Menu;

    move-result-object v0

    .line 388
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 390
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v1

    invoke-virtual {v3, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    .line 391
    sget v3, Lcom/sonymobile/album/cinema/R$id;->action_add_favorite:I

    invoke-interface {v0, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    iget-boolean v4, v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->flagged:Z

    xor-int/2addr v4, v2

    invoke-interface {v3, v4}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 392
    sget v3, Lcom/sonymobile/album/cinema/R$id;->action_remove_favorite:I

    invoke-interface {v0, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    iget-boolean v1, v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->flagged:Z

    invoke-interface {v3, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 395
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->getLatestSendActionDestination(Landroid/content/Context;)Landroid/content/ComponentName;

    move-result-object v1

    const/4 v3, 0x0

    .line 396
    const-string v4, "image/*"

    invoke-static {v3, v4}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->createSendActionIntent(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 397
    invoke-virtual {v3, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v3

    .line 398
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/sonymobile/album/cinema/R$dimen;->cine_arch_action_bar_icon_size:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    if-eqz v1, :cond_1

    .line 399
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v3}, Lcom/sonymobile/album/cinema/util/PackageUtils;->isActivityAvailable(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 400
    sget v3, Lcom/sonymobile/album/cinema/R$id;->action_latest_share:I

    invoke-interface {v0, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 401
    sget v2, Lcom/sonymobile/album/cinema/R$id;->action_latest_share:I

    invoke-interface {v0, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 402
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1, v4}, Lcom/sonymobile/album/cinema/util/PackageUtils;->getActivityIcon(Landroid/content/Context;Landroid/content/ComponentName;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-interface {v0, p0}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    goto :goto_0

    .line 404
    :cond_1
    sget p0, Lcom/sonymobile/album/cinema/R$id;->action_latest_share:I

    invoke-interface {v0, p0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 406
    :goto_0
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->relayout()V

    return-void
.end method

.method public onResume()V
    .locals 3

    .line 338
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 340
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->setEmptyViewVisibility()V

    .line 341
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/16 v2, 0x65

    invoke-virtual {v0, v2, v1, p0}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    return-void
.end method

.method public onSnapItemChanged(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    .line 469
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 473
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getView()Landroid/view/View;

    move-result-object p1

    sget p2, Lcom/sonymobile/album/cinema/R$id;->action_menu_wrapper:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;

    .line 474
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->getActionMenuView()Landroidx/appcompat/widget/ActionMenuView;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/widget/ActionMenuView;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p3, :cond_3

    const/4 p0, 0x2

    if-eq p3, p0, :cond_1

    goto :goto_1

    .line 485
    :cond_1
    invoke-interface {p1}, Landroid/view/Menu;->size()I

    move-result p0

    move p3, p2

    :goto_0
    if-ge p3, p0, :cond_2

    .line 486
    invoke-interface {p1, p3}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, p2}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void

    .line 477
    :cond_3
    invoke-interface {p1}, Landroid/view/Menu;->size()I

    move-result p3

    :goto_2
    if-ge p2, p3, :cond_4

    .line 478
    invoke-interface {p1, p2}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 480
    :cond_4
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->invalidateOptionsMenu()V

    .line 481
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;

    move-result-object p1

    .line 482
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getContentType()Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->contentType(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->destinationToSave(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddPlayEvent;->send()V

    return-void
.end method

.method public onStart()V
    .locals 3

    .line 331
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    .line 333
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/16 v2, 0x65

    invoke-virtual {v0, v2, v1, p0}, Landroidx/loader/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 346
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    .line 348
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotateActionTask:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    if-eqz v0, :cond_0

    .line 349
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->unregisterProgressObserver()V

    const/4 v0, 0x0

    .line 350
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRotateActionTask:Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 290
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x102000a

    .line 291
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const p2, 0x1020004

    .line 292
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mEmptyView:Landroid/view/View;

    .line 293
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->initRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 295
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mAdapter:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 297
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemSnapHelper:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 298
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mItemClickHelper:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 300
    new-instance p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$5;

    invoke-direct {p2, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$5;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 317
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->getView()Landroid/view/View;

    move-result-object p1

    sget p2, Lcom/sonymobile/album/cinema/R$id;->action_menu_wrapper:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;

    .line 318
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->getActionMenuView()Landroidx/appcompat/widget/ActionMenuView;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/ActionMenuView;->setOnMenuItemClickListener(Landroidx/appcompat/widget/ActionMenuView$OnMenuItemClickListener;)V

    return-void
.end method
