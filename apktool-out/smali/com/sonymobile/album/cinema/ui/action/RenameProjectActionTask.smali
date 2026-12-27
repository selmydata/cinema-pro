.class public Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;
.super Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;
.source "RenameProjectActionTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;
    }
.end annotation


# static fields
.field private static final DELAY_TIME:I = 0x3e8


# instance fields
.field private final mCallBack:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;

.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private mDirectoryMonitoringThread:Landroid/os/HandlerThread;

.field private final mHandler:Landroid/os/Handler;

.field private mParams:[Ljava/lang/String;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallBack(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mCallBack:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDirectoryMonitoringThread(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)Landroid/os/HandlerThread;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mDirectoryMonitoringThread:Landroid/os/HandlerThread;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyFinished(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->notifyFinished()V

    return-void
.end method

.method public varargs constructor <init>(Landroid/content/Context;Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;[Ljava/lang/String;)V
    .locals 3

    .line 64
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;-><init>()V

    .line 58
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "directory_monitoring"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mDirectoryMonitoringThread:Landroid/os/HandlerThread;

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContentResolver:Landroid/content/ContentResolver;

    .line 67
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mHandler:Landroid/os/Handler;

    .line 68
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mCallBack:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;

    .line 69
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 70
    iput-object p4, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mParams:[Ljava/lang/String;

    return-void
.end method

.method private deletePrivateDb(Ljava/lang/String;)V
    .locals 2

    .line 225
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 226
    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getPrivateDatabaseDirectoryPath(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 227
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->deletePrivateDatabase(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private notifyFailed()V
    .locals 2

    .line 123
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$2;-><init>(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private notifyFinished()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$3;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$3;-><init>(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private renameFile(JLcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;Ljava/lang/String;)Z
    .locals 11

    .line 186
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    .line 187
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 188
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getRelativePath()Ljava/lang/String;

    move-result-object p3

    .line 187
    invoke-static {v1, v2, p3}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->getDocumentUri(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    .line 189
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    invoke-static {v1, p3, p4}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->rename(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p3

    const/4 v1, 0x0

    if-nez p3, :cond_0

    return v1

    .line 194
    :cond_0
    invoke-static {v0, p4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_4

    .line 195
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "_data="

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 196
    invoke-static {v0}, Landroid/database/DatabaseUtils;->sqlEscapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 197
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 198
    new-instance v10, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 199
    const-string v4, ""

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v6, p3

    invoke-virtual/range {v2 .. v9}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->query(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;

    move-result-object v2

    invoke-direct {v10, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    .line 201
    :goto_0
    :try_start_0
    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_3

    move v2, v1

    .line 202
    :goto_1
    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getColumnCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 203
    invoke-virtual {v10, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getColumnName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const-wide/16 v2, 0x1

    cmp-long v2, p1, v2

    if-nez v2, :cond_2

    .line 207
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SCREEN_GRABS/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    .line 210
    :cond_2
    const-string v2, "_data"

    invoke-virtual {v0, v2, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 212
    :cond_3
    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    .line 214
    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result p1

    if-lez p1, :cond_4

    .line 215
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 216
    const-string v4, ""

    move-object v5, v0

    move-object v6, p3

    invoke-virtual/range {v2 .. v8}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->update(Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 198
    :try_start_1
    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    :cond_4
    :goto_3
    const/4 p0, 0x1

    return p0
.end method

.method private renameFinalFilms(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 13

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MOV_CINEMA_FINAL_FILMS_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 145
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 147
    const-string v1, "_id"

    const-string v2, "media_type"

    const-string v3, "volume_name"

    const-string v4, "relative_path"

    const-string v5, "_display_name"

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v8

    .line 153
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "*"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    .line 155
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    iget-object v6, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContentResolver:Landroid/content/ContentResolver;

    sget-object v7, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    const/4 v11, 0x0

    .line 156
    const-string v9, "volume_name=? AND _display_name GLOB ? "

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    .line 157
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 158
    new-instance v1, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    invoke-direct {v1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;-><init>()V

    .line 159
    invoke-virtual {v0, v5}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v7, 0x0

    if-nez v6, :cond_1

    .line 181
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return v7

    .line 165
    :cond_1
    :try_start_1
    invoke-virtual {v6, p1, p2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 167
    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    const-wide/16 v11, 0x1

    cmp-long v9, v9, v11

    if-nez v9, :cond_2

    .line 168
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "SCREEN_GRABS/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 171
    :cond_2
    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    .line 172
    invoke-virtual {v0, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->setVolumeName(Ljava/lang/String;)V

    .line 173
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 174
    invoke-virtual {v0, v5}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 173
    invoke-virtual {v1, v11}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->setRelativePath(Ljava/lang/String;)V

    .line 175
    invoke-virtual {v1, v6}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->setDisplayName(Ljava/lang/String;)V

    .line 177
    invoke-direct {p0, v9, v10, v1, v8}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->renameFile(JLcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;Ljava/lang/String;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_0

    .line 181
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return v7

    :cond_3
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    .line 155
    :try_start_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method


# virtual methods
.method protected doInBackground()V
    .locals 9

    .line 76
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mParams:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x2

    if-lt v1, v2, :cond_5

    array-length v0, v0

    rem-int/2addr v0, v2

    if-nez v0, :cond_5

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v3, v1

    move-object v1, v0

    .line 82
    :goto_0
    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mParams:[Ljava/lang/String;

    array-length v5, v4

    div-int/2addr v5, v2

    if-ge v3, v5, :cond_0

    mul-int/lit8 v0, v3, 0x2

    .line 84
    aget-object v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    .line 85
    aget-object v0, v4, v0

    add-int/lit8 v3, v3, 0x1

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_4

    if-nez v1, :cond_1

    goto :goto_1

    .line 93
    :cond_1
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 94
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 96
    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mDirectoryMonitoringThread:Landroid/os/HandlerThread;

    invoke-virtual {v4}, Landroid/os/HandlerThread;->start()V

    .line 97
    new-instance v4, Landroid/os/Handler;

    iget-object v5, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mDirectoryMonitoringThread:Landroid/os/HandlerThread;

    .line 98
    invoke-virtual {v5}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 99
    new-instance v5, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;

    invoke-direct {v5, p0, v3, v4}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;-><init>(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;Ljava/lang/String;Landroid/os/Handler;)V

    const-wide/16 v6, 0x3e8

    invoke-virtual {v4, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 110
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v3, v4, v2}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->getDocumentUri(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 111
    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->mContext:Landroid/content/Context;

    invoke-static {v3, v2, v1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->rename(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_2

    .line 112
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->notifyFailed()V

    return-void

    .line 115
    :cond_2
    invoke-direct {p0, v0, v1}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->renameFinalFilms(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 116
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->notifyFailed()V

    return-void

    .line 119
    :cond_3
    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->deletePrivateDb(Ljava/lang/String;)V

    return-void

    .line 89
    :cond_4
    :goto_1
    const-string p0, "Project name is not set"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 77
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method
