.class public final enum Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;
.super Ljava/lang/Enum;
.source "IddCombineEventType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

.field public static final enum CANCEL:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

.field public static final enum ERROR:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

.field public static final enum FINISH:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

.field public static final enum START:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

.field public static final enum UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;


# instance fields
.field private final mString:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;
    .locals 5

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->START:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->CANCEL:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->FINISH:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->ERROR:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    const/4 v1, 0x0

    const-string v2, "start"

    const-string v3, "START"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->START:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    const/4 v1, 0x1

    const-string v2, "cancel"

    const-string v3, "CANCEL"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->CANCEL:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    .line 16
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    const/4 v1, 0x2

    const-string v2, "finish"

    const-string v3, "FINISH"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->FINISH:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    .line 18
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    const/4 v1, 0x3

    const-string v2, "error"

    const-string v3, "ERROR"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->ERROR:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    .line 20
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    const/4 v1, 0x4

    const-string v2, "unknown"

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    .line 10
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->$values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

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

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    iput-object p3, p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->mString:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;
    .locals 1

    .line 10
    const-class v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;
    .locals 1

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->mString:Ljava/lang/String;

    return-object p0
.end method
