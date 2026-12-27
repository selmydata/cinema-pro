.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;
.super Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;
.source "ProjectPickerItemLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
        ">;>;"
    }
.end annotation


# instance fields
.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    .line 28
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    invoke-direct {p0, p1, v0, p2}, Lcom/sonymobile/album/cinema/ui/common/BaseItemLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 29
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method private createNewProjectPickerItem()Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;
    .locals 12

    .line 79
    new-instance p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    const/4 v10, 0x0

    const/4 v11, 0x1

    const-wide/16 v1, 0x0

    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    const-wide v7, 0x7fffffffffffffffL

    const/4 v9, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v11}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIIZ)V

    return-object p0
.end method


# virtual methods
.method protected query(Landroid/content/Context;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->query(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZLandroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/lang/Object;
    .locals 0

    .line 23
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;->readCursor(Lcom/sonymobile/cinemapro/common/util/database/OptCursor;)Ljava/util/Map;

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
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;",
            ">;"
        }
    .end annotation

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 42
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 43
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 48
    :cond_0
    const-string v1, ""

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemLoader;->createNewProjectPickerItem()Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    :goto_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 53
    const-string p0, "project_bucket_name"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 54
    const-string p0, "project_bucket_display_name"

    .line 55
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 56
    const-string p0, "project_volume_name"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 57
    const-string p0, "latest_data_mime_type"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 59
    const-string p0, "latest_data_date_taken"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v8, 0x0

    cmp-long p0, v1, v8

    if-gtz p0, :cond_1

    .line 61
    const-string p0, "latest_data_date_modified"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v8, 0x3e8

    mul-long/2addr v1, v8

    :cond_1
    move-wide v8, v1

    .line 64
    const-string p0, "latest_data_id"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 65
    const-string p0, "number_of_clips"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 66
    const-string p0, "number_of_screen_grabs"

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v11

    .line 68
    invoke-static {v6, v4}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->getProjectKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 69
    new-instance v13, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    const/4 v12, 0x0

    move-object v1, v13

    invoke-direct/range {v1 .. v12}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JIIZ)V

    invoke-interface {v0, p0, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    :goto_1
    return-object v0
.end method
