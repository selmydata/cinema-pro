.class public Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;
.super Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;
.source "CinemaGridFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment<",
        "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;",
        ">;"
    }
.end annotation


# static fields
.field private static final LOADER_CINEMA_ITEM:I = 0x65

.field private static final LOADER_SCREEN_GRAB_ITEM:I = 0x66

.field public static final REQUEST_CONFIRM_DELETE_ITEMS:Ljava/lang/String; = "REQUEST_CONFIRM_DELETE_ITEMS"


# instance fields
.field private mActionMode:Landroidx/appcompat/view/ActionMode;

.field private final mCinemaItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
            ">;>;"
        }
    .end annotation
.end field

.field private mCinemaItems:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
            ">;"
        }
    .end annotation
.end field

.field private mDeleteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

.field private mFavoriteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private final mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

.field private mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

.field private mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

.field private final mScreenGrabItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ">;"
        }
    .end annotation
.end field

.field private mSelectedFavorites:I

.field private mShareActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActionMode(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Landroidx/appcompat/view/ActionMode;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mSelectedFavorites:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Landroidx/appcompat/view/ActionMode;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCinemaItems(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mCinemaItems:Ljava/util/Map;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScreenGrabItem(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mSelectedFavorites:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)I
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getSelectedFavoriteCount()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->inflateMenu(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDeleteDialog(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->showDeleteDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartAddFavoriteAction(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->startAddFavoriteAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartRemoveFavoriteAction(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->startRemoveFavoriteAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartShareAction(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->startShareAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msyncAdapter(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->syncAdapter()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;-><init>()V

    .line 62
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mCinemaItems:Ljava/util/Map;

    .line 70
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    .line 78
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 178
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mCinemaItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    .line 212
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mScreenGrabItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    .line 505
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$4;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 563
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$5;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mFavoriteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 605
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$6;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$6;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mShareActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 637
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$7;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$7;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mDeleteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    return-void
.end method

.method private doSelectItem(I)V
    .locals 1

    .line 355
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->toggleItemChecked(I)V

    .line 356
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    .line 357
    iget-boolean v0, v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->flagged:Z

    if-eqz v0, :cond_1

    .line 358
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->isItemChecked(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 359
    iget p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mSelectedFavorites:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mSelectedFavorites:I

    goto :goto_0

    .line 361
    :cond_0
    iget p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mSelectedFavorites:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mSelectedFavorites:I

    .line 364
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    invoke-virtual {p0}, Landroidx/appcompat/view/ActionMode;->invalidate()V

    return-void
.end method

.method private finishActionMode()V
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-eqz v0, :cond_0

    .line 436
    invoke-virtual {v0}, Landroidx/appcompat/view/ActionMode;->finish()V

    const/4 v0, 0x0

    .line 437
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    :cond_0
    return-void
.end method

.method private getCheckedItemUri()[Landroid/net/Uri;
    .locals 6

    .line 422
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    .line 423
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItems()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 424
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    .line 425
    new-array v2, v1, [Landroid/net/Uri;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 427
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 428
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    .line 429
    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    iget-object v4, v4, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->uri:Landroid/net/Uri;

    aput-object v4, v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method private getCheckedItems()[Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;
    .locals 6

    .line 397
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    .line 398
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItems()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 399
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    .line 400
    new-array v2, v1, [Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 402
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 403
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    .line 404
    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    aput-object v4, v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method private getClipUriList()Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 410
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 411
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    const/4 v2, 0x0

    .line 413
    :goto_0
    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getItemCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 414
    invoke-virtual {v1, v2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    if-eqz v3, :cond_0

    .line 415
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    invoke-virtual {v3, v2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    iget-object v3, v3, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getSelectedFavoriteCount()I
    .locals 5

    .line 442
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    .line 443
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItems()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 444
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    .line 447
    invoke-virtual {p0, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 448
    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    iget-boolean v4, v4, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->flagged:Z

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

    .line 669
    instance-of p0, p1, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;

    if-eqz p0, :cond_0

    .line 670
    check-cast p1, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;

    invoke-virtual {p1, p3}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->inflateMenu(I)V

    goto :goto_0

    .line 672
    :cond_0
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p0

    invoke-virtual {p0, p3, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    :goto_0
    return-void
.end method

.method private showDeleteDialog()V
    .locals 2

    .line 391
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result v0

    .line 392
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newDeleteDialog(Landroid/content/Context;I)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v0, "REQUEST_CONFIRM_DELETE_ITEMS"

    invoke-virtual {v1, p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method

.method private startActionTaskObserver()V
    .locals 2

    .line 456
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    if-eqz v0, :cond_0

    .line 457
    new-instance v1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$3;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$3;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->registerProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V

    :cond_0
    return-void
.end method

.method private startAddFavoriteAction()V
    .locals 5

    .line 368
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    move-result-object v0

    .line 369
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {v2, v3, v4, p0, v0}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;-><init>(Landroid/content/Context;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 372
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->FINAL_FILM_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 373
    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    array-length v0, v0

    .line 374
    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object p0

    .line 375
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->send()V

    return-void
.end method

.method private startRemoveFavoriteAction()V
    .locals 5

    .line 379
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 380
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    move-result-object p0

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3, p0}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;-><init>(Landroid/content/Context;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    .line 379
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startShareAction()V
    .locals 4

    .line 384
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getCheckedItemUri()[Landroid/net/Uri;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->FINAL_FILM_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    const-string v3, "video/*"

    invoke-static {v0, p0, v3, v1, v2}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startSendChooserActivity(Landroid/content/Context;[Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-void
.end method

.method private stopActionTaskObserver()V
    .locals 1

    .line 482
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    if-eqz v0, :cond_0

    .line 483
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->unregisterProgressObserver()V

    .line 486
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->dismiss()V

    return-void
.end method

.method private syncAdapter()V
    .locals 2

    .line 490
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mCinemaItems:Ljava/util/Map;

    if-eqz v1, :cond_1

    .line 491
    iget v0, v0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->numberOfScreenGrabs:I

    if-nez v0, :cond_0

    .line 492
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->setScreenGrabItem(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    goto :goto_0

    .line 494
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->setScreenGrabItem(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    .line 496
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mCinemaItems:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->syncTo(Ljava/util/Map;)V

    .line 500
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    .line 501
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getGridColumns(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->getItemCount()I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    .line 500
    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->notifyItemRangeChanged(II)V

    :cond_1
    return-void
.end method


# virtual methods
.method public getGridColumns(Landroid/content/Context;)I
    .locals 0

    .line 82
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$integer;->cine_arch_column_num_cinema_list:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method protected getLayoutId()I
    .locals 0

    .line 102
    sget p0, Lcom/sonymobile/album/cinema/R$layout;->fragment_cinema_list:I

    return p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 107
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 109
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-eqz p1, :cond_0

    .line 110
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/view/ActionMode$Callback;

    .line 111
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 87
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 89
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->setRetainInstance(Z)V

    .line 90
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->setHasOptionsMenu(Z)V

    .line 92
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->addExcludeItemViewType(I)V

    .line 94
    new-instance p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getLazyLoader()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 95
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->setItemChoiceHelper(Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;)V

    .line 97
    new-instance p1, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 0

    .line 150
    invoke-super {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    .line 151
    sget p0, Lcom/sonymobile/album/cinema/R$menu;->fragment_cinema_list:I

    invoke-virtual {p2, p0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 1

    .line 246
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "REQUEST_CONFIRM_DELETE_ITEMS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 264
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 250
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    move-result-object p1

    .line 251
    new-instance p2, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p2, p3, v0, p1}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    .line 253
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 254
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->startActionTaskObserver()V

    .line 255
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->finishActionMode()V

    .line 256
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    sget-object p2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->FINAL_FILM_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 257
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    sget-object p2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    array-length p1, p1

    .line 258
    invoke-virtual {p0, p2, p1}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    .line 259
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->send()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onItemClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 9

    .line 273
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    const/4 v0, -0x1

    if-gt p1, v0, :cond_0

    goto :goto_0

    .line 276
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 277
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->doSelectItem(I)V

    return v0

    .line 281
    :cond_1
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    .line 285
    :cond_2
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemViewType()I

    move-result p1

    if-eqz p1, :cond_4

    if-eq p1, v0, :cond_3

    return p3

    .line 287
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    .line 288
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->uri:Landroid/net/Uri;

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getClipUriList()Ljava/util/ArrayList;

    move-result-object v3

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v7, p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;->mimeType:Ljava/lang/String;

    .line 290
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getPrivacyPolicyValue(Landroid/content/Context;)Z

    move-result v8

    .line 288
    const-string v4, ""

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->startPlayerActivity(Landroid/content/Context;Landroid/net/Uri;Ljava/util/ArrayList;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Z)V

    return v0

    .line 295
    :cond_4
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    const-string p1, ""

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->startCinemaScreenGrabListActivity(Landroid/content/Context;Ljava/lang/String;)V

    return v0

    :cond_5
    :goto_0
    return p3
.end method

.method public onItemLongClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 0

    .line 307
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 310
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-nez p1, :cond_1

    .line 311
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, p3}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    .line 313
    :cond_1
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->doSelectItem(I)V

    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 156
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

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
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 163
    :cond_1
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_favorite:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 164
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mFavoriteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 166
    :cond_2
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_3

    .line 167
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mShareActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 169
    :cond_3
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    if-ne v0, v1, :cond_4

    .line 170
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mDeleteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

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
    .locals 4

    .line 130
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onResume()V

    .line 132
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mScreenGrabItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v3, 0x66

    invoke-virtual {v0, v3, v1, v2}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 135
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-nez v0, :cond_0

    .line 136
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mCinemaItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v2, 0x65

    .line 137
    invoke-virtual {v0, v2, v1, p0}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 4

    .line 117
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onStart()V

    .line 119
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mCinemaItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v3, 0x65

    .line 120
    invoke-virtual {v0, v3, v1, v2}, Landroidx/loader/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 121
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mScreenGrabItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v3, 0x66

    .line 122
    invoke-virtual {v0, v3, v1, v2}, Landroidx/loader/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 124
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->startActionTaskObserver()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 143
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onStop()V

    .line 145
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->stopActionTaskObserver()V

    return-void
.end method

.method public reloadListItems()V
    .locals 4

    .line 336
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->finishActionMode()V

    const/16 v0, 0x8

    .line 337
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->setEmptyViewVisibility(I)V

    const/4 v0, 0x0

    .line 341
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    .line 342
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mCinemaItems:Ljava/util/Map;

    .line 344
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mScreenGrabItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v3, 0x66

    invoke-virtual {v0, v3, v1, v2}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 346
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mCinemaItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v2, 0x65

    .line 347
    invoke-virtual {v0, v2, v1, p0}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    return-void
.end method

.method protected setEmptyViewVisibility()V
    .locals 4

    .line 319
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility()V

    .line 320
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mEmptyView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_0

    .line 324
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 325
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mEmptyView:Landroid/view/View;

    sget v3, Lcom/sonymobile/album/cinema/R$id;->no_sd_card:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 326
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mEmptyView:Landroid/view/View;

    sget v0, Lcom/sonymobile/album/cinema/R$id;->no_contents:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 329
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mEmptyView:Landroid/view/View;

    sget v3, Lcom/sonymobile/album/cinema/R$id;->no_sd_card:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 330
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mEmptyView:Landroid/view/View;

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

    .line 351
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method
