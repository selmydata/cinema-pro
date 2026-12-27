.class Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;
.super Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;
.source "CinemaItemLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
        ">;>;"
    }
.end annotation


# instance fields
.field private final mProjectName:Ljava/lang/String;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 1

    .line 38
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    invoke-direct {p0, p1, v0, p2}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 39
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 40
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->mProjectName:Ljava/lang/String;

    return-void
.end method

.method private getFlaggedContents()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 87
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 89
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->query()Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object p0

    .line 90
    :goto_0
    :try_start_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 91
    const-string v1, "_data"

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    .line 93
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_2

    .line 89
    :try_start_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0
.end method

.method private query()Lcom/sonymobile/cinemapro/common/util/database/OptCursor;
    .locals 8

    .line 99
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v0

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->mProjectName:Ljava/lang/String;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v3, 0x0

    const-string v4, "flagged=1"

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v7}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->query(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;

    move-result-object p0

    .line 102
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    return-object v0
.end method


# virtual methods
.method protected query(Landroid/content/Context;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;
    .locals 2

    .line 46
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    invoke-static {p1, v0, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->query(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/lang/Object;
    .locals 0

    .line 31
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method protected readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/util/Map;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/common/util/database/OptCursor;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    .line 52
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 54
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->getContext()Landroid/content/Context;

    move-result-object v2

    move-object/from16 v3, p0

    iget-object v4, v3, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v2, v4}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result v2

    if-gtz v2, :cond_0

    goto :goto_1

    .line 58
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;->getFlaggedContents()Ljava/util/Set;

    move-result-object v2

    .line 60
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 62
    const-string v3, "_id"

    invoke-virtual {v0, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    move-wide v5, v3

    .line 64
    const-string v7, "mime_type"

    invoke-virtual {v0, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 65
    const-string v7, "title"

    invoke-virtual {v0, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 66
    const-string v7, "volume_name"

    invoke-virtual {v0, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 67
    const-string v7, "relative_path"

    invoke-virtual {v0, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 68
    const-string v7, "_display_name"

    invoke-virtual {v0, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object v10, v7

    .line 69
    const-string v13, "datetaken"

    invoke-virtual {v0, v13}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    .line 70
    const-string v15, "date_modified"

    invoke-virtual {v0, v15}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v15

    move-object/from16 p0, v7

    .line 71
    const-string v7, "width"

    invoke-virtual {v0, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 72
    const-string v7, "height"

    invoke-virtual {v0, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 73
    const-string v7, "duration"

    invoke-virtual {v0, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v19

    .line 74
    sget-object v7, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_VIDEOS:Landroid/net/Uri;

    invoke-static {v7, v3, v4}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v3

    move-object/from16 v4, p0

    move-object v7, v3

    .line 75
    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v21

    .line 77
    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;

    move-object/from16 p0, v4

    const/16 v22, 0x0

    invoke-direct/range {v4 .. v22}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;-><init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJIIJZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    :goto_1
    return-object v1
.end method
