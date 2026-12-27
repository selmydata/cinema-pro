.class public Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;
.super Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;
.source "DeleteActionTask.java"


# instance fields
.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public varargs constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;-><init>()V

    .line 34
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mContext:Landroid/content/Context;

    .line 35
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mContentResolver:Landroid/content/ContentResolver;

    .line 36
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 37
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    return-void
.end method

.method private delete(Ljava/lang/String;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;II)V
    .locals 9

    .line 66
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectNameFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 67
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    sub-int/2addr p4, v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-gt p3, p4, :cond_1

    add-int/lit8 v4, p3, 0x1

    int-to-float v5, v4

    .line 72
    iget-object v6, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    array-length v6, v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 73
    iget-object v6, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mContext:Landroid/content/Context;

    aget-object v7, p2, p3

    iget-object v7, v7, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->displayName:Ljava/lang/String;

    iget-object v8, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v6, p1, v7, v8}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;->delete(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I

    .line 74
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object p3, p2, p3

    iget-object p3, p3, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->displayName:Ljava/lang/String;

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->deleteFile(Ljava/lang/String;)V

    if-eq v3, v5, :cond_0

    .line 76
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    array-length v3, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Integer;

    aput-object p3, v6, v2

    aput-object v3, v6, v1

    invoke-virtual {p0, v6}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->publishProgress([Ljava/lang/Integer;)V

    move v3, v5

    :cond_0
    move p3, v4

    goto :goto_0

    :cond_1
    return-void
.end method

.method private deleteFile(Ljava/lang/String;)V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->delete(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    return-void
.end method


# virtual methods
.method protected doInBackground()V
    .locals 7

    const/4 v0, 0x0

    .line 43
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Integer;

    aput-object v1, v4, v0

    const/4 v1, 0x1

    aput-object v2, v4, v1

    invoke-virtual {p0, v4}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->publishProgress([Ljava/lang/Integer;)V

    .line 45
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    new-instance v4, Lcom/sonymobile/album/cinema/ui/action/ContentItemComparator;

    invoke-direct {v4}, Lcom/sonymobile/album/cinema/ui/action/ContentItemComparator;-><init>()V

    invoke-static {v2, v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    move v2, v0

    move v4, v2

    .line 49
    :goto_0
    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    array-length v6, v5

    if-ge v2, v6, :cond_1

    .line 51
    aget-object v5, v5, v4

    iget-object v5, v5, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->relativePath:Ljava/lang/String;

    iget-object v6, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    aget-object v6, v6, v2

    iget-object v6, v6, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->relativePath:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 53
    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    aget-object v5, v5, v4

    iget-object v5, v5, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->relativePath:Ljava/lang/String;

    iget-object v6, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    invoke-direct {p0, v5, v6, v4, v2}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->delete(Ljava/lang/String;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;II)V

    move v4, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 58
    :cond_1
    aget-object v2, v5, v4

    iget-object v2, v2, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->relativePath:Ljava/lang/String;

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    array-length v6, v5

    invoke-direct {p0, v2, v5, v4, v6}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->delete(Ljava/lang/String;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;II)V

    .line 60
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    array-length v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    array-length v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Integer;

    aput-object v2, v3, v0

    aput-object v4, v3, v1

    invoke-virtual {p0, v3}, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->publishProgress([Ljava/lang/Integer;)V

    .line 62
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteActionTask;->mContentResolver:Landroid/content/ContentResolver;

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    return-void
.end method
