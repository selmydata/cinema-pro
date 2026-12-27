.class public final enum Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;
.super Ljava/lang/Enum;
.source "IddRotateDirection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

.field public static final enum LEFT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

.field public static final enum RIGHT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

.field public static final enum UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

.field public static final enum UPSIDE_DOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;


# instance fields
.field private final mRotationType:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;
    .locals 4

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->RIGHT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->UPSIDE_DOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->LEFT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    const/4 v1, 0x0

    const-string v2, "Right"

    const-string v3, "RIGHT"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->RIGHT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    const/4 v1, 0x1

    const-string v2, "180"

    const-string v3, "UPSIDE_DOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->UPSIDE_DOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    .line 16
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    const/4 v1, 0x2

    const-string v2, "Left"

    const-string v3, "LEFT"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->LEFT:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    .line 18
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    const/4 v1, 0x3

    const-string v2, "unknown"

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    .line 10
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->$values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 25
    iput-object p3, p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->mRotationType:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;
    .locals 1

    .line 10
    const-class v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;
    .locals 1

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddRotateDirection;->mRotationType:Ljava/lang/String;

    return-object p0
.end method
