.class public final enum Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;
.super Ljava/lang/Enum;
.source "CameraActionSound.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraActionSound;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

.field public static final enum SHUTTER_CLICK:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

.field public static final enum SHUTTER_CLICK_FIRST_HALF:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

.field public static final enum SHUTTER_CLICK_SECOND_HALF:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

.field public static final enum START_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

.field public static final enum STOP_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;


# instance fields
.field private final SOUND_DIRS:[Ljava/lang/String;

.field private final resourceId:I

.field private final soundName:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;
    .locals 5

    .line 287
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->START_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->STOP_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    sget-object v3, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK_FIRST_HALF:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    sget-object v4, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK_SECOND_HALF:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetresourceId(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->resourceId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetSoundFile(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->getSoundFile()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 291
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    const-string v1, "camera_click.ogg"

    const/high16 v2, 0x7f0f0000

    const-string v3, "SHUTTER_CLICK"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    .line 296
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    const-string v1, "START_VIDEO_RECORDING"

    const/4 v2, 0x1

    const-string v3, "VideoRecord.ogg"

    const v4, 0x7f0f000d

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->START_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    .line 302
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    const/4 v1, 0x2

    const-string v2, "VideoStop.ogg"

    const-string v3, "STOP_VIDEO_RECORDING"

    invoke-direct {v0, v3, v1, v2, v4}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->STOP_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    .line 308
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    const-string v1, "camera_click_first_half.ogg"

    const v2, 0x7f0f0001

    const-string v3, "SHUTTER_CLICK_FIRST_HALF"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK_FIRST_HALF:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    .line 314
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    const-string v1, "camera_click_second_half.ogg"

    const v2, 0x7f0f0002

    const-string v3, "SHUTTER_CLICK_SECOND_HALF"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SHUTTER_CLICK_SECOND_HALF:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    .line 287
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->$values()[Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 324
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 316
    const-string p1, "/product/media/audio/ui/"

    const-string p2, "/system/media/audio/ui/"

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SOUND_DIRS:[Ljava/lang/String;

    .line 325
    iput-object p3, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->soundName:Ljava/lang/String;

    .line 326
    iput p4, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->resourceId:I

    return-void
.end method

.method private getSoundFile()Ljava/lang/String;
    .locals 4

    .line 330
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SOUND_DIRS:[Ljava/lang/String;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->soundName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SOUND_DIRS:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->soundName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 332
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SOUND_DIRS:[Ljava/lang/String;

    const/4 v3, 0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->soundName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 333
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->SOUND_DIRS:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->soundName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;
    .locals 1

    .line 287
    const-class v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;
    .locals 1

    .line 287
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    return-object v0
.end method
