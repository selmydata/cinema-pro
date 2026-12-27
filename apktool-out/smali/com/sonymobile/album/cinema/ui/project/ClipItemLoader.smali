.class Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;
.super Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;
.source "ClipItemLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
        ">;>;"
    }
.end annotation


# static fields
.field private static final SELECTION:Ljava/lang/String; = "relative_path=? AND volume_name=?"


# instance fields
.field private final mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

.field private final mContentFlags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mContentRecordSettingsItems:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;",
            ">;"
        }
    .end annotation
.end field

.field private final mProjectName:Ljava/lang/String;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 1

    .line 54
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    invoke-direct {p0, p1, v0, p3}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 43
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mContentFlags:Ljava/util/Map;

    .line 45
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mContentRecordSettingsItems:Ljava/util/Map;

    .line 55
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    .line 56
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 57
    iput-object p4, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mProjectName:Ljava/lang/String;

    return-void
.end method

.method private loadContentMetadata()V
    .locals 20

    move-object/from16 v0, p0

    .line 122
    iget-object v1, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mContentFlags:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 123
    iget-object v1, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mContentRecordSettingsItems:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 125
    new-instance v1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v2

    .line 126
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mProjectName:Ljava/lang/String;

    const/4 v8, 0x0

    iget-object v9, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->query(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    .line 127
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 128
    const-string v2, "_data"

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 129
    const-string v3, "flagged"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 130
    :goto_1
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mContentFlags:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    new-instance v3, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    const-string v4, "resolution"

    .line 132
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "project_fps"

    .line 133
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "fps"

    .line 134
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v4, "look"

    .line 135
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v4, "lens"

    .line 136
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v4, "stabilizer"

    .line 137
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v4, "white_balance"

    .line 138
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v4, "temperature"

    .line 139
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v4, "ab"

    .line 140
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getFloat(Ljava/lang/String;)F

    move-result v14

    const-string v4, "gm"

    .line 141
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getFloat(Ljava/lang/String;)F

    move-result v15

    const-string v4, "iso"

    .line 142
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v16

    const-string v4, "shutter_angle"

    .line 143
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getFloat(Ljava/lang/String;)F

    move-result v17

    const-string v4, "focus"

    .line 144
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v4, "audio_level"

    .line 145
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    move-object v5, v3

    invoke-direct/range {v5 .. v19}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIFLjava/lang/String;Ljava/lang/String;)V

    .line 147
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mContentRecordSettingsItems:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 149
    :cond_1
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return-void

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 125
    :try_start_1
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v2
.end method


# virtual methods
.method protected query(Landroid/content/Context;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;
    .locals 8

    .line 63
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mProjectName:Ljava/lang/String;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 64
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 66
    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object v5

    .line 68
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_VIDEOS:Landroid/net/Uri;

    sget-object v4, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->SELECTION:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v7, p2

    invoke-static/range {v1 .. v7}, Landroidx/core/content/ContentResolverCompat;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/lang/Object;
    .locals 0

    .line 32
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method protected readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/util/Map;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/common/util/database/OptCursor;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 75
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 77
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v3, v4}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result v3

    if-gtz v3, :cond_0

    goto/16 :goto_2

    .line 81
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->loadContentMetadata()V

    .line 83
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 85
    const-string v3, "_id"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 86
    const-string v3, "mime_type"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 87
    const-string v3, "title"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 88
    const-string v3, "volume_name"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 89
    const-string v3, "relative_path"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 90
    const-string v3, "_display_name"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 91
    const-string v3, "datetaken"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v13

    .line 92
    const-string v3, "date_modified"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v15

    .line 93
    const-string v3, "width"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v17

    .line 94
    const-string v3, "height"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v18

    .line 95
    const-string v3, "duration"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v19

    .line 96
    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_VIDEOS:Landroid/net/Uri;

    invoke-static {v3, v5, v6}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v7

    .line 97
    iget-object v3, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mContentFlags:Ljava/util/Map;

    invoke-interface {v3, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    if-nez v3, :cond_1

    const/4 v3, 0x0

    .line 99
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 103
    :cond_1
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mCacheManager:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v24, v2

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 104
    invoke-virtual {v7}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;

    if-eqz v1, :cond_2

    .line 106
    iget-object v1, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->captureRate:Ljava/lang/String;

    goto :goto_1

    .line 105
    :cond_2
    const-string v1, ""

    :goto_1
    move-object/from16 v22, v1

    .line 108
    iget-object v1, v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemLoader;->mContentRecordSettingsItems:Ljava/util/Map;

    .line 109
    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v23, v1

    check-cast v23, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    .line 111
    invoke-virtual {v7}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    move-object v4, v2

    .line 114
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v21

    invoke-direct/range {v4 .. v23}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;-><init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJIIJZLjava/lang/String;Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V

    move-object/from16 v3, v24

    .line 111
    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p1

    move-object v2, v3

    goto/16 :goto_0

    :cond_3
    move-object v3, v2

    return-object v3

    :cond_4
    :goto_2
    move-object v3, v2

    return-object v3
.end method
