.class public final enum Lcom/sonymobile/cinemapro/configuration/ParameterCategory;
.super Ljava/lang/Enum;
.source "ParameterCategory.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/ParameterCategory;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

.field public static final enum CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

.field public static final enum COMMON:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/ParameterCategory;
    .locals 2

    .line 3
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->COMMON:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 4
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v1, "COMMON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->COMMON:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    .line 5
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    const-string v1, "CAPTURING_MODE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    .line 3
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->$values()[Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/ParameterCategory;
    .locals 1

    .line 3
    const-class v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/ParameterCategory;
    .locals 1

    .line 3
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/ParameterCategory;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/ParameterCategory;

    return-object v0
.end method
