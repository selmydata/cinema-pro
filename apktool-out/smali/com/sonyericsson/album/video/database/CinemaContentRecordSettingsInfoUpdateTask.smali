.class public final Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;
.super Ljava/lang/Object;
.source "CinemaContentRecordSettingsInfoUpdateTask.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCinemaContentRecordSettingsInfoUpdateTask.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CinemaContentRecordSettingsInfoUpdateTask.kt\ncom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,40:1\n1#2:41\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010\t\u001a\u00020\nH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;",
        "Ljava/lang/Runnable;",
        "context",
        "Landroid/content/Context;",
        "metadata",
        "Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;",
        "dstFileUri",
        "Landroid/net/Uri;",
        "(Landroid/content/Context;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;Landroid/net/Uri;)V",
        "run",
        "",
        "video-player_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final dstFileUri:Landroid/net/Uri;

.field private final metadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;Landroid/net/Uri;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "metadata"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dstFileUri"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p2, p0, Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;->metadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    .line 17
    iput-object p3, p0, Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;->dstFileUri:Landroid/net/Uri;

    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "getApplicationContext(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 22
    iget-object v0, p0, Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;->metadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 24
    :cond_0
    iget-object v1, p0, Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;->dstFileUri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v1

    check-cast v3, Ljava/lang/CharSequence;

    const-string v1, "/"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 26
    iget-object v2, p0, Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;->context:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    move-result-object v0

    const-string v2, "getCinemaMediaItems(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getVolumeName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    return-void

    .line 28
    :cond_1
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getRelativePath()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    return-void

    .line 29
    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    return-void

    .line 31
    :cond_3
    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getStorageTypeFromVolumeName(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    .line 32
    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectNameFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 34
    sget-object v4, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;

    .line 35
    iget-object v4, p0, Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;->context:Landroid/content/Context;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4, v3, v0, v2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;->getContentRecordSettings(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 36
    iget-object p0, p0, Lcom/sonyericsson/album/video/database/CinemaContentRecordSettingsInfoUpdateTask;->context:Landroid/content/Context;

    invoke-static {p0, v3, v1, v0, v2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;->setContentRecordSettings(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Ljava/lang/Integer;

    :cond_4
    return-void
.end method
