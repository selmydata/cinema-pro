.class public Lcom/sonyericsson/album/video/database/CinemaFlagUpdateTask;
.super Ljava/lang/Object;
.source "CinemaFlagUpdateTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/video/database/CinemaFlagUpdateTask;->mContext:Landroid/content/Context;

    .line 26
    iput-object p2, p0, Lcom/sonyericsson/album/video/database/CinemaFlagUpdateTask;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 31
    iget-object v0, p0, Lcom/sonyericsson/album/video/database/CinemaFlagUpdateTask;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    if-nez v0, :cond_0

    return-void

    .line 35
    :cond_0
    iget-object v1, p0, Lcom/sonyericsson/album/video/database/CinemaFlagUpdateTask;->mContext:Landroid/content/Context;

    .line 36
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    move-result-object v0

    .line 38
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getVolumeName()Ljava/lang/String;

    move-result-object v1

    .line 39
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    .line 40
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_2

    if-eqz v2, :cond_2

    if-nez v0, :cond_1

    goto :goto_0

    .line 45
    :cond_1
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getStorageTypeFromVolumeName(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    .line 46
    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectNameFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 47
    iget-object v3, p0, Lcom/sonyericsson/album/video/database/CinemaFlagUpdateTask;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v3}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getCinemaFlagged()Z

    move-result v3

    .line 49
    iget-object p0, p0, Lcom/sonyericsson/album/video/database/CinemaFlagUpdateTask;->mContext:Landroid/content/Context;

    .line 50
    invoke-static {p0, v2, v0, v3, v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;->setFlagged(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;)Ljava/lang/Integer;

    :cond_2
    :goto_0
    return-void
.end method
