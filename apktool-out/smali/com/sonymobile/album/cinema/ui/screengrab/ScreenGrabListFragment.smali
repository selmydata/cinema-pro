.class public Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;
.super Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;
.source "ScreenGrabListFragment.java"

# interfaces
.implements Landroidx/loader/app/LoaderManager$LoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment<",
        "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;",
        ">;",
        "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
        ">;>;"
    }
.end annotation


# static fields
.field private static final EXTRA_SCREEN_GRAB_DIR:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.screen_grab_dir"

.field private static final LOADER:I = 0x65

.field private static final REQUEST_CONFIRM_DELETE_ITEMS:Ljava/lang/String; = "REQUEST_CONFIRM_DELETE_ITEMS"


# instance fields
.field private mActionMode:Landroidx/appcompat/view/ActionMode;

.field private mDeleteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

.field private mFavoriteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private final mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

.field private mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

.field private mProjectName:Ljava/lang/String;

.field private mSelectedFavorites:I

.field private mShareActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActionMode(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Landroidx/appcompat/view/ActionMode;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mSelectedFavorites:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;Landroidx/appcompat/view/ActionMode;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mSelectedFavorites:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)I
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getSelectedFavoriteCount()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->inflateMenu(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDeleteDialog(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->showDeleteDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartAddFavoriteAction(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->startAddFavoriteAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartRemoveFavoriteAction(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->startRemoveFavoriteAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartShareAction(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->startShareAction()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;-><init>()V

    .line 60
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    .line 428
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$2;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 486
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$3;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mFavoriteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 528
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$4;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mShareActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 560
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$5;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$5;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mDeleteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    return-void
.end method

.method private doSelectItem(I)V
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->toggleItemChecked(I)V

    .line 288
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    .line 289
    iget-boolean v0, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->flagged:Z

    if-eqz v0, :cond_1

    .line 290
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->isItemChecked(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 291
    iget p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mSelectedFavorites:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mSelectedFavorites:I

    goto :goto_0

    .line 293
    :cond_0
    iget p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mSelectedFavorites:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mSelectedFavorites:I

    .line 296
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    invoke-virtual {p0}, Landroidx/appcompat/view/ActionMode;->invalidate()V

    return-void
.end method

.method private finishActionMode()V
    .locals 1

    .line 388
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-eqz v0, :cond_0

    .line 389
    invoke-virtual {v0}, Landroidx/appcompat/view/ActionMode;->finish()V

    const/4 v0, 0x0

    .line 390
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    :cond_0
    return-void
.end method

.method private getCheckedItemUri()[Landroid/net/Uri;
    .locals 6

    .line 361
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    .line 362
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItems()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 363
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    .line 364
    new-array v2, v1, [Landroid/net/Uri;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 366
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 367
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    .line 368
    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    iget-object v4, v4, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->uri:Landroid/net/Uri;

    aput-object v4, v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method private getCheckedItems()[Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;
    .locals 6

    .line 348
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    .line 349
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItems()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 350
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    .line 351
    new-array v2, v1, [Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 353
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 354
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    .line 355
    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    aput-object v4, v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method private getGrabUriList()Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 339
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 340
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    const/4 v1, 0x0

    .line 341
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getItemCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 342
    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    iget-object v2, v2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private getSelectedFavoriteCount()I
    .locals 5

    .line 374
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    .line 375
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItems()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 376
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    .line 379
    invoke-virtual {p0, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 380
    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    iget-boolean v4, v4, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->flagged:Z

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method

.method private inflateMenu(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V
    .locals 0

    .line 592
    instance-of p0, p1, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;

    if-eqz p0, :cond_0

    .line 593
    check-cast p1, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;

    invoke-virtual {p1, p3}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->inflateMenu(I)V

    goto :goto_0

    .line 595
    :cond_0
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p0

    invoke-virtual {p0, p3, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    :goto_0
    return-void
.end method

.method public static newInstance(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;
    .locals 2

    .line 78
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 79
    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string p0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 81
    new-instance p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;-><init>()V

    .line 82
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private showDeleteDialog()V
    .locals 2

    .line 333
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result v0

    .line 334
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newDeleteDialog(Landroid/content/Context;I)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v0, "REQUEST_CONFIRM_DELETE_ITEMS"

    invoke-virtual {v1, p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method

.method private startActionTaskObserver()V
    .locals 2

    .line 395
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    if-eqz v0, :cond_0

    .line 396
    new-instance v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment$1;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->registerProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V

    :cond_0
    return-void
.end method

.method private startAddFavoriteAction()V
    .locals 6

    .line 300
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    move-result-object v0

    .line 301
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;-><init>(Landroid/content/Context;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 305
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 307
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string v2, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {p0, v2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 309
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object v2

    .line 310
    invoke-virtual {v2, v1}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object v1

    array-length v0, v0

    .line 311
    invoke-virtual {v1, p0, v0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object p0

    .line 312
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->send()V

    return-void
.end method

.method private startRemoveFavoriteAction()V
    .locals 5

    .line 316
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 317
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    move-result-object p0

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3, p0}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;-><init>(Landroid/content/Context;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    .line 316
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startShareAction()V
    .locals 4

    .line 323
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 325
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 327
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getCheckedItemUri()[Landroid/net/Uri;

    move-result-object p0

    const-string v3, "image/*"

    invoke-static {v2, p0, v3, v0, v1}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startSendChooserActivity(Landroid/content/Context;[Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-void
.end method

.method private stopActionTaskObserver()V
    .locals 1

    .line 421
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    if-eqz v0, :cond_0

    .line 422
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->unregisterProgressObserver()V

    .line 425
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->dismiss()V

    return-void
.end method


# virtual methods
.method public getGridColumns(Landroid/content/Context;)I
    .locals 0

    .line 88
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$integer;->cine_arch_column_num_screengrab_list:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method protected getLayoutId()I
    .locals 0

    .line 110
    sget p0, Lcom/sonymobile/album/cinema/R$layout;->fragment_screengrab_list:I

    return p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 115
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 117
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-eqz p1, :cond_0

    .line 118
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/view/ActionMode$Callback;

    .line 119
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 93
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 95
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->setRetainInstance(Z)V

    .line 96
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->setHasOptionsMenu(Z)V

    .line 98
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getString(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mProjectName:Ljava/lang/String;

    .line 99
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    .line 100
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 102
    new-instance p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getLazyLoader()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 103
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->setItemChoiceHelper(Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;)V

    .line 105
    new-instance p1, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    return-void
.end method

.method public onCreateLoader(ILandroid/os/Bundle;)Landroidx/loader/content/Loader;
    .locals 1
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

    .line 213
    new-instance p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mProjectName:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p1, p2, v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-object p1

    .line 216
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 0

    .line 150
    invoke-super {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    .line 151
    sget p0, Lcom/sonymobile/album/cinema/R$menu;->fragment_screengrab_list:I

    invoke-virtual {p2, p0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 1

    .line 180
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "REQUEST_CONFIRM_DELETE_ITEMS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 202
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 184
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    move-result-object p1

    .line 185
    new-instance p2, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p2, p3, v0, p1}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    .line 187
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 188
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->startActionTaskObserver()V

    .line 189
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->finishActionMode()V

    .line 190
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    const-string p3, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p2, p3, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 192
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string p3, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {p0, p3, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 194
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p3

    .line 195
    invoke-virtual {p3, p2}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p2

    array-length p1, p1

    .line 196
    invoke-virtual {p2, p0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    .line 197
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->send()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onItemClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 1

    .line 248
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    const/4 p3, -0x1

    if-gt p1, p3, :cond_0

    goto :goto_1

    .line 252
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-eqz p1, :cond_1

    .line 253
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->doSelectItem(I)V

    goto :goto_0

    .line 254
    :cond_1
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result p1

    if-nez p1, :cond_3

    .line 255
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->uri:Landroid/net/Uri;

    .line 257
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    const-string p3, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {p2, p3, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 259
    sget-object p3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    if-ne p2, p3, :cond_2

    .line 261
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mProjectName:Ljava/lang/String;

    .line 262
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getGrabUriList()Ljava/util/ArrayList;

    move-result-object p0

    .line 261
    invoke-static {p2, p3, p1, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->startClipScreenGrabPlayerActivity(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/util/ArrayList;)V

    goto :goto_0

    .line 263
    :cond_2
    sget-object p3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    if-ne p2, p3, :cond_3

    .line 265
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mProjectName:Ljava/lang/String;

    .line 266
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getGrabUriList()Ljava/util/ArrayList;

    move-result-object p0

    .line 265
    invoke-static {p2, p3, p1, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->startCinemaScreenGrabPlayerActivity(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/util/ArrayList;)V

    :cond_3
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method public onItemLongClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 0

    .line 275
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 279
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-nez p1, :cond_1

    .line 280
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, p3}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    .line 282
    :cond_1
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->doSelectItem(I)V

    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 48
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->onLoadFinished(Landroidx/loader/content/Loader;Ljava/util/Map;)V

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

    .line 224
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 225
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    goto :goto_0

    .line 227
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->syncTo(Ljava/util/Map;)V

    .line 230
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    .line 231
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getGridColumns(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getItemCount()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    .line 230
    invoke-virtual {p1, v1, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->notifyItemRangeChanged(II)V

    .line 233
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->get(Ljava/lang/Object;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;

    move-result-object p0

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;->onContentShown(Ljava/lang/Integer;)V

    :goto_0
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

    .line 240
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->clear()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 156
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 160
    :cond_0
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_select:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 161
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 163
    :cond_1
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_favorite:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 164
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mFavoriteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 166
    :cond_2
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 167
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mShareActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 169
    :cond_3
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 170
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mDeleteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 173
    :cond_4
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_5
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public onResume()V
    .locals 3

    .line 134
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onResume()V

    .line 136
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-nez v0, :cond_0

    .line 137
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/16 v2, 0x65

    invoke-virtual {v0, v2, v1, p0}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 3

    .line 125
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onStart()V

    .line 127
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/16 v2, 0x65

    invoke-virtual {v0, v2, v1, p0}, Landroidx/loader/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 129
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->startActionTaskObserver()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 143
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onStop()V

    .line 145
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->stopActionTaskObserver()V

    return-void
.end method
