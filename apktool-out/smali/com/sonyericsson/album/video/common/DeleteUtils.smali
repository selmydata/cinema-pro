.class public Lcom/sonyericsson/album/video/common/DeleteUtils;
.super Ljava/lang/Object;
.source "DeleteUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/common/DeleteUtils$OnDeletedListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static delete(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 2

    .line 54
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    move-result-object p1

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getVolumeName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getStorageTypeFromVolumeName(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    .line 58
    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->delete(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static deleteFromCinemaProjectData(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 3

    .line 62
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    move-result-object p1

    .line 63
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getVolumeName()Ljava/lang/String;

    move-result-object v0

    .line 64
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    .line 65
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getDisplayName()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 70
    :cond_0
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getStorageTypeFromVolumeName(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    .line 71
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectNameFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 73
    invoke-static {p0, v1, p1, v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;->delete(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I

    move-result p0

    if-lez p0, :cond_1

    const/4 v2, 0x1

    :cond_1
    :goto_0
    return v2
.end method

.method public static deleteItem(Landroid/content/Context;Lcom/sonyericsson/album/video/common/DeleteUtils$OnDeletedListener;Landroid/net/Uri;)Z
    .locals 1

    .line 38
    invoke-static {p0, p2}, Lcom/sonyericsson/album/video/common/DeleteUtils;->deleteItemInternal(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 39
    invoke-static {p0, p2}, Lcom/sonyericsson/album/video/common/DeleteUtils;->deleteFromCinemaProjectData(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 41
    invoke-interface {p1, p0, p2}, Lcom/sonyericsson/album/video/common/DeleteUtils$OnDeletedListener;->onDeleted(Landroid/content/Context;Landroid/net/Uri;)V

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static deleteItemInternal(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 0

    .line 50
    invoke-static {p0, p1}, Lcom/sonyericsson/album/video/common/DeleteUtils;->delete(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method
