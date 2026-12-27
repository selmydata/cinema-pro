.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;
.super Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;
.source "ScreenGrabListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
        "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final THUMBNAIL_SIZE:I = 0x400


# instance fields
.field private final mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

.field private mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

.field private final mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCacheManager(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;)V
    .locals 1

    .line 45
    const-class v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;-><init>(Ljava/lang/Class;)V

    .line 46
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemAdapterCallback;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemAdapterCallback;-><init>()V

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    .line 48
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 49
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-void
.end method

.method private getLoader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;
    .locals 3

    .line 128
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-wide v1, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->id:J

    const/16 p1, 0x400

    invoke-direct {v0, p0, v1, v2, p1}, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;-><init>(Landroid/content/Context;JI)V

    return-object v0
.end method

.method private getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;I)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
            "I)",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation

    .line 135
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$1;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;I)V

    return-object v0
.end method

.method private getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Ljava/lang/String;
    .locals 2

    .line 151
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->getContentKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-wide v0, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->dateModified:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 58
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 59
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    if-eqz p1, :cond_0

    .line 60
    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->attachToAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 30
    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;I)V
    .locals 7

    .line 85
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    .line 88
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 89
    invoke-virtual {v1, p2}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->getCheckedItemOrder(I)I

    move-result v1

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-eq v1, v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v3

    .line 91
    :goto_0
    iget-object v6, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->frame:Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;

    invoke-virtual {v6, v4}, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->setChecked(Z)V

    .line 92
    iget-object v6, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->selection_order:Landroid/widget/TextView;

    if-eqz v4, :cond_1

    add-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    :cond_2
    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->flag:Landroid/widget/ImageView;

    iget-boolean v4, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->flagged:Z

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    const/4 v3, 0x4

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 98
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    .line 99
    iget-object v3, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 100
    invoke-static {p1, v2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->-$$Nest$fputloader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    if-nez v1, :cond_4

    .line 102
    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getLoader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->-$$Nest$fputloader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    .line 103
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->mLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->getContentKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->-$$Nest$fgetloader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v3

    .line 104
    invoke-direct {p0, v0, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;I)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    move-result-object p2

    .line 103
    invoke-virtual {v1, v2, v3, p2}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->submit(Ljava/lang/String;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V

    goto :goto_4

    .line 106
    :cond_4
    iget-object p2, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    iget-boolean v1, v1, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->corrupted:Z

    if-eqz v1, :cond_5

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    goto :goto_3

    .line 107
    :cond_5
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 106
    :goto_3
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 111
    :goto_4
    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 112
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_accessibility_photo_content_txt:I

    .line 113
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/text/format/DateFormat;->getLongDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v2

    iget-wide v3, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->dateTaken:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 114
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object p0

    iget-wide v3, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->dateTaken:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 112
    invoke-virtual {p2, v1, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 111
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;
    .locals 0

    .line 76
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    if-eqz v0, :cond_0

    .line 67
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->detachFromAdapter()V

    .line 69
    :cond_0
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 30
    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->onViewRecycled(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;)V
    .locals 1

    .line 119
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 121
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->-$$Nest$fgetloader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 122
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->-$$Nest$fgetloader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->cancelLoading(Z)Z

    const/4 p0, 0x0

    .line 123
    invoke-static {p1, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->-$$Nest$fputloader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    :cond_0
    return-void
.end method

.method public setItemChoiceHelper(Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;->mItemChoiceHelper:Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;

    return-void
.end method
