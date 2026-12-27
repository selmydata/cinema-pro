.class public Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;
.super Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;
.source "FavoriteActionTask.java"


# static fields
.field private static final BULK_SIZE:I = 0xc8


# instance fields
.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private final mFlagged:Z

.field private mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public varargs constructor <init>(Landroid/content/Context;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;-><init>()V

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mContext:Landroid/content/Context;

    .line 44
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mContentResolver:Landroid/content/ContentResolver;

    .line 45
    iput-boolean p2, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mFlagged:Z

    .line 46
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 47
    iput-object p4, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    return-void
.end method

.method private update(Ljava/lang/String;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;II)V
    .locals 5

    .line 73
    array-length v0, p2

    const/16 v1, 0xc8

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v0, v0, [Landroid/content/ContentValues;

    .line 74
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectNameFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    add-int/lit8 p4, p4, -0x1

    :goto_0
    if-gt p3, p4, :cond_3

    .line 78
    rem-int/lit16 v1, p3, 0xc8

    .line 80
    aget-object v2, v0, v1

    if-nez v2, :cond_0

    .line 81
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    aput-object v2, v0, v1

    goto :goto_1

    .line 83
    :cond_0
    invoke-virtual {v2}, Landroid/content/ContentValues;->clear()V

    .line 86
    :goto_1
    aget-object v2, v0, v1

    aget-object v3, p2, p3

    iget-object v3, v3, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->displayName:Ljava/lang/String;

    const-string v4, "_data"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    aget-object v2, v0, v1

    iget-boolean v3, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mFlagged:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "flagged"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    const/16 v2, 0xc7

    if-ne v1, v2, :cond_1

    .line 89
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 90
    invoke-virtual {v1, v2, p1, v0, v3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->bulkInsert(Landroid/content/Context;Ljava/lang/String;[Landroid/content/ContentValues;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I

    goto :goto_2

    :cond_1
    if-ne p3, p4, :cond_2

    .line 92
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mContext:Landroid/content/Context;

    add-int/lit8 v1, v1, 0x1

    .line 93
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/content/ContentValues;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {v2, v3, p1, v1, v4}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->bulkInsert(Landroid/content/Context;Ljava/lang/String;[Landroid/content/ContentValues;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I

    :cond_2
    :goto_2
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method


# virtual methods
.method protected doInBackground()V
    .locals 4

    .line 54
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/ContentItemComparator;

    invoke-direct {v1}, Lcom/sonymobile/album/cinema/ui/action/ContentItemComparator;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    const/4 v0, 0x0

    move v1, v0

    .line 58
    :goto_0
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    array-length v3, v2

    if-ge v0, v3, :cond_1

    .line 60
    aget-object v2, v2, v1

    iget-object v2, v2, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->relativePath:Ljava/lang/String;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    aget-object v3, v3, v0

    iget-object v3, v3, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->relativePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 62
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    aget-object v2, v2, v1

    iget-object v2, v2, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->relativePath:Ljava/lang/String;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    invoke-direct {p0, v2, v3, v1, v0}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->update(Ljava/lang/String;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;II)V

    move v1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 67
    :cond_1
    aget-object v0, v2, v1

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->relativePath:Ljava/lang/String;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mItems:[Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    array-length v3, v2

    invoke-direct {p0, v0, v2, v1, v3}, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->update(Ljava/lang/String;[Lcom/sonymobile/album/cinema/ui/common/ContentItem;II)V

    .line 69
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/FavoriteActionTask;->mContentResolver:Landroid/content/ContentResolver;

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    return-void
.end method
