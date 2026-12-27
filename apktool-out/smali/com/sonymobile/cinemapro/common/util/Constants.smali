.class public Lcom/sonymobile/cinemapro/common/util/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# static fields
.field public static final CINEMA_DCIM_PATH:Ljava/lang/String;

.field public static final CINEMA_DIR:Ljava/lang/String; = "/XPERIA/CINEMA_PRO"

.field public static final CINEMA_FILENAME_SEPARATOR:Ljava/lang/String; = "_"

.field public static final CINEMA_PACKAGE_NAME:Ljava/lang/String; = "com.sonymobile.cinemapro"

.field public static final CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

.field public static final CINEMA_PRO_DIR_NAME:Ljava/lang/String; = "CINEMA_PRO"

.field public static final CINEMA_SHORTCUT_ID:Ljava/lang/String; = "archive_top_screen"

.field public static final CLIP_FILE_NUMBER_END_POSITION:I = 0x13

.field public static final CLIP_FILE_NUMBER_START_POSITION:I = 0x10

.field public static final CLIP_FILE_PREFIX:Ljava/lang/String; = "MOV_CINEMA_CLIP_"

.field public static final CLIP_NUMBER_INDEX:I = 0x3

.field public static final CREATION_FILE_NAME_PREFIX:Ljava/lang/String; = "MOV_CINEMA_FINAL_FILMS_"

.field public static final CREATION_FILE_TIME_STAMP_FORMAT:Ljava/lang/String; = "yyyyMMddHHmmss"

.field public static final DIR_NAME_SCREEN_GRAB:Ljava/lang/String; = "SCREEN_GRABS"

.field public static final EXTENSION_JPG:Ljava/lang/String; = ".JPG"

.field public static final EXTENSION_MP4:Ljava/lang/String; = ".mp4"

.field public static final FILE_PROJECT_DB:Ljava/lang/String; = ".content_info.db"

.field public static final FILE_PROJECT_INFO:Ljava/lang/String; = ".project_info"

.field public static final FINAL_FILM_PROJECT_NAME:Ljava/lang/String; = ""

.field public static final INTENT_ACTION_PREFIX:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action."

.field public static final INTENT_EXTRA_PREFIX:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra."

.field public static final INTENT_PREFIX:Ljava/lang/String; = "com.sonymobile.album.cinema.intent."

.field public static final INVALID_ID:I = -0x1

.field public static final MAX_INTENT_URIS_SIZE:I = 0x1f4

.field public static final MIME_TYPE_IMAGES:Ljava/lang/String; = "image/*"

.field public static final MIME_TYPE_MP4:Ljava/lang/String; = "video/mp4"

.field public static final MIME_TYPE_VIDEOS:Ljava/lang/String; = "video/*"

.field public static final MIN_REQUIRED_PROCESSING_TIME_MILLIS:J = 0x3e8L

.field public static final PENDING_REQUEST_COMPONENT_CHOSE:I = 0x28c

.field public static final PENDING_REQUEST_HANDLE_PIN_SHORTCUT_RESULT:I = 0x28d

.field public static final PENDING_REQUEST_VIEW_PROJECT:I = 0x28b

.field public static final PROGRESS_CHECK_NUMBER:I = 0xa

.field public static final PROJECTS_DIR_NAME:Ljava/lang/String; = "PROJECTS"

.field public static final SOMC_CERT_FINGERPRINTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final XPERIA_DIR_NAME:Ljava/lang/String; = "XPERIA"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/XPERIA/CINEMA_PRO"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_DCIM_PATH:Ljava/lang/String;

    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/PROJECTS/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/Constants;->CINEMA_PROJECT_DCIM_PATH:Ljava/lang/String;

    .line 88
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/Constants$1;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/Constants$1;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/Constants;->SOMC_CERT_FINGERPRINTS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
