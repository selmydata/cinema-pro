.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;
.super Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;
.source "ProjectListItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;",
        ">;",
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
        ">;"
    }
.end annotation


# static fields
.field private static final THUMBNAIL_SIZE:I = 0x400


# instance fields
.field private final mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field private final mThumbnailLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCacheManager(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    .line 48
    const-class v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;-><init>(Ljava/lang/Class;)V

    .line 49
    invoke-virtual {p0, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    .line 51
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->mThumbnailLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 52
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    .line 53
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method private getLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
            ")",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation

    .line 164
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataType:Ljava/lang/String;

    const-string v1, "video/*"

    invoke-static {v0, v1}, Landroidx/core/content/MimeTypeFilter;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x400

    if-eqz v0, :cond_0

    .line 165
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-wide v2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataId:J

    invoke-direct {v0, p0, v2, v3, v1}, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;-><init>(Landroid/content/Context;JI)V

    return-object v0

    .line 166
    :cond_0
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataType:Ljava/lang/String;

    const-string v2, "image/*"

    invoke-static {v0, v2}, Landroidx/core/content/MimeTypeFilter;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 167
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-wide v2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataId:J

    invoke-direct {v0, p0, v2, v3, v1}, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;-><init>(Landroid/content/Context;JI)V

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;I)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
            "I)",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation

    .line 177
    new-instance v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;-><init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;I)V

    return-object v0
.end method

.method private getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Ljava/lang/String;
    .locals 2

    .line 193
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataId:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataOrientation:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public areContentsTheSame(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Z
    .locals 4

    .line 133
    iget p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->numberOfClips:I

    iget v0, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->numberOfClips:I

    if-ne p0, v0, :cond_0

    iget-wide v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataId:J

    iget-wide v2, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataId:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    iget p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataOrientation:I

    iget p1, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataOrientation:I

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public bridge synthetic areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->areContentsTheSame(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Z

    move-result p0

    return p0
.end method

.method public areItemsTheSame(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Z
    .locals 0

    .line 140
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->projectRelativePath:Ljava/lang/String;

    iget-object p1, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->projectRelativePath:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->areItemsTheSame(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Z

    move-result p0

    return p0
.end method

.method bridge synthetic checkProjectItem(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;)Z
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->checkProjectItem(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Z

    move-result p0

    return p0
.end method

.method checkProjectItem(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Z
    .locals 2

    .line 58
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->projectDirectoryName:Ljava/lang/String;

    .line 59
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectInfoRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 58
    invoke-static {v0, p0, v1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result p0

    .line 61
    iget v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->numberOfClips:I

    if-nez v0, :cond_1

    iget p1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->numberOfScreenGrabs:I

    if-nez p1, :cond_1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public compare(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)I
    .locals 4

    .line 126
    iget-wide v0, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataTimestamp:J

    iget-wide v2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->latestDataTimestamp:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 128
    :cond_0
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->projectDirectoryName:Ljava/lang/String;

    iget-object p1, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->projectDirectoryName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->compare(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;I)V
    .locals 4

    .line 77
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    .line 78
    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Ljava/lang/String;

    move-result-object v1

    .line 80
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    .line 82
    iget-object v3, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x0

    if-nez v2, :cond_2

    .line 85
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v2

    if-nez v2, :cond_0

    .line 87
    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fputthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    goto :goto_0

    .line 88
    :cond_0
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->getTag()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 90
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->cancelLoading(Z)Z

    .line 91
    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fputthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    goto :goto_0

    .line 95
    :cond_1
    invoke-static {p1, v3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fputthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    .line 98
    :goto_0
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 99
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->mThumbnailLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v3

    .line 100
    invoke-direct {p0, v0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;I)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    move-result-object p2

    .line 99
    invoke-virtual {v2, v1, v3, p2}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->submit(Ljava/lang/String;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V

    goto :goto_2

    .line 103
    :cond_2
    invoke-static {p1, v3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fputthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    .line 104
    iget-object p2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 105
    iget-boolean v1, v2, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->corrupted:Z

    if-eqz v1, :cond_3

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    goto :goto_1

    :cond_3
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 104
    :goto_1
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 108
    :cond_4
    :goto_2
    iget-object p2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->project_name:Landroid/widget/TextView;

    iget-object v1, v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->projectDirectoryName:Ljava/lang/String;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->number_of_clips:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p2, Lcom/sonymobile/album/cinema/R$plurals;->cine_arch_panel_number_clip_txt:I

    iget v1, v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->numberOfClips:I

    iget v0, v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;->numberOfClips:I

    .line 111
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 110
    invoke-virtual {p0, p2, v1, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 109
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onChange(II)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 34
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;
    .locals 0

    .line 71
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onInsert(II)V
    .locals 0

    return-void
.end method

.method public onMove(II)V
    .locals 0

    return-void
.end method

.method public onRemove(II)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->onViewRecycled(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;)V
    .locals 1

    .line 116
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 118
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 119
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->cancelLoading(Z)Z

    const/4 p0, 0x0

    .line 120
    invoke-static {p1, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;->-$$Nest$fputthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$ProjectListItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    :cond_0
    return-void
.end method
