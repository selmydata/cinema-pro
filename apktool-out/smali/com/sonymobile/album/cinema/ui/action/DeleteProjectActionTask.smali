.class public Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;
.super Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;
.source "DeleteProjectActionTask.java"


# static fields
.field private static final IMAGE_SELECTION:Ljava/lang/String; = "(media_type=1 AND volume_name=? AND relative_path=?)"

.field private static final PROJECTION:[Ljava/lang/String;

.field private static final SELECTION:Ljava/lang/String; = "(media_type=3 AND volume_name=? AND relative_path=?) OR (media_type=1 AND volume_name=? AND relative_path=?)"

.field private static final VIDEO_SELECTION:Ljava/lang/String; = "(media_type=3 AND volume_name=? AND relative_path=?)"


# instance fields
.field private mContentResolver:Landroid/content/ContentResolver;

.field private mContext:Landroid/content/Context;

.field private mProjectName:Ljava/lang/String;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-string v0, "_id"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContentResolver:Landroid/content/ContentResolver;

    .line 57
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 58
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mProjectName:Ljava/lang/String;

    return-void
.end method

.method private getDeleteUriList(Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 119
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 121
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 122
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getScreenGrabsRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v1, v2, v1, p1}, [Ljava/lang/String;

    move-result-object v7

    .line 124
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    sget-object v5, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->PROJECTION:[Ljava/lang/String;

    const-string v6, "(media_type=3 AND volume_name=? AND relative_path=?) OR (media_type=1 AND volume_name=? AND relative_path=?)"

    const/4 v8, 0x0

    .line 125
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 126
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result p1

    if-gtz p1, :cond_0

    goto :goto_2

    .line 129
    :cond_0
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 130
    const-string p1, "_id"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    .line 131
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    invoke-static {p1, v1, v2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    .line 132
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    if-eqz p0, :cond_2

    .line 134
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_2
    return-object v0

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_3

    .line 124
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw p1

    :cond_4
    :goto_2
    if-eqz p0, :cond_5

    .line 134
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_5
    return-object v0
.end method


# virtual methods
.method protected doInBackground()V
    .locals 11

    .line 63
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mProjectName:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 70
    :cond_0
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 71
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, v2, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->getDocumentUri(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 73
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 75
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mProjectName:Ljava/lang/String;

    .line 76
    invoke-static {v3, v4, v5}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getPrivateDatabaseDirectoryPath(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 77
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v4

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v5, v3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->deletePrivateDatabase(Landroid/content/Context;Ljava/lang/String;)V

    .line 80
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".content_info.db"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 81
    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v4, v5, v3}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 82
    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v4, v5, v3}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->delete(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 83
    const-string v3, "Failed to delete content info db."

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 87
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".project_info"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 88
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v3, v4, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 89
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v3, v4, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->delete(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 90
    const-string v0, "Failed to delete project info file."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 95
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mProjectName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->getDeleteUriList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 96
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    .line 97
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Integer;

    aput-object v5, v8, v4

    const/4 v5, 0x1

    aput-object v6, v8, v5

    invoke-virtual {p0, v8}, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->publishProgress([Ljava/lang/Integer;)V

    .line 100
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v6, v4

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/Uri;

    .line 101
    iget-object v9, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContentResolver:Landroid/content/ContentResolver;

    invoke-virtual {v9, v8, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Landroid/os/Bundle;)I

    move-result v9

    if-ge v9, v5, :cond_3

    .line 103
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Failed to delete content. uri = "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :cond_3
    add-int/2addr v6, v5

    .line 105
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v10, v7, [Ljava/lang/Integer;

    aput-object v8, v10, v4

    aput-object v9, v10, v5

    invoke-virtual {p0, v10}, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->publishProgress([Ljava/lang/Integer;)V

    goto :goto_0

    .line 109
    :cond_4
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->delete(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 110
    const-string v0, "Failed to delete project directory."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 113
    :cond_5
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/DeleteProjectActionTask;->mContentResolver:Landroid/content/ContentResolver;

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    invoke-virtual {p0, v0, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    return-void
.end method
