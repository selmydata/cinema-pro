.class public final enum Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;
.super Ljava/lang/Enum;
.source "CaptureResultNotifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CaptureResultNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FaceRectType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

.field public static final enum ANIMAL_BODY:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

.field public static final enum ANIMAL_FACE:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

.field public static final enum HUMAN_BODY:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

.field public static final enum HUMAN_FACE:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;
    .locals 4

    .line 217
    sget-object v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->HUMAN_FACE:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->HUMAN_BODY:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    sget-object v2, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->ANIMAL_FACE:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    sget-object v3, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->ANIMAL_BODY:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 218
    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    const-string v1, "HUMAN_FACE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->HUMAN_FACE:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    .line 219
    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    const-string v1, "HUMAN_BODY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->HUMAN_BODY:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    .line 220
    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    const-string v1, "ANIMAL_FACE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->ANIMAL_FACE:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    .line 221
    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    const-string v1, "ANIMAL_BODY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->ANIMAL_BODY:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    .line 217
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->$values()[Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->$VALUES:[Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 217
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;
    .locals 1

    .line 217
    const-class v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;
    .locals 1

    .line 217
    sget-object v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->$VALUES:[Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    return-object v0
.end method
