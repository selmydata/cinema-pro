.class final enum Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;
.super Ljava/lang/Enum;
.source "CameraParameterConverter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraParameterConverter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "VideoMfHdrMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

.field public static final enum ON:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;


# instance fields
.field private final mApi1Value:Ljava/lang/String;

.field private final mApi2Value:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;
    .locals 2

    .line 257
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->ON:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->OFF:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 258
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    const-string v1, "ON"

    const/4 v2, 0x0

    const-string v3, "on-multi-frame-hdr"

    const/4 v4, 0x1

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->ON:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    .line 260
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    const-string v1, "OFF"

    const-string v3, "off"

    invoke-direct {v0, v1, v4, v3, v2}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->OFF:Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    .line 257
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->$values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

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

    .line 266
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 267
    iput-object p3, p0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->mApi1Value:Ljava/lang/String;

    .line 268
    iput p4, p0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->mApi2Value:I

    return-void
.end method

.method static getApi2Value(Ljava/lang/String;)I
    .locals 6

    .line 272
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 273
    iget-object v5, v4, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->mApi1Value:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 274
    iget p0, v4, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->mApi2Value:I

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;
    .locals 1

    .line 257
    const-class v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;
    .locals 1

    .line 257
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/device/CameraParameterConverter$VideoMfHdrMode;

    return-object v0
.end method
