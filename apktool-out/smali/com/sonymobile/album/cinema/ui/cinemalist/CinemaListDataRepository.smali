.class public Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;
.super Ljava/lang/Object;
.source "CinemaListDataRepository.java"


# static fields
.field private static final SELECTION:Ljava/lang/String; = "relative_path=?"

.field private static final SORT_ORDER:Ljava/lang/String; = "datetaken DESC ,_display_name"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getVolumeNameArgs(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)[Ljava/lang/String;
    .locals 7

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 66
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    .line 67
    invoke-static {v4, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 68
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 69
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\'"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 73
    :cond_1
    new-array p0, v2, [Ljava/lang/String;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public static query(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;
    .locals 9

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "volume_name IN ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ","

    .line 45
    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->getVolumeNameArgs(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, " AND "

    sget-object v1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->SELECTION:Ljava/lang/String;

    .line 44
    invoke-static {p1, v0, v1}, Lcom/sonymobile/cinemapro/common/util/database/SqlOps;->concat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 46
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath()Ljava/lang/String;

    move-result-object p1

    .line 47
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v6

    .line 48
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 49
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_VIDEOS:Landroid/net/Uri;

    const/4 v4, 0x0

    sget-object v7, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->SORT_ORDER:Ljava/lang/String;

    move-object v8, p2

    invoke-static/range {v2 .. v8}, Landroidx/core/content/ContentResolverCompat;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    return-object p1
.end method

.method public static queryScreenGrab(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;
    .locals 9

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "volume_name IN ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ","

    .line 56
    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->getVolumeNameArgs(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, " AND "

    sget-object v1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->SELECTION:Ljava/lang/String;

    .line 55
    invoke-static {p1, v0, v1}, Lcom/sonymobile/cinemapro/common/util/database/SqlOps;->concat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 57
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath()Ljava/lang/String;

    move-result-object p1

    .line 58
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v6

    .line 59
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 60
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_IMAGES:Landroid/net/Uri;

    const/4 v4, 0x0

    sget-object v7, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->SORT_ORDER:Ljava/lang/String;

    move-object v8, p2

    invoke-static/range {v2 .. v8}, Landroidx/core/content/ContentResolverCompat;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    return-object p1
.end method
