.class public final enum Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;
.super Ljava/lang/Enum;
.source "FrameLine.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

.field public static final enum _16_9:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

.field public static final enum _2_00_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

.field public static final enum _2_39_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

.field public static final enum _4_3:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;


# instance fields
.field private final mAspectRatio:F


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;
    .locals 5

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_39_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_00_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_16_9:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_4_3:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    sget-object v4, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    const/4 v1, 0x0

    const v2, 0x3ed639d7

    const-string v3, "_2_39_1"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_39_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    .line 13
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    const/4 v1, 0x1

    const/high16 v2, 0x3f000000    # 0.5f

    const-string v3, "_2_00_1"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_00_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    const/4 v1, 0x2

    const/high16 v2, 0x3f100000    # 0.5625f

    const-string v3, "_16_9"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_16_9:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    .line 15
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    const/4 v1, 0x3

    const/high16 v2, 0x3f400000    # 0.75f

    const-string v3, "_4_3"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_4_3:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    .line 16
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    const/4 v1, 0x4

    const/high16 v2, -0x40800000    # -1.0f

    const-string v3, "OFF"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;-><init>(Ljava/lang/String;IF)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    .line 11
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->$values()[Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 29
    iput p3, p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->mAspectRatio:F

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;
    .locals 1

    .line 11
    const-class v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;
    .locals 1

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object v0
.end method


# virtual methods
.method public getAspectRatio()F
    .locals 0

    .line 33
    iget p0, p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->mAspectRatio:F

    return p0
.end method
