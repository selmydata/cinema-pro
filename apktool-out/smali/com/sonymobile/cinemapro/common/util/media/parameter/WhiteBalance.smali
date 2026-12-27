.class public final enum Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;
.super Ljava/lang/Enum;
.source "WhiteBalance.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum AUTO:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum CLOUDY_DAYLIGHT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum CUSTOM:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum CUSTOM2:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum CUSTOM3:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum DAYLIGHT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field private static final DICTIONARY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum FLUORESCENT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum INCANDESCENT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final INVALID_RESOURCE_ID:I = -0x1

.field public static final enum SHADE:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum TEMPERATURE1:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum TEMPERATURE2:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

.field public static final enum TEMPERATURE3:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;


# instance fields
.field private final mDescriptionResourceId:I

.field private final mStringResourceId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;
    .locals 12

    .line 16
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->INCANDESCENT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->FLUORESCENT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->DAYLIGHT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->SHADE:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v6, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->CUSTOM:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v7, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->CUSTOM2:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v8, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->CUSTOM3:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v9, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->TEMPERATURE1:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v10, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->TEMPERATURE2:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget-object v11, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->TEMPERATURE3:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    filled-new-array/range {v0 .. v11}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 18
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_tungsten_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_tungsten_txt:I

    const-string v3, "INCANDESCENT"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->INCANDESCENT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 22
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_fluorescent_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_fluorescent_txt:I

    const-string v3, "FLUORESCENT"

    const/4 v5, 0x1

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->FLUORESCENT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 26
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_daylight_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_daylight_txt:I

    const-string v3, "DAYLIGHT"

    const/4 v5, 0x2

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->DAYLIGHT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 30
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_cloudy_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_cloudy_txt:I

    const-string v3, "CLOUDY_DAYLIGHT"

    const/4 v5, 0x3

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 34
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_shade_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_shade_txt:I

    const-string v3, "SHADE"

    const/4 v5, 0x4

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->SHADE:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 38
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_auto_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_auto_txt:I

    const-string v3, "AUTO"

    const/4 v5, 0x5

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 42
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_custom1_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_custom1_txt:I

    const-string v3, "CUSTOM"

    const/4 v5, 0x6

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->CUSTOM:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 46
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_custom2_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_custom2_txt:I

    const-string v3, "CUSTOM2"

    const/4 v5, 0x7

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->CUSTOM2:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 50
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_custom3_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_custom3_txt:I

    const-string v3, "CUSTOM3"

    const/16 v5, 0x8

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->CUSTOM3:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 54
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_temperature1_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_accessibility_temperature_1_txt:I

    const-string v3, "TEMPERATURE1"

    const/16 v5, 0x9

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->TEMPERATURE1:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 58
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_temperature2_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_accessibility_temperature_2_txt:I

    const-string v3, "TEMPERATURE2"

    const/16 v5, 0xa

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->TEMPERATURE2:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 62
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_temperature3_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_wb_accessibility_temperature_3_txt:I

    const-string v3, "TEMPERATURE3"

    const/16 v5, 0xb

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->TEMPERATURE3:Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 16
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->$values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->DICTIONARY:Ljava/util/Map;

    .line 80
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v4, v1, :cond_0

    aget-object v2, v0, v4

    .line 81
    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->DICTIONARY:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->toString()Ljava/lang/String;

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

    .line 85
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 86
    iput p3, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->mStringResourceId:I

    .line 87
    iput p4, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->mDescriptionResourceId:I

    return-void
.end method

.method public static getDescriptionResId(Ljava/lang/String;)I
    .locals 2

    .line 109
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 111
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 110
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->mDescriptionResourceId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static getStringResId(Ljava/lang/String;)I
    .locals 2

    .line 97
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 99
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    .line 98
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->mStringResourceId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;
    .locals 1

    .line 16
    const-class v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;
    .locals 1

    .line 16
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/media/parameter/WhiteBalance;

    return-object v0
.end method
