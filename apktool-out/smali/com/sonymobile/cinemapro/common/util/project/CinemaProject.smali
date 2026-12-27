.class public Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;
.super Ljava/lang/Object;
.source "CinemaProject.java"


# static fields
.field private static final CINEMA_CLIP_FILE_NAME_PREFIX:Ljava/lang/String; = "MOV_CINEMA_CLIP_"

.field private static final CINEMA_FILE_NAME_DATE_FORMAT:Ljava/lang/String; = "yyyyMMddHHmmssSSS"

.field public static final IMAGE_FILE_NAME_PATTERN:Ljava/lang/String;

.field public static final MAX_CLIP_NUMBER:I = 0x3e7

.field private static final PROJECT_NAME_FORMAT:Ljava/lang/String; = "yyyy-MM-dd_HH-mm-ss"

.field private static final SCREEN_GRAB_FILE_NAME_PREFIX:Ljava/lang/String; = "IMG_CINEMA_CLIP_"

.field private static final TAG:Ljava/lang/String; = "CinemaProject"

.field public static final VIDEO_FILE_NAME_PATTERN:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smwriteProjectParamsInternal(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->writeProjectParamsInternal(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MOV_CINEMA_CLIP_\\d{3}_\\d{17}"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    const-string v1, ".mp4"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 58
    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\\z"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->VIDEO_FILE_NAME_PATTERN:Ljava/lang/String;

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "IMG_CINEMA_CLIP_\\d{3}_\\d{17}"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 64
    const-string v2, ".JPG"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 65
    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->IMAGE_FILE_NAME_PATTERN:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createClipFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;I)Ljava/lang/String;
    .locals 7

    .line 284
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    .line 285
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectRelativePath()Ljava/lang/String;

    move-result-object v2

    const-string p1, ".mp4"

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 287
    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    .line 284
    const-string v3, "MOV_CINEMA_CLIP_"

    move-object v0, p0

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static createFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/String;
    .locals 8

    .line 311
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 312
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    .line 313
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMddHHmmssSSS"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 314
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%03d"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 315
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 316
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 317
    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->isClipNameDuplicated(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x2

    if-ge p5, v0, :cond_0

    add-int/lit8 v6, p5, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v7, p6

    .line 322
    invoke-static/range {v1 .. v7}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 320
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_1
    return-object v0
.end method

.method public static createNewProjectName()Ljava/lang/String;
    .locals 4

    .line 100
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 101
    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    .line 103
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd_HH-mm-ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 104
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static createProject(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
    .locals 1

    if-nez p0, :cond_0

    .line 89
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createNewProjectName()Ljava/lang/String;

    move-result-object p0

    .line 91
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;-><init>(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-object v0
.end method

.method public static createProjectDir(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z
    .locals 2

    .line 179
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getTreeUri(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 184
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    .line 185
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectRelativePath()Ljava/lang/String;

    move-result-object p1

    .line 184
    invoke-static {p0, v0, p1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->mkdirs(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private static createScreenGrabFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Ljava/lang/String;
    .locals 8

    .line 293
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getScreenGrabsRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 294
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p0, v0, v3}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 296
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p0, v0, v3}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->mkdirs(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 301
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    const-string v0, ".JPG"

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 302
    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 303
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getLastClipId()I

    move-result p1

    add-int/lit8 v7, p1, 0x1

    .line 301
    const-string v4, "IMG_CINEMA_CLIP_"

    const/4 v6, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNewCinemaClipFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 121
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getLastClipId()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createClipFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getNewCinemaScreenGrabName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 138
    :cond_0
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createScreenGrabFileName(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getProjectKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 265
    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 266
    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x0

    .line 267
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static isClipNameDuplicated(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z
    .locals 0

    .line 330
    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isClipReachedMax(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 208
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getLastClipId()I

    move-result p0

    const/16 v0, 0x3e7

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isProjectInfoExists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z
    .locals 0

    .line 199
    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectInfoRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 198
    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static loadProjectInfo(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;
    .locals 3

    .line 222
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 223
    const-string p0, "Access permission is not granted"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-object v1

    .line 227
    :cond_0
    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectInfoRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 232
    :cond_1
    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 233
    const-string p0, "Project info file not found"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-object v1

    .line 237
    :cond_2
    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->readAllLines(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 238
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 239
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->deserialize(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 241
    invoke-virtual {v0, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->setProjectName(Ljava/lang/String;)V

    .line 242
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 244
    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 243
    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->setProjectRelativePath(Ljava/lang/String;)V

    .line 246
    :try_start_0
    iget-object p0, v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    if-eqz p0, :cond_4

    .line 247
    iget-object p0, v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsText:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0

    iput-wide p0, v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsValue:D
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    return-object v0

    :cond_5
    return-object v1
.end method

.method public static writeProjectParams(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 154
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/common/util/BackgroundWorker;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->TAG:Ljava/lang/String;

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/common/util/BackgroundWorker;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 155
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/BackgroundWorker;->getHandler()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject$1;

    invoke-direct {v3, p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject$1;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 163
    :try_start_0
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/BackgroundWorker;->quit()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    .line 165
    const-string p1, "failed to quit the write project info handler"

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method private static writeProjectParamsInternal(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 1

    .line 275
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectInfoRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 277
    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->createNewFile(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 279
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getSerialized()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->writeDocument(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method
