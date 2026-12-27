.class public final enum Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;
.super Ljava/lang/Enum;
.source "AudioLevel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_0:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_1:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_10:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_2:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_3:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_4:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_5:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_6:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_7:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_8:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field public static final enum LEVEL_9:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;


# instance fields
.field private final mAudioLevelValue:D

.field private final mMultiplyingFactor:D


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;
    .locals 11

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_0:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_1:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_2:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_3:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v4, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_4:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_5:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_6:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_7:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_8:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v9, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_9:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    sget-object v10, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_10:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    filled-new-array/range {v0 .. v10}, [Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/4 v1, 0x0

    const-wide v2, -0x3fac800000000000L    # -78.0

    const-string v4, "LEVEL_0"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_0:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 13
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/4 v1, 0x1

    const-wide v2, -0x3fb53c28f5c28f5cL    # -53.53

    const-string v4, "LEVEL_1"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_1:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/4 v1, 0x2

    const-wide/high16 v2, -0x3fc2000000000000L    # -30.0

    const-string v4, "LEVEL_2"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_2:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 15
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/4 v1, 0x3

    const-wide v2, -0x3fcc2147ae147ae1L    # -19.87

    const-string v4, "LEVEL_3"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_3:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 16
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/4 v1, 0x4

    const-wide v2, -0x3fdbbd70a3d70a3dL    # -10.13

    const-string v4, "LEVEL_4"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_4:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 17
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/4 v1, 0x5

    const-wide/16 v2, 0x0

    const-string v4, "LEVEL_5"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_5:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 18
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/4 v1, 0x6

    const-wide v2, 0x4002e147ae147ae1L    # 2.36

    const-string v4, "LEVEL_6"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_6:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 19
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/4 v1, 0x7

    const-wide v2, 0x401347ae147ae148L    # 4.82

    const-string v4, "LEVEL_7"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_7:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 20
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/16 v1, 0x8

    const-wide v2, 0x401cb851eb851eb8L    # 7.18

    const-string v4, "LEVEL_8"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_8:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 21
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/16 v1, 0x9

    const-wide v2, 0x402347ae147ae148L    # 9.64

    const-string v4, "LEVEL_9"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_9:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 22
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    const/16 v1, 0xa

    const-wide/high16 v2, 0x4028000000000000L    # 12.0

    const-string v4, "LEVEL_10"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;-><init>(Ljava/lang/String;ID)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_10:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 11
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->$values()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ID)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(D)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 30
    iput-wide p3, p0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->mAudioLevelValue:D

    const-wide/high16 p1, 0x4034000000000000L    # 20.0

    div-double/2addr p3, p1

    const-wide/high16 p1, 0x4024000000000000L    # 10.0

    .line 31
    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->mMultiplyingFactor:D

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;
    .locals 1

    .line 11
    const-class v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;
    .locals 1

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    return-object v0
.end method


# virtual methods
.method public getAudioLevelValue()D
    .locals 2

    .line 40
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->mAudioLevelValue:D

    return-wide v0
.end method

.method public getMultiplyingFactor()D
    .locals 2

    .line 49
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->mMultiplyingFactor:D

    return-wide v0
.end method
