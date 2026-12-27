.class public Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;
.super Ljava/lang/Object;
.source "ProjectListDataRepository.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectListColumns;,
        Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;
    }
.end annotation


# static fields
.field private static final ALL_CONTENTS_SELECTION:Ljava/lang/String;

.field private static final ALL_CONTENTS_SELECTION_ARGS:[Ljava/lang/String;

.field private static final CONTENTS_PROJECTION:[Ljava/lang/String;

.field private static final CONTENTS_SELECTION:Ljava/lang/String;

.field private static final PROJECT_PROJECTION:[Ljava/lang/String;

.field private static final PROJECT_SELECTION:Ljava/lang/String;

.field private static final SORT_ID:Ljava/lang/String;

.field private static final SORT_ORDER:Ljava/lang/String;

.field private static final SORT_PROJECT_NAME:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 90
    const-string v0, "date_modified"

    const-string v1, "relative_path"

    const-string v2, "_id"

    const-string v3, "_display_name"

    const-string v4, "volume_name"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->PROJECT_PROJECTION:[Ljava/lang/String;

    .line 92
    const-string v0, "volume_name=? AND relative_path GLOB ? "

    sput-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->PROJECT_SELECTION:Ljava/lang/String;

    .line 95
    const-string v7, "datetaken"

    const-string v8, "date_modified"

    const-string v1, "_id"

    const-string v2, "_display_name"

    const-string v3, "volume_name"

    const-string v4, "relative_path"

    const-string v5, "mime_type"

    const-string v6, "orientation"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->CONTENTS_PROJECTION:[Ljava/lang/String;

    .line 99
    const-string v0, "relative_path GLOB ? "

    const-string v1, "media_type=?"

    const-string v2, " AND "

    invoke-static {v1, v2, v0}, Lcom/sonymobile/cinemapro/common/util/database/SqlOps;->concat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    const-string v1, "relative_path NOT GLOB ? "

    invoke-static {v0, v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/SqlOps;->concat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 101
    const-string v1, "volume_name=?"

    invoke-static {v1, v2, v0}, Lcom/sonymobile/cinemapro/common/util/database/SqlOps;->concat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->CONTENTS_SELECTION:Ljava/lang/String;

    .line 103
    const-string v1, " OR "

    invoke-static {v0, v1, v0}, Lcom/sonymobile/cinemapro/common/util/database/SqlOps;->concat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->ALL_CONTENTS_SELECTION:Ljava/lang/String;

    const/4 v0, 0x3

    .line 105
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "*/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "*/*/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v0, 0x1

    .line 108
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "*/SCREEN_GRABS/"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "*/SCREEN_GRABS/*/"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->ALL_CONTENTS_SELECTION_ARGS:[Ljava/lang/String;

    .line 112
    const-string v0, "_id DESC "

    sput-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->SORT_ID:Ljava/lang/String;

    .line 113
    const-string v0, "datetaken DESC ,relative_path,_display_name"

    sput-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->SORT_ORDER:Ljava/lang/String;

    .line 115
    const-string v0, "_display_name,_id"

    sput-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->SORT_PROJECT_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createProjectListDataCursor(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZLandroidx/core/os/CancellationSignal;)Landroid/database/MatrixCursor;
    .locals 11

    .line 275
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v9, "number_of_clips"

    const-string v10, "number_of_screen_grabs"

    const-string v1, "latest_data_id"

    const-string v2, "latest_data_mime_type"

    const-string v3, "latest_data_orientation"

    const-string v4, "latest_data_date_taken"

    const-string v5, "latest_data_date_modified"

    const-string v6, "project_volume_name"

    const-string v7, "project_bucket_name"

    const-string v8, "project_bucket_display_name"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 287
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 290
    :cond_0
    invoke-static {p0, p1, p3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->getProjectMap(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Ljava/util/Map;

    move-result-object v1

    .line 291
    invoke-static {p0, p1, p3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->getClipDataMap(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Ljava/util/Map;

    move-result-object v2

    .line 292
    invoke-static {p0, p1, p3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->getScreenGrabDataMap(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Ljava/util/Map;

    move-result-object p3

    .line 294
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 295
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;

    if-nez v5, :cond_1

    goto :goto_0

    .line 299
    :cond_1
    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    .line 300
    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;

    goto :goto_1

    :cond_2
    move-object v6, v7

    .line 301
    :goto_1
    invoke-interface {p3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 302
    invoke-interface {p3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;

    :cond_3
    if-eqz p2, :cond_4

    .line 305
    invoke-static {v5}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fgetmProjectName(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)Ljava/lang/String;

    move-result-object v4

    .line 306
    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectInfoRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 305
    invoke-static {p0, p1, v4}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v4

    if-nez v6, :cond_4

    if-nez v7, :cond_4

    if-nez v4, :cond_4

    goto :goto_0

    :cond_4
    if-nez v6, :cond_5

    if-nez v7, :cond_5

    .line 316
    invoke-static {v5}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$mtoObjectArray(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)[Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_0

    :cond_5
    if-nez v7, :cond_6

    .line 319
    invoke-static {v6}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$mtoObjectArray(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)[Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_0

    :cond_6
    if-nez v6, :cond_7

    .line 322
    invoke-static {v7}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$mtoObjectArray(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)[Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_0

    .line 325
    :cond_7
    invoke-static {v6}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fgetmLatestDataId(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)J

    move-result-wide v4

    invoke-static {v7}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fgetmLatestDataId(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)J

    move-result-wide v8

    cmp-long v4, v4, v8

    if-lez v4, :cond_8

    .line 327
    invoke-static {v7}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fgetmScreenGrabsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)I

    move-result v4

    invoke-static {v6, v4}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fputmScreenGrabsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;I)V

    .line 328
    invoke-static {v6}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$mtoObjectArray(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)[Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 331
    :cond_8
    invoke-static {v6}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fgetmClipsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)I

    move-result v4

    invoke-static {v7, v4}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fputmClipsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;I)V

    .line 332
    invoke-static {v7}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$mtoObjectArray(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)[Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto/16 :goto_0

    :cond_9
    return-object v0
.end method

.method private static getClipDataMap(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Ljava/util/Map;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            "Landroidx/core/os/CancellationSignal;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;",
            ">;"
        }
    .end annotation

    .line 199
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 200
    invoke-static {v2, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    .line 202
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "*/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "*/*/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v10

    .line 205
    new-instance v2, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 206
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v7, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    sget-object v8, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->CONTENTS_PROJECTION:[Ljava/lang/String;

    sget-object v9, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->CONTENTS_SELECTION:Ljava/lang/String;

    sget-object v11, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->SORT_ID:Ljava/lang/String;

    move-object/from16 v12, p2

    invoke-static/range {v6 .. v12}, Landroidx/core/content/ContentResolverCompat;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    .line 209
    :goto_0
    :try_start_0
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 210
    const-string v1, "relative_path"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 211
    const-string v1, "volume_name"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 212
    const-string v1, "_id"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 213
    const-string v1, "mime_type"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 214
    const-string v1, "orientation"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 215
    const-string v1, "datetaken"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    .line 216
    const-string v1, "date_modified"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v10

    .line 217
    invoke-static {v13}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectNameFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 218
    invoke-static {v14}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 219
    invoke-static {v12, v1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->getProjectKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 220
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;

    const/4 v15, 0x1

    if-nez v3, :cond_0

    .line 222
    new-instance v3, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v16, 0x0

    move-object/from16 p0, v3

    move-object/from16 p1, v2

    move v2, v15

    move-object/from16 v15, v16

    :try_start_1
    invoke-direct/range {v3 .. v15}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;-><init>(JLjava/lang/String;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData-IA;)V

    .line 224
    invoke-static {v3, v2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fputmClipsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;I)V

    .line 225
    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    move-object/from16 p1, v2

    move v2, v15

    .line 227
    invoke-static {v3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fgetmClipsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)I

    move-result v1

    add-int/2addr v1, v2

    invoke-static {v3, v1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fputmClipsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    move-object/from16 v2, p1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_1
    move-object/from16 p1, v2

    .line 230
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return-object v0

    :catchall_1
    move-exception v0

    move-object/from16 p1, v2

    :goto_2
    move-object v1, v0

    .line 205
    :try_start_2
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
.end method

.method private static getProjectMap(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Ljava/util/Map;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            "Landroidx/core/os/CancellationSignal;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 157
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 159
    sget-object v3, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    .line 160
    invoke-static {v0, v1, v3}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->getDocumentUri(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 162
    sget-object v4, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    invoke-static {v0, v1, v4}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 163
    invoke-static {v0, v3}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->isDirectory(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v4

    if-nez v4, :cond_0

    goto/16 :goto_2

    .line 167
    :cond_0
    invoke-static {v0, v3}, Landroidx/documentfile/provider/DocumentFile;->fromTreeUri(Landroid/content/Context;Landroid/net/Uri;)Landroidx/documentfile/provider/DocumentFile;

    move-result-object v3

    if-nez v3, :cond_1

    return-object v2

    .line 173
    :cond_1
    invoke-virtual {v3}, Landroidx/documentfile/provider/DocumentFile;->listFiles()[Landroidx/documentfile/provider/DocumentFile;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_5

    aget-object v6, v3, v5

    if-eqz p2, :cond_2

    .line 174
    invoke-virtual/range {p2 .. p2}, Landroidx/core/os/CancellationSignal;->isCanceled()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 175
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    return-object v0

    .line 178
    :cond_2
    invoke-virtual {v6}, Landroidx/documentfile/provider/DocumentFile;->getName()Ljava/lang/String;

    move-result-object v17

    if-eqz v17, :cond_4

    .line 180
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_1

    .line 184
    :cond_3
    invoke-static/range {v17 .. v17}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 185
    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    .line 186
    invoke-static {v13, v15}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->getProjectKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 187
    invoke-virtual {v6}, Landroidx/documentfile/provider/DocumentFile;->lastModified()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long v18, v6, v8

    .line 190
    new-instance v11, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const-wide/16 v7, -0x1

    const-string v9, ""

    const/4 v10, 0x0

    move-object v6, v11

    move-object/from16 v23, v11

    move-wide/from16 v11, v20

    move-object/from16 v16, v13

    move-object/from16 v24, v14

    move-wide/from16 v13, v18

    move-object/from16 v18, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v18

    move-object/from16 v18, v22

    invoke-direct/range {v6 .. v18}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;-><init>(JLjava/lang/String;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData-IA;)V

    move-object/from16 v7, v23

    move-object/from16 v6, v24

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-object v2
.end method

.method private static getScreenGrabDataMap(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Ljava/util/Map;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            "Landroidx/core/os/CancellationSignal;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;",
            ">;"
        }
    .end annotation

    .line 236
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    .line 237
    invoke-static {v2, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 239
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "*/SCREEN_GRABS/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "*/SCREEN_GRABS/*/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v2, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v11

    .line 243
    new-instance v2, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 244
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    sget-object v8, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    sget-object v9, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->CONTENTS_PROJECTION:[Ljava/lang/String;

    sget-object v10, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->CONTENTS_SELECTION:Ljava/lang/String;

    sget-object v12, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->SORT_ID:Ljava/lang/String;

    move-object/from16 v13, p2

    invoke-static/range {v7 .. v13}, Landroidx/core/content/ContentResolverCompat;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    .line 247
    :goto_0
    :try_start_0
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 248
    const-string v1, "relative_path"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 249
    const-string v1, "volume_name"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 250
    const-string v1, "_id"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 251
    const-string v1, "mime_type"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 252
    const-string v1, "orientation"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 253
    const-string v1, "datetaken"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    .line 254
    const-string v1, "date_modified"

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v11

    .line 255
    invoke-static {v14}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectNameFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 256
    invoke-static {v15}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 257
    invoke-static {v13, v1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->getProjectKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 259
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;

    if-nez v4, :cond_0

    .line 261
    new-instance v4, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;

    const/16 v16, 0x0

    move-object/from16 p0, v4

    invoke-direct/range {v4 .. v16}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;-><init>(JLjava/lang/String;IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData-IA;)V

    .line 263
    invoke-static {v4, v3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fputmScreenGrabsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;I)V

    .line 264
    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 266
    :cond_0
    invoke-static {v4}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fgetmScreenGrabsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;)I

    move-result v1

    add-int/2addr v1, v3

    invoke-static {v4, v1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;->-$$Nest$fputmScreenGrabsNumber(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository$ProjectData;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 269
    :cond_1
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    return-object v0

    :catchall_0
    move-exception v0

    move-object v1, v0

    .line 243
    :try_start_1
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
.end method

.method public static query(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZLandroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;
    .locals 1

    .line 120
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 121
    invoke-static {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->createProjectListDataCursor(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZLandroidx/core/os/CancellationSignal;)Landroid/database/MatrixCursor;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    return-object v0
.end method

.method public static queryLatestProjectContents(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;
    .locals 11

    .line 126
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v1, "latest_data_id"

    const-string v2, "latest_data_mime_type"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 131
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 132
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, p1, v4

    .line 133
    invoke-static {v5, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 134
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 135
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\'"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 139
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "volume_name IN ("

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-array v2, v3, [Ljava/lang/String;

    .line 140
    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    const-string v2, ","

    invoke-static {v2, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, " AND "

    sget-object v2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->ALL_CONTENTS_SELECTION:Ljava/lang/String;

    .line 139
    invoke-static {p1, v1, v2}, Lcom/sonymobile/cinemapro/common/util/database/SqlOps;->concat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 144
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 145
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    sget-object v8, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->ALL_CONTENTS_SELECTION_ARGS:[Ljava/lang/String;

    sget-object v9, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->SORT_ORDER:Ljava/lang/String;

    const/4 v6, 0x0

    move-object v10, p2

    invoke-static/range {v4 .. v10}, Landroidx/core/content/ContentResolverCompat;->query(Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroidx/core/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    .line 147
    :try_start_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x2

    .line 148
    new-array p0, p0, [Ljava/lang/Object;

    const-string p2, "_id"

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, p0, v3

    const-string p2, "mime_type"

    .line 149
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    aput-object p2, p0, v1

    .line 148
    invoke-virtual {v0, p0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    :cond_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    .line 152
    new-instance p0, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    return-object p0

    :catchall_0
    move-exception p0

    .line 144
    :try_start_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method
