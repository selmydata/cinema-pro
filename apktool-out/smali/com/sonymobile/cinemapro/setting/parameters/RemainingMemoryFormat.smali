.class public final enum Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;
.super Ljava/lang/Enum;
.source "RemainingMemoryFormat.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

.field public static final enum CAPACITY:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

.field public static final enum TIME:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;
    .locals 2

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->CAPACITY:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->TIME:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    const-string v1, "CAPACITY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->CAPACITY:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    .line 13
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    const-string v1, "TIME"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->TIME:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    .line 11
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->$values()[Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;
    .locals 1

    .line 11
    const-class v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;
    .locals 1

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    return-object v0
.end method
