.class public Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;
.super Ljava/lang/Object;
.source "ExternalDataGetCallable.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;",
        ">;"
    }
.end annotation


# static fields
.field private static final NO_IX:I = -0x1

.field private static final PROJECTION:[Ljava/lang/String;


# instance fields
.field private final mContentUri:Landroid/net/Uri;

.field private final mContext:Landroid/content/Context;

.field private final mResolver:Landroid/content/ContentResolver;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 41
    const-string v10, "width"

    const-string v11, "height"

    const-string v0, "_id"

    const-string v1, "bookmark"

    const-string v2, "title"

    const-string v3, "mime_type"

    const-string v4, "_size"

    const-string v5, "duration"

    const-string v6, "volume_name"

    const-string v7, "relative_path"

    const-string v8, "_display_name"

    const-string v9, "datetaken"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 67
    iput-object p1, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContext:Landroid/content/Context;

    .line 68
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mResolver:Landroid/content/ContentResolver;

    .line 69
    iput-object p2, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContentUri:Landroid/net/Uri;

    return-void

    .line 65
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "context, uri, should not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getFileNameFromUri()Ljava/lang/String;
    .locals 3

    .line 171
    iget-object v0, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContentUri:Landroid/net/Uri;

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getDisplayNameMediaItem(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    .line 172
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 175
    :cond_0
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    return-object v1

    :cond_1
    const/4 v1, 0x0

    .line 179
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getInt(Landroid/database/Cursor;Ljava/lang/String;I)I
    .locals 0

    .line 159
    invoke-interface {p1}, Landroid/database/Cursor;->isClosed()Z

    move-result p0

    if-eqz p0, :cond_0

    return p3

    .line 163
    :cond_0
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    if-gez p0, :cond_1

    return p3

    .line 167
    :cond_1
    invoke-interface {p1, p0}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    return p0
.end method

.method private isCameraContent(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)Z
    .locals 1

    .line 149
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 151
    iget-object v0, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContext:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    move-result-object p1

    .line 153
    iget-object p0, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->isDcimFolder(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private loadAndSetContentMetadata(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 18

    move-object/from16 v0, p4

    .line 184
    new-instance v1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v2

    move-object/from16 v3, p0

    iget-object v3, v3, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContext:Landroid/content/Context;

    filled-new-array/range {p3 .. p3}, [Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v5, 0x0

    .line 185
    const-string v6, "_data=?"

    move-object/from16 v4, p1

    move-object/from16 v9, p2

    invoke-virtual/range {v2 .. v9}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->query(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    .line 187
    :try_start_0
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 188
    const-string v2, "flagged"

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 189
    :goto_0
    invoke-virtual {v0, v2}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setCinemaFlagged(Z)V

    .line 190
    new-instance v2, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    const-string v3, "resolution"

    .line 192
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v3, "project_fps"

    .line 193
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "fps"

    .line 194
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v3, "look"

    .line 195
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v3, "lens"

    .line 196
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v3, "stabilizer"

    .line 197
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v3, "white_balance"

    .line 198
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v3, "temperature"

    .line 199
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v3, "ab"

    .line 200
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getFloat(Ljava/lang/String;)F

    move-result v12

    const-string v3, "gm"

    .line 201
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getFloat(Ljava/lang/String;)F

    move-result v13

    const-string v3, "iso"

    .line 202
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v14

    const-string v3, "shutter_angle"

    .line 203
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getFloat(Ljava/lang/String;)F

    move-result v15

    const-string v3, "focus"

    .line 204
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    const-string v3, "audio_level"

    .line 205
    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    move-object v3, v2

    invoke-direct/range {v3 .. v17}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIFLjava/lang/String;Ljava/lang/String;)V

    .line 207
    invoke-virtual {v0, v2}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setContentRecordSettingsItem(Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    :cond_1
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return-void

    :catchall_0
    move-exception v0

    move-object v2, v0

    .line 184
    :try_start_1
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
.end method

.method private setVideoMetadata(Landroid/net/Uri;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 10

    .line 89
    invoke-direct {p0, p2}, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->isCameraContent(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)Z

    move-result v0

    .line 91
    iget-object v1, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mResolver:Landroid/content/ContentResolver;

    sget-object v3, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->PROJECTION:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 96
    :try_start_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 97
    const-string v1, "duration"

    .line 98
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 97
    invoke-virtual {p2, v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setDuration(I)V

    .line 99
    const-string v1, "title"

    .line 100
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 99
    invoke-virtual {p2, v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setTitle(Ljava/lang/String;)V

    .line 101
    const-string v1, "mime_type"

    .line 102
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 101
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setMimeType(Ljava/lang/String;)V

    .line 103
    const-string v1, "width"

    invoke-direct {p0, p1, v1, v2}, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->getInt(Landroid/database/Cursor;Ljava/lang/String;I)I

    move-result v1

    .line 104
    invoke-virtual {p2, v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setWidth(I)V

    .line 105
    invoke-virtual {p2, v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setOriginalWidth(I)V

    .line 106
    const-string v1, "height"

    invoke-direct {p0, p1, v1, v2}, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->getInt(Landroid/database/Cursor;Ljava/lang/String;I)I

    move-result v1

    .line 107
    invoke-virtual {p2, v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setHeight(I)V

    .line 108
    invoke-virtual {p2, v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setOriginalHeight(I)V

    .line 109
    const-string v1, "datetaken"

    .line 110
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    .line 109
    invoke-virtual {p2, v3, v4}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setDateTaken(J)V

    .line 111
    const-string v1, "_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    .line 112
    const-string v1, "volume_name"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 113
    invoke-virtual {p2, v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setVolumeName(Ljava/lang/String;)V

    .line 114
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getStorageTypeFromVolumeName(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    .line 115
    const-string v5, "relative_path"

    .line 116
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 117
    const-string v6, "_display_name"

    .line 118
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 119
    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectNameFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 121
    invoke-virtual {p2, v5}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setRelativePath(Ljava/lang/String;)V

    .line 122
    invoke-virtual {p2, v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setIsCameraContent(Z)V

    .line 123
    invoke-virtual {p2, v2}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setIsPreloadContent(Z)V

    const-wide/16 v8, -0x1

    cmp-long v0, v3, v8

    if-lez v0, :cond_0

    .line 125
    sget-object v0, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    .line 126
    invoke-static {v0, v3, v4}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 125
    invoke-virtual {p2, v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setMediaStoreUri(Landroid/net/Uri;)V

    .line 128
    :cond_0
    invoke-direct {p0, v7, v1, v6, p2}, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->loadAndSetContentMetadata(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    .line 137
    :cond_1
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    if-nez v2, :cond_3

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 135
    :try_start_1
    const-string v1, "Exception occurred while querying media store"

    invoke-static {v1, v0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 137
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_1

    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 138
    throw p0

    .line 142
    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->getFileNameFromUri()Ljava/lang/String;

    move-result-object p0

    .line 143
    invoke-virtual {p2, p0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setTitle(Ljava/lang/String;)V

    :cond_3
    return-void
.end method


# virtual methods
.method public call()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;
    .locals 0

    .line 74
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->getDataSync()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->call()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object p0

    return-object p0
.end method

.method public getDataSync()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;
    .locals 2

    .line 78
    new-instance v0, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-direct {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;-><init>()V

    .line 79
    iget-object v1, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContentUri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setContentUri(Landroid/net/Uri;)V

    .line 81
    iget-object v1, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContentUri:Landroid/net/Uri;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->isMediaUri(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 82
    iget-object v1, p0, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->mContentUri:Landroid/net/Uri;

    invoke-direct {p0, v1, v0}, Lcom/sonyericsson/album/video/database/ExternalDataGetCallable;->setVideoMetadata(Landroid/net/Uri;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    :cond_0
    return-object v0
.end method
