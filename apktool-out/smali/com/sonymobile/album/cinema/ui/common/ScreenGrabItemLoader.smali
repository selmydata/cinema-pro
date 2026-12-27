.class public Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;
.super Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;
.source "ScreenGrabItemLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader<",
        "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
        ">;"
    }
.end annotation


# static fields
.field private static final PROJECTION:[Ljava/lang/String;

.field private static final SELECTION:Ljava/lang/String;

.field private static final SORT_ORDER:Ljava/lang/String;


# instance fields
.field private final mProjectName:Ljava/lang/String;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 36
    const-string v0, "_display_name"

    const-string v1, "orientation"

    const-string v2, "_id"

    const-string v3, "volume_name"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->PROJECTION:[Ljava/lang/String;

    .line 39
    const-string v0, "volume_name=? AND relative_path=?"

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->SELECTION:Ljava/lang/String;

    .line 41
    const-string v0, "_id DESC "

    sput-object v0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->SORT_ORDER:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 1

    .line 49
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_IMAGES:Landroid/net/Uri;

    invoke-direct {p0, p1, v0, p2}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 51
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 52
    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->mProjectName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected query(Landroid/content/Context;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;
    .locals 7

    .line 58
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 59
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->mProjectName:Ljava/lang/String;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getScreenGrabsRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 61
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, v2, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 62
    new-instance p0, Lcom/sonymobile/cinemapro/common/util/database/NullCursor;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/database/NullCursor;-><init>()V

    return-object p0

    .line 65
    :cond_0
    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object v4

    .line 67
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_IMAGES:Landroid/net/Uri;

    sget-object v2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->PROJECTION:[Ljava/lang/String;

    sget-object v3, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->SELECTION:Ljava/lang/String;

    sget-object v5, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->SORT_ORDER:Ljava/lang/String;

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Landroidx/core/content/ContentResolverCompat;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method protected readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;
    .locals 9

    .line 74
    new-instance v8, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    const/4 v6, 0x0

    const-string v7, ""

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;-><init>(JLjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    .line 76
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object v8

    .line 80
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 81
    const-string p0, "_id"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 82
    const-string p0, "volume_name"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 83
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "SCREEN_GRABS/"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 84
    const-string v0, "_display_name"

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 85
    const-string p0, "orientation"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 86
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 87
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result v5

    .line 88
    new-instance p0, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;-><init>(JLjava/lang/String;IILjava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_1
    return-object v8
.end method

.method protected bridge synthetic readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/lang/Object;
    .locals 0

    .line 27
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;->readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    move-result-object p0

    return-object p0
.end method
