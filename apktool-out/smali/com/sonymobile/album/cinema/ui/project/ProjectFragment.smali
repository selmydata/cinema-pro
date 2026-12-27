.class public Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;
.super Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;
.source "ProjectFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment<",
        "Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;",
        ">;"
    }
.end annotation


# static fields
.field private static final CAPTURE_RATE_LOADER_CAPACITY:I = 0x3e8

.field private static final CAPTURE_RATE_LOADER_THREAD_NUM:I = 0xa

.field private static final LOADER_CLIP_ITEM:I = 0x65

.field private static final LOADER_SCREEN_GRAB_ITEM:I = 0x66

.field private static final LOADING_PROGRESS_TAG:Ljava/lang/String; = "progress"

.field private static final REQUEST_CHECK_COMBINE_ERROR:Ljava/lang/String; = "REQUEST_CHECK_COMBINE_ERROR"

.field private static final REQUEST_CONFIRM_COMBINE_DESCRIPTION:Ljava/lang/String; = "REQUEST_CONFIRM_COMBINE_DESCRIPTION"

.field private static final REQUEST_CONFIRM_DELETE_CLIPS:Ljava/lang/String; = "REQUEST_CONFIRM_DELETE_CLIPS"

.field private static final REQUEST_CONFIRM_DELETE_PROJECT:Ljava/lang/String; = "REQUEST_CONFIRM_DELETE_PROJECT"

.field private static final REQUEST_INPUT_RENAME_PROJECT:Ljava/lang/String; = "REQUEST_INPUT_RENAME_PROJECT"

.field private static final THRESHOLD_FOR_FILE_COUNT_IN_DIR:I = 0xa


# instance fields
.field private final CAPTURE_RATE_LOADER_TAG:Ljava/lang/String;

.field private mActionMode:Landroidx/appcompat/view/ActionMode;

.field private mCaptureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

.field private final mClipCombineDelegate:Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;

.field private final mClipItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;>;"
        }
    .end annotation
.end field

.field private mClipItems:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;"
        }
    .end annotation
.end field

.field private mCombineActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mDeleteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

.field private mDeleteProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

.field private mDeleteProjectActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;

.field private mDeleteProjectProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

.field private mFavoriteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mIsOrderReversed:Z

.field private mIsRenaming:Z

.field private final mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

.field private mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

.field private mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

.field private mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

.field private mProjectName:Ljava/lang/String;

.field private mRemainingLoadClipItems:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;"
        }
    .end annotation
.end field

.field private mRenameProjectActionTask:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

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
.method static bridge synthetic -$$Nest$fgetmActionMode(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Landroidx/appcompat/view/ActionMode;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCaptureRateLoader(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCaptureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClipItemLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Landroidx/loader/app/LoaderManager$LoaderCallbacks;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClipItems(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipItems:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsOrderReversed(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mIsOrderReversed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsRenaming(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mIsRenaming:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmItemChoiceHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProjectName(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRemainingLoadClipItems(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mRemainingLoadClipItems:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScreenGrabItemLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Landroidx/loader/app/LoaderManager$LoaderCallbacks;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mScreenGrabItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mSelectedFavorites:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmActionMode(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Landroidx/appcompat/view/ActionMode;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmClipItems(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipItems:Ljava/util/Map;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsRenaming(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mIsRenaming:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmProjectName(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScreenGrabItem(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSelectedFavorites(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mSelectedFavorites:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckAndStartCombine(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->checkAndStartCombine()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfinishActionMode(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->finishActionMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetSelectedFavoriteCount(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)I
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getSelectedFavoriteCount()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minflateMenu(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->inflateMenu(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misDataNotFound(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->isDataNotFound()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misSameFpsSelected(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->isSameFpsSelected()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowCombineDifferentFpsDialog(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showCombineDifferentFpsDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDeleteDialog(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showDeleteDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDeleteProjectDialog(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showDeleteProjectDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartAddFavoriteAction(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->startAddFavoriteAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartCombineAction(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->startCombineAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartRemoveFavoriteAction(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->startRemoveFavoriteAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartShareAction(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->startShareAction()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopActionTaskObserver(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->stopActionTaskObserver()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msyncAdapter(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->syncAdapter()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateProjectInfo(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->updateProjectInfo()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTitle(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->updateTitle()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 88
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;-><init>()V

    .line 114
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->CAPTURE_RATE_LOADER_TAG:Ljava/lang/String;

    .line 117
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    .line 121
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;-><init>(Landroidx/fragment/app/Fragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipCombineDelegate:Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;

    .line 129
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mRemainingLoadClipItems:Ljava/util/Map;

    .line 149
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v0, 0x0

    .line 151
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mIsRenaming:Z

    .line 153
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$1;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    .line 172
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProjectProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    .line 400
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$3;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    .line 441
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$4;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mScreenGrabItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    .line 1010
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$8;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 1127
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$9;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$9;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCombineActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 1164
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$10;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$10;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mFavoriteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 1206
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$11;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$11;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mShareActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    .line 1238
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$12;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    return-void
.end method

.method static synthetic access$000(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->hideLoadingProgress()V

    return-void
.end method

.method static synthetic access$100(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->hideLoadingProgress()V

    return-void
.end method

.method static synthetic access$200(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->hideLoadingProgress()V

    return-void
.end method

.method static synthetic access$300(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    .line 88
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->hideLoadingProgress()V

    return-void
.end method

.method private checkAndStartCombine()V
    .locals 1

    .line 705
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->needToLoadUnacquiredCaptureRate()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 706
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showLoadingProgress(Z)V

    .line 707
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->loadUnacquiredCaptureRate()V

    return-void

    .line 711
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->hideLoadingProgress()V

    .line 713
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->isSameFpsSelected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 714
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->startCombineAction()V

    .line 715
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->finishActionMode()V

    goto :goto_0

    .line 717
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showCombineDifferentFpsDialog()V

    :goto_0
    return-void
.end method

.method private doSelectItem(I)V
    .locals 1

    .line 633
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->toggleItemChecked(I)V

    .line 634
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    .line 635
    iget-boolean v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->flagged:Z

    if-eqz v0, :cond_1

    .line 636
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->isItemChecked(I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 637
    iget p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mSelectedFavorites:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mSelectedFavorites:I

    goto :goto_0

    .line 639
    :cond_0
    iget p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mSelectedFavorites:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mSelectedFavorites:I

    .line 642
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    invoke-virtual {p0}, Landroidx/appcompat/view/ActionMode;->invalidate()V

    return-void
.end method

.method private finishActionMode()V
    .locals 1

    .line 862
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-eqz v0, :cond_0

    .line 863
    invoke-virtual {v0}, Landroidx/appcompat/view/ActionMode;->finish()V

    const/4 v0, 0x0

    .line 864
    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    :cond_0
    return-void
.end method

.method private getCaptureRateLoaderCallbacks()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;"
        }
    .end annotation

    .line 967
    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    return-object v0
.end method

.method private getCheckedItemUri()[Landroid/net/Uri;
    .locals 6

    .line 835
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    .line 836
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItems()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 837
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    .line 838
    new-array v2, v1, [Landroid/net/Uri;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 840
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 841
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    .line 842
    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    iget-object v4, v4, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->uri:Landroid/net/Uri;

    aput-object v4, v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method private getCheckedItems()[Lcom/sonymobile/album/cinema/ui/project/ClipItem;
    .locals 6

    .line 822
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    .line 823
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItems()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 824
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    .line 825
    new-array v2, v1, [Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 827
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 828
    invoke-virtual {p0, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    .line 829
    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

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

    .line 810
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 811
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    const/4 v2, 0x0

    .line 813
    :goto_0
    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getItemCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 814
    invoke-virtual {v1, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    if-eqz v3, :cond_0

    .line 815
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {v3, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    iget-object v3, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getSelectedFavoriteCount()I
    .locals 5

    .line 848
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    .line 849
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItems()Landroid/util/SparseIntArray;

    move-result-object p0

    .line 850
    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    .line 853
    invoke-virtual {p0, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 854
    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    iget-boolean v4, v4, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->flagged:Z

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3
.end method

.method private getSortOrder()Ljava/lang/String;
    .locals 0

    .line 1005
    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mIsOrderReversed:Z

    if-eqz p0, :cond_0

    .line 1006
    const-string p0, "datetaken ASC , _data ASC "

    goto :goto_0

    .line 1007
    :cond_0
    const-string p0, "datetaken DESC , _data DESC "

    :goto_0
    return-object p0
.end method

.method private inflateMenu(Landroidx/appcompat/view/ActionMode;Landroid/view/Menu;I)V
    .locals 0

    .line 1270
    instance-of p0, p1, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;

    if-eqz p0, :cond_0

    .line 1271
    check-cast p1, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;

    invoke-virtual {p1, p3}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;->inflateMenu(I)V

    goto :goto_0

    .line 1273
    :cond_0
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p0

    invoke-virtual {p0, p3, p2}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    :goto_0
    return-void
.end method

.method private isDataNotFound()Z
    .locals 1

    .line 897
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipItems:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 898
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz v0, :cond_0

    iget v0, v0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->numberOfScreenGrabs:I

    if-nez v0, :cond_0

    .line 901
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->projectInfoExists()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isSameFpsSelected()Z
    .locals 4

    .line 994
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    .line 995
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 996
    aget-object v2, p0, v0

    iget-object v2, v2, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->captureRate:Ljava/lang/String;

    aget-object v3, p0, v1

    iget-object v3, v3, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->captureRate:Ljava/lang/String;

    .line 997
    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private loadUnacquiredCaptureRate()V
    .locals 6

    .line 956
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCaptureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->resume()V

    .line 958
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mRemainingLoadClipItems:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 959
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    .line 960
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCaptureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 961
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->createCaptureRateLoader(Landroid/content/Context;)Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;

    move-result-object v3

    .line 962
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCaptureRateLoaderCallbacks()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    move-result-object v4

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->CAPTURE_RATE_LOADER_TAG:Ljava/lang/String;

    .line 960
    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->loadCaptureRate(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private needToLoadUnacquiredCaptureRate()Z
    .locals 7

    .line 935
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    move-result-object v0

    .line 937
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mRemainingLoadClipItems:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 939
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v4, v0, v2

    .line 940
    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mRemainingLoadClipItems:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    const/16 v6, 0x3e8

    if-lt v5, v6, :cond_0

    goto :goto_1

    .line 944
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object v5

    invoke-virtual {v4}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getCaptureRateCacheKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object v5

    if-nez v5, :cond_1

    .line 946
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mRemainingLoadClipItems:Ljava/util/Map;

    invoke-virtual {v4}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getContentKey()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v3
.end method

.method public static newInstance(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;
    .locals 2

    .line 192
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 193
    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    const-string p0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 195
    new-instance p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;-><init>()V

    .line 196
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private performClipSort(Landroid/view/MenuItem;)V
    .locals 4

    .line 646
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mIsOrderReversed:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mIsOrderReversed:Z

    if-eqz v0, :cond_0

    .line 648
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    new-instance v2, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;

    new-instance v3, Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;

    invoke-direct {v3}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;-><init>()V

    invoke-direct {v2, v3}, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;-><init>(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    invoke-virtual {v0, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    .line 649
    sget v0, Lcom/sonymobile/album/cinema/R$drawable;->cine_arch_clip_sort_ascending_icn:I

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 650
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_menu_sort_ascend_txt:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 651
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 653
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    new-instance v2, Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;

    invoke-direct {v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;-><init>()V

    invoke-virtual {v0, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    .line 654
    sget v0, Lcom/sonymobile/album/cinema/R$drawable;->cine_arch_clip_sort_descending_icn:I

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 655
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_menu_sort_descend_txt:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 656
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 658
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private projectInfoExists()Z
    .locals 2

    .line 905
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 908
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    .line 909
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".project_info"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 910
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, p0, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private showCombineCompletedBar(Landroid/net/Uri;)V
    .locals 3

    .line 787
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 793
    :cond_0
    sget v1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_message_creation_complete_txt:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/google/android/material/snackbar/Snackbar;->make(Landroid/view/View;II)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_button_play_txt:I

    new-instance v2, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;

    invoke-direct {v2, p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Landroid/net/Uri;)V

    .line 794
    invoke-virtual {v0, v1, v2}, Lcom/google/android/material/snackbar/Snackbar;->setAction(ILandroid/view/View$OnClickListener;)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object p0

    .line 806
    invoke-virtual {p0}, Lcom/google/android/material/snackbar/Snackbar;->show()V

    return-void
.end method

.method private showCombineDifferentFpsDialog()V
    .locals 2

    .line 780
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v0

    .line 781
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newCombineDifferentFpsDescriptionDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v1, "REQUEST_CONFIRM_COMBINE_DESCRIPTION"

    invoke-virtual {v0, p0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialog(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method

.method private showDeleteDialog()V
    .locals 2

    .line 767
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemCount()I

    move-result v0

    .line 768
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newDeleteDialog(Landroid/content/Context;I)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v0, "REQUEST_CONFIRM_DELETE_CLIPS"

    invoke-virtual {v1, p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method

.method private showDeleteProjectDialog()V
    .locals 2

    .line 774
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newDeleteProjectDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v1, "REQUEST_CONFIRM_DELETE_PROJECT"

    invoke-virtual {v0, p0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method

.method private startActionTaskObserver()V
    .locals 2

    .line 869
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    if-eqz v0, :cond_0

    .line 870
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->registerProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V

    .line 873
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProjectActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;

    if-eqz v0, :cond_1

    .line 874
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProjectProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->registerProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V

    .line 877
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    .line 878
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->show()V

    :cond_2
    return-void
.end method

.method private startAddFavoriteAction()V
    .locals 5

    .line 745
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    move-result-object v0

    .line 746
    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;-><init>(Landroid/content/Context;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    .line 748
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 749
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 750
    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    array-length v0, v0

    .line 751
    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;

    move-result-object p0

    .line 752
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddFavoriteActionEvent;->send()V

    return-void
.end method

.method private startCombineAction()V
    .locals 4

    .line 722
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/album/cinema/util/NotificationUtils;->createNotificationChannel(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 723
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 724
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    const-string v2, "video/mp4"

    const-string v3, "mime"

    if-eqz v1, :cond_0

    .line 725
    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 726
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget v1, v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeWidth:I

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget v1, v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeHeight:I

    if-lez v1, :cond_1

    .line 727
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget v1, v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeWidth:I

    const-string v2, "width"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 728
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget v1, v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeHeight:I

    const-string v2, "height"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_0

    .line 731
    :cond_0
    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 734
    :cond_1
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 735
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCheckedItemUri()[Landroid/net/Uri;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 736
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipCombineDelegate:Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 737
    invoke-virtual {v2, v3, v0, v1, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->startCombineAction(Ljava/lang/String;Landroid/os/Bundle;Ljava/util/ArrayList;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    goto :goto_1

    .line 739
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v0

    .line 740
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newCombineErrorDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v1, "REQUEST_CHECK_COMBINE_ERROR"

    .line 739
    invoke-virtual {v0, p0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private startRemoveFavoriteAction()V
    .locals 5

    .line 756
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 757
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    move-result-object p0

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3, p0}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;-><init>(Landroid/content/Context;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    .line 756
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startShareAction()V
    .locals 4

    .line 761
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCheckedItemUri()[Landroid/net/Uri;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    const-string v3, "video/*"

    invoke-static {v0, p0, v3, v1, v2}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startSendChooserActivity(Landroid/content/Context;[Landroid/net/Uri;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-void
.end method

.method private stopActionTaskObserver()V
    .locals 1

    .line 883
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    if-eqz v0, :cond_0

    .line 884
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->unregisterProgressObserver()V

    .line 887
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProjectActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;

    if-eqz v0, :cond_1

    .line 888
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->unregisterProgressObserver()V

    .line 891
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 892
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->dismiss()V

    :cond_2
    return-void
.end method

.method private syncAdapter()V
    .locals 2

    .line 914
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 919
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipItems:Ljava/util/Map;

    if-eqz v1, :cond_2

    .line 920
    iget v0, v0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;->numberOfScreenGrabs:I

    if-nez v0, :cond_1

    .line 921
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->setScreenGrabItem(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    goto :goto_0

    .line 923
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mScreenGrabItem:Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->setScreenGrabItem(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    .line 925
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipItems:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->syncTo(Ljava/util/Map;)V

    .line 929
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    .line 930
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getGridColumns(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getItemCount()I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v1, 0x0

    .line 929
    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->notifyItemRangeChanged(II)V

    :cond_2
    return-void
.end method

.method private updateProjectInfo()V
    .locals 4

    .line 672
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 676
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 682
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->loadProjectInfo(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 683
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, v2, v3}, Lcom/sonymobile/album/cinema/service/ProjectMigrationService;->migrateProject(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 685
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-virtual {v1, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->setProjectInfo(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    .line 687
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    if-eqz v1, :cond_2

    .line 689
    sget v1, Lcom/sonymobile/album/cinema/R$id;->layout_project_info:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    .line 690
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 691
    sget v1, Lcom/sonymobile/album/cinema/R$id;->txt_resolution:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 692
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget-object v2, v2, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 693
    sget v1, Lcom/sonymobile/album/cinema/R$id;->txt_fps:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 694
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 698
    :cond_2
    sget p0, Lcom/sonymobile/album/cinema/R$id;->layout_project_info:I

    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    const/16 v0, 0x8

    .line 699
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private updateTitle()V
    .locals 3

    .line 662
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 663
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_actionbar_title_clip_txt:I

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentActivity;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 666
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_actionbar_title_clip_txt:I

    const-string v2, ""

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentActivity;->setTitle(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public getGridColumns(Landroid/content/Context;)I
    .locals 0

    .line 202
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$integer;->cine_arch_column_num_clip_list:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method protected getLayoutId()I
    .locals 0

    .line 240
    sget p0, Lcom/sonymobile/album/cinema/R$layout;->fragment_project:I

    return p0
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 245
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 247
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-eqz p1, :cond_0

    .line 248
    invoke-virtual {p1}, Landroidx/appcompat/view/ActionMode;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/view/ActionMode$Callback;

    .line 249
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    :cond_0
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 368
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_3

    if-nez p3, :cond_1

    goto :goto_0

    .line 376
    :cond_1
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_0

    .line 380
    :cond_2
    const-string p2, "com.sonymobile.album.cinema.intent.extra.PROJECT_KEY"

    invoke-virtual {p3, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    invoke-static {p2, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 382
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showCombineCompletedBar(Landroid/net/Uri;)V

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    .line 384
    const-string p3, "REQUEST_CHECK_COMBINE_ERROR"

    if-ne p2, p1, :cond_4

    .line 385
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object p1

    .line 386
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newCombineErrorDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    .line 385
    invoke-virtual {p1, p0, p3}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const/4 p1, 0x2

    if-ne p2, p1, :cond_5

    .line 388
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object p1

    .line 389
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newCombineStorageFullErrorDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    .line 388
    invoke-virtual {p1, p0, p3}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 207
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onAttach(Landroid/content/Context;)V

    .line 209
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipCombineDelegate:Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->onAttach(Landroid/content/Context;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 214
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 216
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->setRetainInstance(Z)V

    .line 217
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->setHasOptionsMenu(Z)V

    .line 220
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, ""

    const-string v2, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-static {v0, v2, v1}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getString(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    .line 221
    invoke-static {p1, v2, v0}, Lcom/sonymobile/album/cinema/common/os/Bundles;->getString(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    .line 223
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    .line 224
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 226
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->addExcludeItemViewType(I)V

    const/16 p1, 0x3e8

    const/16 v0, 0xa

    .line 229
    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Factory;->newLoaderManager(II)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCaptureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 231
    new-instance p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getLazyLoader()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCaptureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object v2

    invoke-direct {p1, v0, v1, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 232
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;-><init>()V

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    .line 233
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->setItemChoiceHelper(Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;)V

    .line 235
    new-instance p1, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProgressDialogHelper:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 0

    .line 324
    invoke-super {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    .line 325
    sget p0, Lcom/sonymobile/album/cinema/R$menu;->fragment_project:I

    invoke-virtual {p2, p0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCaptureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->shutdown()V

    .line 319
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onDestroy()V

    return-void
.end method

.method public onDetach()V
    .locals 1

    .line 311
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipCombineDelegate:Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->onDetach()V

    .line 313
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onDetach()V

    return-void
.end method

.method public onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 7

    .line 482
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_0
    move v0, v3

    goto :goto_1

    :sswitch_0
    const-string v0, "REQUEST_CHECK_COMBINE_ERROR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    goto :goto_1

    :sswitch_1
    const-string v0, "REQUEST_CONFIRM_DELETE_CLIPS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "REQUEST_INPUT_RENAME_PROJECT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    goto :goto_1

    :sswitch_3
    const-string v0, "REQUEST_CONFIRM_DELETE_PROJECT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 579
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V

    goto/16 :goto_2

    :pswitch_0
    if-ne p2, v3, :cond_7

    .line 501
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/sonymobile/album/cinema/util/NotificationUtils;->cancel(Landroid/content/Context;I)V

    goto/16 :goto_2

    :pswitch_1
    if-ne p2, v3, :cond_7

    .line 486
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCheckedItems()[Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    move-result-object p1

    .line 487
    new-instance p2, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p2, p3, v0, p1}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    .line 489
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 490
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    invoke-virtual {p2, p3}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->registerProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V

    .line 491
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->finishActionMode()V

    .line 492
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    sget-object p2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 493
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    sget-object p2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    array-length p1, p1

    .line 494
    invoke-virtual {p0, p2, p1}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    .line 495
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->send()V

    goto :goto_2

    :pswitch_2
    if-ne p2, v3, :cond_5

    .line 522
    sget-object p1, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->EXTRA_RESULT:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    return-void

    .line 527
    :cond_4
    iput-boolean v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mIsRenaming:Z

    .line 528
    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showLoadingProgress(Z)V

    .line 529
    new-instance p3, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v4, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;

    invoke-direct {v4, p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;-><init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Ljava/lang/String;)V

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v6, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    filled-new-array {v6, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, v0, v4, v5, p1}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;-><init>(Landroid/content/Context;Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;[Ljava/lang/String;)V

    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mRenameProjectActionTask:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    .line 572
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mRenameProjectActionTask:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    invoke-interface {p1, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 574
    :cond_5
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;

    move-result-object p0

    if-ne p2, v3, :cond_6

    move v1, v2

    .line 575
    :cond_6
    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;->isEditCompleted(Z)Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddEditProjectTitleEvent;->send()V

    goto :goto_2

    :pswitch_3
    if-ne p2, v3, :cond_7

    .line 508
    new-instance p1, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    invoke-direct {p1, p2, p3, v0}, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProjectActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;

    .line 510
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionExecutor:Ljava/util/concurrent/ExecutorService;

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProjectActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 511
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProjectActionTask:Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteProjectProgressObserver:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    .line 512
    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->registerProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V

    .line 513
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 514
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->PROJECT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    .line 515
    invoke-virtual {p0, p1, v2}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->contents(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;I)Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;

    move-result-object p0

    .line 516
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddDeleteActionEvent;->send()V

    :cond_7
    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6478e84c -> :sswitch_3
        0x21757fd -> :sswitch_2
        0x18be027e -> :sswitch_1
        0x7d8db9e1 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onItemClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 9

    .line 588
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 p3, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    const/4 v0, -0x1

    if-gt p1, v0, :cond_0

    goto :goto_0

    .line 591
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 592
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->doSelectItem(I)V

    return v0

    .line 596
    :cond_1
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    .line 600
    :cond_2
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemViewType()I

    move-result p1

    if-eqz p1, :cond_4

    if-eq p1, v0, :cond_3

    return p3

    .line 602
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    .line 603
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->uri:Landroid/net/Uri;

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getClipUriList()Ljava/util/ArrayList;

    move-result-object v3

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 604
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getSortOrder()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->mimeType:Ljava/lang/String;

    .line 605
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getPrivacyPolicyValue(Landroid/content/Context;)Z

    move-result v8

    .line 603
    invoke-static/range {v1 .. v8}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->startPlayerActivity(Landroid/content/Context;Landroid/net/Uri;Ljava/util/ArrayList;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Z)V

    return v0

    .line 611
    :cond_4
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->startClipScreenGrabListActivity(Landroid/content/Context;Ljava/lang/String;)V

    return v0

    :cond_5
    :goto_0
    return p3
.end method

.method public onItemLongClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z
    .locals 0

    .line 622
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 625
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-nez p1, :cond_1

    .line 626
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, p3}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    .line 628
    :cond_1
    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->doSelectItem(I)V

    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 330
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 334
    :cond_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->action_select:I

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    .line 335
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mMultiSelectActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 337
    :cond_1
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->action_combine:I

    if-ne v0, v1, :cond_2

    .line 338
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCombineActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 340
    :cond_2
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->action_favorite:I

    if-ne v0, v1, :cond_3

    .line 341
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mFavoriteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 343
    :cond_3
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->action_share:I

    if-ne v0, v1, :cond_4

    .line 344
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mShareActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 346
    :cond_4
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->action_delete:I

    if-ne v0, v1, :cond_5

    .line 347
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getAppCompatActivity()Landroidx/appcompat/app/AppCompatActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mDeleteActionMode:Landroidx/appcompat/view/ActionMode$Callback;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatActivity;->startSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    return v2

    .line 349
    :cond_5
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->action_sort:I

    if-ne v0, v1, :cond_6

    .line 350
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->performClipSort(Landroid/view/MenuItem;)V

    .line 351
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->DATE:Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->setSortKey(Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;)Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddSortActionEvent;->send()V

    return v2

    .line 353
    :cond_6
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->action_delete_project:I

    if-ne v0, v1, :cond_7

    .line 354
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showDeleteProjectDialog()V

    return v2

    .line 356
    :cond_7
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->action_rename_project:I

    if-ne v0, v1, :cond_8

    .line 357
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object p1

    .line 358
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, v1, p0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newRenameProjectDialog(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v0, "REQUEST_INPUT_RENAME_PROJECT"

    .line 357
    invoke-virtual {p1, p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return v2

    .line 362
    :cond_8
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    :cond_9
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public onPause()V
    .locals 0

    .line 294
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onPause()V

    .line 296
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->hideLoadingProgress()V

    return-void
.end method

.method public onResume()V
    .locals 4

    .line 269
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onResume()V

    .line 271
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mRemainingLoadClipItems:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mIsRenaming:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    .line 272
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showLoadingProgress(Z)V

    .line 275
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->updateTitle()V

    .line 276
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->updateProjectInfo()V

    .line 278
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mScreenGrabItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v3, 0x66

    invoke-virtual {v0, v3, v1, v2}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 280
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mActionMode:Landroidx/appcompat/view/ActionMode;

    if-nez v0, :cond_2

    .line 281
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v2, 0x65

    .line 282
    invoke-virtual {v0, v2, v1, p0}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    :cond_2
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 288
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 289
    const-string v0, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mProjectName:Ljava/lang/String;

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 4

    .line 255
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onStart()V

    .line 257
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v3, 0x65

    invoke-virtual {v0, v3, v1, v2}, Landroidx/loader/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 258
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mScreenGrabItemLoaderCallbacks:Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    const/16 v3, 0x66

    .line 259
    invoke-virtual {v0, v3, v1, v2}, Landroidx/loader/app/LoaderManager;->initLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 261
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->startActionTaskObserver()V

    .line 263
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipCombineDelegate:Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->onStart()V

    .line 264
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCaptureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->resume()V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 301
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->onStop()V

    .line 303
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mClipCombineDelegate:Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineDelegate;->onStop()V

    .line 304
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->mCaptureRateLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->pause()V

    .line 306
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->stopActionTaskObserver()V

    return-void
.end method
