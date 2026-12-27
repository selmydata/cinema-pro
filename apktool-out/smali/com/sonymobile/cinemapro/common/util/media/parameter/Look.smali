.class public final enum Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;
.super Ljava/lang/Enum;
.source "Look.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

.field private static final DICTIONARY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVALID_RESOURCE_ID:I = -0x1

.field public static final enum LOOK_01:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

.field public static final enum LOOK_02:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

.field public static final enum LOOK_03:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

.field public static final enum LOOK_04:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

.field public static final enum LOOK_05:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

.field public static final enum LOOK_06:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

.field public static final enum LOOK_07:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

.field public static final enum LOOK_08:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;


# instance fields
.field private final mShortStringResourceId:I

.field private final mStringResourceId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;
    .locals 9

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_01:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_02:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_03:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_04:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_05:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_06:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget-object v6, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_07:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget-object v7, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_08:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget-object v8, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->OFF:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    filled-new-array/range {v0 .. v8}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 19
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_1_short_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_1_txt:I

    const-string v3, "LOOK_01"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_01:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 23
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_2_short_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_2_txt:I

    const-string v3, "LOOK_02"

    const/4 v5, 0x1

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_02:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 27
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_3_short_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_3_txt:I

    const-string v3, "LOOK_03"

    const/4 v5, 0x2

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_03:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_4_short_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_4_txt:I

    const-string v3, "LOOK_04"

    const/4 v5, 0x3

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_04:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 35
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_5_short_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_5_txt:I

    const-string v3, "LOOK_05"

    const/4 v5, 0x4

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_05:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 39
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_6_short_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_6_txt:I

    const-string v3, "LOOK_06"

    const/4 v5, 0x5

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_06:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 43
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_7_short_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_7_txt:I

    const-string v3, "LOOK_07"

    const/4 v5, 0x6

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_07:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 47
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_8_short_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_8_txt:I

    const-string v3, "LOOK_08"

    const/4 v5, 0x7

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->LOOK_08:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 51
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_off_txt:I

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_look_off_txt:I

    const-string v3, "OFF"

    const/16 v5, 0x8

    invoke-direct {v0, v3, v5, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->OFF:Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 17
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->$values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 66
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->DICTIONARY:Ljava/util/Map;

    .line 69
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v4, v1, :cond_0

    aget-object v2, v0, v4

    .line 70
    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->DICTIONARY:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->toString()Ljava/lang/String;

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

    .line 74
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 75
    iput p3, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->mShortStringResourceId:I

    .line 76
    iput p4, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->mStringResourceId:I

    return-void
.end method

.method public static getShortStringResId(Ljava/lang/String;)I
    .locals 2

    .line 86
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 88
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 87
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->mShortStringResourceId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static getStringResId(Ljava/lang/String;)I
    .locals 2

    .line 98
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 100
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    .line 99
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->mStringResourceId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;
    .locals 1

    .line 17
    const-class v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;
    .locals 1

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Look;

    return-object v0
.end method
