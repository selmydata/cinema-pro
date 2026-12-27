.class public final enum Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;
.super Ljava/lang/Enum;
.source "ProjectFps.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

.field private static final DICTIONARY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum FPS_119_88:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

.field public static final enum FPS_24:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

.field public static final enum FPS_25:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

.field public static final enum FPS_30:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

.field public static final enum FPS_60:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

.field public static final INVALID_INT_VALUE:I = -0x1

.field public static final INVALID_RESOURCE_ID:I = -0x1


# instance fields
.field private final mIntValue:I

.field private final mStringResourceId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;
    .locals 5

    .line 16
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_24:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_25:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_30:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_60:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_119_88:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 18
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_23_98_txt:I

    const/16 v2, 0x18

    const-string v3, "FPS_24"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_24:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    .line 22
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_25_txt:I

    const/16 v2, 0x19

    const-string v3, "FPS_25"

    const/4 v5, 0x1

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_25:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    .line 26
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_29_97_txt:I

    const/16 v2, 0x1e

    const-string v3, "FPS_30"

    const/4 v5, 0x2

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_30:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    .line 30
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_59_94_txt:I

    const/16 v2, 0x3c

    const-string v3, "FPS_60"

    const/4 v5, 0x3

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_60:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    .line 34
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_119_88_txt:I

    const/16 v2, 0x78

    const-string v3, "FPS_119_88"

    const/4 v5, 0x4

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->FPS_119_88:Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    .line 16
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->$values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->DICTIONARY:Ljava/util/Map;

    .line 55
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v4, v1, :cond_0

    aget-object v2, v0, v4

    .line 56
    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->DICTIONARY:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 60
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 61
    iput p3, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->mStringResourceId:I

    .line 62
    iput p4, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->mIntValue:I

    return-void
.end method

.method public static getIntValue(Ljava/lang/String;)I
    .locals 2

    .line 84
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 86
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    .line 85
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->mIntValue:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static getStringResId(Ljava/lang/String;)I
    .locals 2

    .line 72
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 74
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    .line 73
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->mStringResourceId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;
    .locals 1

    .line 16
    const-class v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;
    .locals 1

    .line 16
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/media/parameter/ProjectFps;

    return-object v0
.end method
