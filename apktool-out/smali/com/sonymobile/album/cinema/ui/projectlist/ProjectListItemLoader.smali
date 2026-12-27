.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemLoader;
.super Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;
.source "ProjectListItemLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
        ">;>;"
    }
.end annotation


# instance fields
.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    .line 29
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    invoke-direct {p0, p1, v0, p2}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 30
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method


# virtual methods
.method protected query(Landroid/content/Context;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemLoader;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->query(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZLandroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/lang/Object;
    .locals 0

    .line 24
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemLoader;->readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method protected readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/util/Map;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/common/util/database/OptCursor;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;",
            ">;"
        }
    .end annotation

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 43
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemLoader;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p0

    if-nez p0, :cond_0

    return-object v0

    .line 47
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 49
    const-string p0, "latest_data_id"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 50
    const-string p0, "project_bucket_name"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 51
    const-string p0, "project_bucket_display_name"

    .line 52
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 53
    const-string p0, "project_volume_name"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 54
    const-string p0, "latest_data_mime_type"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 55
    const-string p0, "latest_data_orientation"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 56
    const-string p0, "latest_data_date_taken"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long p0, v9, v11

    if-gtz p0, :cond_1

    .line 58
    const-string p0, "latest_data_date_modified"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    const-wide/16 v11, 0x3e8

    mul-long/2addr v9, v11

    .line 61
    :cond_1
    const-string p0, "number_of_clips"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v11

    .line 62
    const-string p0, "number_of_screen_grabs"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v12

    .line 64
    invoke-static {v6, v4}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->getProjectKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 66
    new-instance v13, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    move-object v1, v13

    invoke-direct/range {v1 .. v12}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJII)V

    invoke-interface {v0, p0, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    return-object v0
.end method
