.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;
.super Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;
.source "ProjectPickerItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;",
        ">;",
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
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
.method static bridge synthetic -$$Nest$fgetmCacheManager(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    .line 48
    const-class v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;-><init>(Ljava/lang/Class;)V

    .line 49
    invoke-virtual {p0, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    .line 51
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->mThumbnailLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 52
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    .line 53
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method private getLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
            ")",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation

    .line 166
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->latestDataType:Ljava/lang/String;

    const-string v1, "video/*"

    invoke-static {v0, v1}, Landroidx/core/content/MimeTypeFilter;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x400

    if-eqz v0, :cond_0

    .line 167
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-wide v2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->latestDataId:J

    invoke-direct {v0, p0, v2, v3, v1}, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;-><init>(Landroid/content/Context;JI)V

    return-object v0

    .line 168
    :cond_0
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->latestDataType:Ljava/lang/String;

    const-string v2, "image/*"

    invoke-static {v0, v2}, Landroidx/core/content/MimeTypeFilter;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 169
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-wide v2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->latestDataId:J

    invoke-direct {v0, p0, v2, v3, v1}, Lcom/sonymobile/album/cinema/ui/common/ImageThumbnailLoader;-><init>(Landroid/content/Context;JI)V

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
            ")",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation

    .line 178
    new-instance v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;-><init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)V

    return-object v0
.end method

.method private getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Ljava/lang/String;
    .locals 0

    .line 194
    iget-wide p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->latestDataId:J

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public areContentsTheSame(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Z
    .locals 4

    .line 135
    iget-wide v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->latestDataId:J

    iget-wide v2, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->latestDataId:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    iget p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->numberOfClips:I

    iget v0, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->numberOfClips:I

    if-ne p0, v0, :cond_0

    iget-boolean p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->isNewProjectPickerItem:Z

    iget-boolean p1, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->isNewProjectPickerItem:Z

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
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->areContentsTheSame(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Z

    move-result p0

    return p0
.end method

.method public areItemsTheSame(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Z
    .locals 0

    .line 142
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->projectRelativePath:Ljava/lang/String;

    iget-object p1, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->projectRelativePath:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->areItemsTheSame(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Z

    move-result p0

    return p0
.end method

.method bridge synthetic checkProjectItem(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;)Z
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->checkProjectItem(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Z

    move-result p0

    return p0
.end method

.method checkProjectItem(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Z
    .locals 1

    .line 60
    iget-boolean v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->isNewProjectPickerItem:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->projectDirectoryName:Ljava/lang/String;

    .line 64
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectInfoRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 63
    invoke-static {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result p0

    :goto_0
    return p0
.end method

.method public compare(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)I
    .locals 4

    .line 128
    iget-wide v0, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->latestDataTimestamp:J

    iget-wide v2, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->latestDataTimestamp:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->projectDirectoryName:Ljava/lang/String;

    iget-object p1, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->projectDirectoryName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->compare(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 34
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;I)V
    .locals 4

    .line 83
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    .line 86
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    .line 87
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    .line 88
    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    .line 89
    invoke-static {p1, v1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->-$$Nest$fputthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    if-nez v0, :cond_0

    .line 91
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->-$$Nest$fputthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    .line 92
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 93
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->mThumbnailLoaderManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object v2

    .line 94
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    move-result-object v3

    .line 93
    invoke-virtual {v0, v1, v2, v3}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->submit(Ljava/lang/String;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V

    goto :goto_1

    .line 97
    :cond_0
    iget-object v1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 98
    iget-boolean v0, v0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->corrupted:Z

    if-eqz v0, :cond_1

    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    goto :goto_0

    :cond_1
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    .line 97
    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 101
    :cond_2
    :goto_1
    iget-boolean v0, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->isNewProjectPickerItem:Z

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_3

    .line 103
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->project_layout:Landroid/view/View;

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 104
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->new_project_layout:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 107
    :cond_3
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->new_project_layout:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 108
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->project_layout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 109
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->project_name:Landroid/widget/TextView;

    iget-object v1, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->projectDirectoryName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->number_of_clips:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$plurals;->cine_arch_panel_number_clip_txt:I

    iget v1, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->numberOfClips:I

    iget p2, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;->numberOfClips:I

    .line 112
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    .line 111
    invoke-virtual {p0, v0, v1, p2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 110
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-void
.end method

.method public onChange(II)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 34
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;
    .locals 0

    .line 77
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;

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
    check-cast p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->onViewRecycled(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;)V
    .locals 1

    .line 118
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 120
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 121
    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->-$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->cancelLoading(Z)Z

    const/4 p0, 0x0

    .line 122
    invoke-static {p1, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->-$$Nest$fputthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    :cond_0
    return-void
.end method
