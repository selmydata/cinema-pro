.class public final enum Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;
.super Ljava/lang/Enum;
.source "Fps.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

.field public static final enum CAPTURE_FPS_119_88:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

.field public static final enum CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

.field public static final enum CAPTURE_FPS_24:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

.field public static final enum CAPTURE_FPS_25:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

.field public static final enum CAPTURE_FPS_30:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

.field public static final enum CAPTURE_FPS_60:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

.field private static final DICTIONARY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVALID_INT_VALUE:I = -0x1

.field public static final INVALID_RESOURCE_ID:I = -0x1


# instance fields
.field private final mIntValue:I

.field private final mIsDropFrame:Z

.field private final mStringResourceId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;
    .locals 6

    .line 16
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_24:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_25:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_30:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_60:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_119_88:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    filled-new-array/range {v0 .. v5}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 18
    new-instance v6, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget v3, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_fps_23_98_txt:I

    const/16 v4, 0x18

    const/4 v5, 0x1

    const-string v1, "CAPTURE_FPS_24"

    const/4 v2, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;-><init>(Ljava/lang/String;IIIZ)V

    sput-object v6, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_24:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    .line 23
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget v10, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_25_txt:I

    const/16 v11, 0x19

    const/4 v12, 0x0

    const-string v8, "CAPTURE_FPS_25"

    const/4 v9, 0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;-><init>(Ljava/lang/String;IIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_25:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    .line 28
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget v4, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_29_97_txt:I

    const/16 v5, 0x1e

    const/4 v6, 0x1

    const-string v2, "CAPTURE_FPS_30"

    const/4 v3, 0x2

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;-><init>(Ljava/lang/String;IIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_30:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    .line 33
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget v10, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_59_94_txt:I

    const/16 v11, 0x3c

    const/4 v12, 0x1

    const-string v8, "CAPTURE_FPS_60"

    const/4 v9, 0x3

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;-><init>(Ljava/lang/String;IIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_60:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    .line 38
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget v4, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_119_88_txt:I

    const/16 v5, 0x78

    const-string v2, "CAPTURE_FPS_119_88"

    const/4 v3, 0x4

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;-><init>(Ljava/lang/String;IIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_119_88:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    .line 43
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    sget v10, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_project_fps_120_txt:I

    const/16 v11, 0x78

    const/4 v12, 0x0

    const-string v8, "CAPTURE_FPS_120"

    const/4 v9, 0x5

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;-><init>(Ljava/lang/String;IIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    .line 16
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->$values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->DICTIONARY:Ljava/util/Map;

    .line 68
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 69
    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->DICTIONARY:Ljava/util/Map;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIZ)V"
        }
    .end annotation

    .line 73
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 74
    iput p3, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->mStringResourceId:I

    .line 75
    iput p4, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->mIntValue:I

    .line 76
    iput-boolean p5, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->mIsDropFrame:Z

    return-void
.end method

.method public static getFpsValue(Ljava/lang/String;)F
    .locals 1

    .line 120
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->getIntValue(Ljava/lang/String;)I

    move-result v0

    .line 121
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->isDropFrame(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    int-to-float p0, v0

    const/high16 v0, 0x447a0000    # 1000.0f

    mul-float/2addr p0, v0

    const v0, 0x447a4000    # 1001.0f

    div-float/2addr p0, v0

    return p0

    :cond_0
    int-to-float p0, v0

    return p0
.end method

.method public static getIntValue(Ljava/lang/String;)I
    .locals 2

    .line 98
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 99
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->mIntValue:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static getStringResId(Ljava/lang/String;)I
    .locals 2

    .line 86
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 88
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    .line 87
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->mStringResourceId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static isDropFrame(Ljava/lang/String;)Z
    .locals 2

    .line 109
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 110
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->mIsDropFrame:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;
    .locals 1

    .line 16
    const-class v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;
    .locals 1

    .line 16
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Fps;

    return-object v0
.end method
