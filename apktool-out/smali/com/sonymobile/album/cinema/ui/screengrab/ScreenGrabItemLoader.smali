.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;
.super Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;
.source "ScreenGrabItemLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
        ">;>;"
    }
.end annotation


# instance fields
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

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field private mUriList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            ")V"
        }
    .end annotation

    .line 49
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    invoke-direct {p0, p1, v0, p4}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 39
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mContentFlags:Ljava/util/Map;

    .line 40
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mContentRecordSettingsItems:Ljava/util/Map;

    .line 50
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mUriList:Ljava/util/List;

    .line 51
    iput-object p4, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 52
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mProjectName:Ljava/lang/String;

    return-void
.end method

.method private loadContentMetadata()V
    .locals 20

    move-object/from16 v0, p0

    .line 128
    iget-object v1, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mContentFlags:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 129
    iget-object v1, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mContentRecordSettingsItems:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 131
    new-instance v1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v2

    .line 132
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mProjectName:Ljava/lang/String;

    const/4 v8, 0x0

    iget-object v9, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v9}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->query(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    .line 133
    :goto_0
    :try_start_0
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 134
    const-string v2, "_data"

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 135
    const-string v3, "flagged"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 136
    :goto_1
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mContentFlags:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    new-instance v3, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    const-string v4, "resolution"

    .line 138
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "project_fps"

    .line 139
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "fps"

    .line 140
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v4, "look"

    .line 141
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v4, "lens"

    .line 142
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v4, "stabilizer"

    .line 143
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v4, "white_balance"

    .line 144
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v4, "temperature"

    .line 145
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v4, "ab"

    .line 146
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getFloat(Ljava/lang/String;)F

    move-result v14

    const-string v4, "gm"

    .line 147
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getFloat(Ljava/lang/String;)F

    move-result v15

    const-string v4, "iso"

    .line 148
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v16

    const-string v4, "shutter_angle"

    .line 149
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getFloat(Ljava/lang/String;)F

    move-result v17

    const-string v4, "focus"

    .line 150
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v4, "audio_level"

    .line 151
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    move-object v5, v3

    invoke-direct/range {v5 .. v19}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIFLjava/lang/String;Ljava/lang/String;)V

    .line 153
    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mContentRecordSettingsItems:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 155
    :cond_1
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return-void

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 131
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

    .line 60
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mUriList:Ljava/util/List;

    if-nez p1, :cond_0

    .line 63
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 64
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mProjectName:Ljava/lang/String;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getScreenGrabsRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 68
    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    .line 69
    const-string v0, "volume_name=? AND relative_path=?"

    goto :goto_0

    .line 70
    :cond_0
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CinemaContentFileHelper;->createSelectionForContentScheme(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    const/4 p1, 0x0

    :goto_0
    move-object v5, p1

    move-object v4, v0

    .line 74
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_IMAGES:Landroid/net/Uri;

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v7, p2

    invoke-static/range {v1 .. v7}, Landroidx/core/content/ContentResolverCompat;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/lang/Object;
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method protected readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/util/Map;
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/common/util/database/OptCursor;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 80
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 82
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v3, v4}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result v3

    if-gtz v3, :cond_0

    goto/16 :goto_1

    .line 86
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->loadContentMetadata()V

    .line 88
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 90
    const-string v3, "_id"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 91
    const-string v3, "mime_type"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 92
    const-string v3, "title"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 93
    const-string v3, "volume_name"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 94
    const-string v3, "relative_path"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 95
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SCREEN_GRABS/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "_display_name"

    .line 96
    invoke-virtual {v1, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 97
    const-string v3, "datetaken"

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 98
    const-string v7, "date_added"

    invoke-virtual {v1, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v15

    .line 99
    const-string v7, "date_modified"

    invoke-virtual {v1, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v17

    .line 100
    const-string v7, "width"

    invoke-virtual {v1, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v19

    .line 101
    const-string v7, "height"

    invoke-virtual {v1, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v20

    .line 102
    const-string v7, "_size"

    invoke-virtual {v1, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v21

    .line 103
    const-string v7, "orientation"

    invoke-virtual {v1, v7}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v22

    .line 104
    sget-object v7, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_IMAGES:Landroid/net/Uri;

    invoke-static {v7, v5, v6}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v7

    .line 105
    iget-object v13, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mContentFlags:Ljava/util/Map;

    invoke-interface {v13, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Boolean;

    if-nez v13, :cond_1

    const/4 v13, 0x0

    .line 107
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    :cond_1
    const-wide/16 v23, 0x0

    cmp-long v14, v3, v23

    if-nez v14, :cond_2

    const-wide/16 v3, 0x3e8

    mul-long v3, v3, v17

    :cond_2
    move-wide/from16 v25, v3

    .line 114
    iget-object v3, v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemLoader;->mContentRecordSettingsItems:Ljava/util/Map;

    .line 115
    invoke-interface {v3, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    .line 117
    invoke-virtual {v7}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    new-instance v14, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    move-object v4, v14

    .line 120
    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v23

    move-object v0, v14

    move-wide/from16 v13, v25

    invoke-direct/range {v4 .. v24}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;-><init>(JLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJIIIIZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V

    .line 117
    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_3
    :goto_1
    return-object v2
.end method
