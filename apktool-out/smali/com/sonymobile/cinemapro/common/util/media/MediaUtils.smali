.class public Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;
.super Ljava/lang/Object;
.source "MediaUtils.java"


# static fields
.field private static final EXTERNAL:Ljava/lang/String; = "external"

.field public static final INVALID_ID:J = -0x1L

.field public static final MIMETYPE_VIDEO:Ljava/lang/String; = "video/"

.field private static final SELECTION:Ljava/lang/String; = "(volume_name=? AND relative_path=? AND _display_name=?)"

.field public static final URI_FILES:Landroid/net/Uri;

.field public static final URI_IMAGES:Landroid/net/Uri;

.field public static final URI_VIDEOS:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 61
    const-string v0, "external"

    invoke-static {v0}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    .line 68
    invoke-static {v0}, Landroid/provider/MediaStore$Images$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_IMAGES:Landroid/net/Uri;

    .line 75
    invoke-static {v0}, Landroid/provider/MediaStore$Video$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_VIDEOS:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calculatePlayRefreshRate(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;Landroid/net/Uri;)Ljava/lang/Float;
    .locals 4

    if-eqz p1, :cond_0

    .line 315
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getProjectFps()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->getIntValue(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    .line 319
    :cond_0
    invoke-static {p0, p2}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getVideoFpsFromFile(Landroid/content/Context;Landroid/net/Uri;)I

    move-result p1

    :goto_0
    int-to-float p1, p1

    .line 323
    const-string p2, "display"

    .line 324
    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    const/4 p2, 0x0

    .line 325
    invoke-virtual {p0, p2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p0

    .line 326
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    .line 328
    array-length v0, p0

    const/4 v1, 0x0

    if-lez v0, :cond_4

    .line 329
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 331
    array-length v2, p0

    :goto_1
    if-ge p2, v2, :cond_1

    aget-object v3, p0, p2

    .line 332
    invoke-virtual {v3}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 334
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 338
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    .line 339
    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float v2, v2, p1

    if-lez v2, :cond_2

    move-object v1, p2

    :cond_3
    if-nez v1, :cond_4

    .line 345
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Ljava/lang/Float;

    :cond_4
    return-object v1
.end method

.method public static deleteVideoFile(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 3

    .line 224
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 225
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 226
    const-string v1, "android:query-arg-match-pending"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 228
    invoke-virtual {p0, p1, v0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Landroid/os/Bundle;)I

    move-result p0

    if-eq p0, v2, :cond_0

    .line 230
    const-string p0, "Unable to delete file."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 234
    :cond_0
    const-string p0, "outputFile delete success"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method

.method public static deleteVideoFile(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 5

    .line 187
    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 188
    const-string v0, "Unable to delete file."

    if-nez p1, :cond_0

    .line 189
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 193
    :cond_0
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    .line 194
    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    .line 195
    invoke-virtual {p2, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 193
    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 196
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    .line 197
    invoke-virtual {p2, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v3

    .line 196
    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 198
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 200
    invoke-static {p1}, Landroid/provider/MediaStore$Video$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 203
    filled-new-array {v1, p2}, [Ljava/lang/String;

    move-result-object p2

    .line 204
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 205
    const-string v2, "android:query-arg-sql-selection"

    const-string v4, "relative_path LIKE ?  AND _display_name LIKE ? "

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    const-string v2, "android:query-arg-sql-selection-args"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 207
    const-string p2, "android:query-arg-match-pending"

    invoke-virtual {v1, p2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 208
    invoke-virtual {p0, p1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Landroid/os/Bundle;)I

    move-result p0

    if-eq p0, v3, :cond_1

    .line 210
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 214
    :cond_1
    const-string p0, "outputFile delete success"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method

.method public static getAbsolutePathFromContentUri(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    .line 293
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    move-result-object p1

    .line 294
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getVolumeName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolumePathFromVolumeName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 296
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getVolumeName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 297
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getRelativePath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 301
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getRelativePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getDisplayName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;
    .locals 2

    .line 150
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;-><init>()V

    .line 151
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->isMediaItemUri(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 152
    new-instance v1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    .line 153
    :try_start_0
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 154
    const-string p0, "volume_name"

    invoke-virtual {v1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->setVolumeName(Ljava/lang/String;)V

    .line 155
    const-string p0, "relative_path"

    invoke-virtual {v1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->setRelativePath(Ljava/lang/String;)V

    .line 156
    const-string p0, "_display_name"

    invoke-virtual {v1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->setDisplayName(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 158
    :cond_0
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 152
    :try_start_1
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0

    :cond_1
    :goto_1
    return-object v0
.end method

.method public static getDisplayNameMediaItem(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    .line 137
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->isMediaItemUri(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 138
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    .line 139
    :try_start_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 140
    const-string p0, "_display_name"

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 142
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return-object p0

    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 138
    :try_start_1
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0

    :cond_1
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getMediaItemContentUri(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .locals 7

    .line 107
    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 112
    :cond_0
    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object v5

    .line 113
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object p0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    const-string p2, "_id"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "(volume_name=? AND relative_path=? AND _display_name=?)"

    const/4 v6, 0x0

    move-object v2, p0

    .line 114
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p3

    invoke-direct {p1, p3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    .line 115
    :try_start_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 116
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide p2

    invoke-static {p0, p2, p3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return-object p0

    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return-object v0

    :catchall_0
    move-exception p0

    .line 113
    :try_start_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method public static getMediaUri(I)Landroid/net/Uri;
    .locals 2

    const/4 v0, 0x1

    .line 170
    const-string v1, "external"

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    .line 176
    invoke-static {v1}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0

    .line 174
    :cond_0
    invoke-static {v1}, Landroid/provider/MediaStore$Video$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0

    .line 172
    :cond_1
    invoke-static {v1}, Landroid/provider/MediaStore$Images$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static getSizeMediaItem(Landroid/content/Context;Landroid/net/Uri;)J
    .locals 1

    .line 125
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->isMediaItemUri(Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 126
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    .line 127
    :try_start_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 128
    const-string p0, "_size"

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return-wide p0

    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 126
    :try_start_1
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0

    :cond_1
    :goto_1
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private static getVideoFpsFromFile(Landroid/content/Context;Landroid/net/Uri;)I
    .locals 9

    .line 359
    const-string v0, "frame-rate"

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "r"

    .line 360
    invoke-virtual {p0, p1, v2}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p0

    .line 361
    new-instance v8, Landroid/media/MediaExtractor;

    invoke-direct {v8}, Landroid/media/MediaExtractor;-><init>()V

    if-eqz p0, :cond_1

    .line 364
    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v4

    invoke-virtual {p0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v6

    move-object v2, v8

    .line 363
    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 365
    invoke-virtual {v8}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result p0

    move v2, v1

    :goto_0
    if-ge v2, p0, :cond_1

    .line 367
    invoke-virtual {v8, v2}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v3

    .line 368
    const-string v4, "mime"

    invoke-virtual {v3, v4}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "video/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 369
    invoke-virtual {v3, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 370
    invoke-virtual {v3, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 378
    const-string p1, "Failed to set data source"

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :catch_1
    move-exception p0

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Fail to find file with Uri "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    return v1
.end method

.method public static insertVideoMedia(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .line 247
    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 252
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 253
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 254
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    const-string p3, "mime_type"

    const-string v1, "video/mp4"

    invoke-virtual {v0, p3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    const-string p3, "relative_path"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    .line 257
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "is_pending"

    invoke-virtual {v0, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 259
    invoke-static {p1}, Landroid/provider/MediaStore$Video$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 260
    invoke-virtual {p0, p1, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static isMediaItemUri(Landroid/net/Uri;)Z
    .locals 5

    const/4 v0, 0x0

    .line 88
    :try_start_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->isMediaUri(Landroid/net/Uri;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/16 v3, -0x1

    cmp-long p0, v1, v3

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method public static isMediaUri(Landroid/net/Uri;)Z
    .locals 2

    if-eqz p0, :cond_0

    .line 82
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "content"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {p0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object p0

    const-string v0, "media"

    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static releasePending(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 4

    .line 269
    const-string v0, "Release pending failed. "

    if-eqz p1, :cond_0

    .line 270
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const/4 v2, 0x0

    .line 271
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "is_pending"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 273
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v1, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 279
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 276
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method
