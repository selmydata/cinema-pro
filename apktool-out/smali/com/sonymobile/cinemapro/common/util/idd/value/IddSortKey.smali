.class public final enum Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;
.super Ljava/lang/Enum;
.source "IddSortKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

.field public static final enum DATE:Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

.field public static final enum UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;


# instance fields
.field private final mString:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;
    .locals 2

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->DATE:Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    const/4 v1, 0x0

    const-string v2, "date"

    const-string v3, "DATE"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->DATE:Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    const/4 v1, 0x1

    const-string v2, "unknown"

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    .line 10
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->$values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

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

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 21
    iput-object p3, p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->mString:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;
    .locals 1

    .line 10
    const-class v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;
    .locals 1

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddSortKey;->mString:Ljava/lang/String;

    return-object p0
.end method
