.class public final enum Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;
.super Ljava/lang/Enum;
.source "AudioLevel.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field private static final DICTIONARY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVALID_RESOURCE_ID:I = -0x1

.field public static final enum LEVEL_0:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_1:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_10:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_2:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_3:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_4:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_5:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_6:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_7:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_8:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

.field public static final enum LEVEL_9:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;


# instance fields
.field private final mStringResourceId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;
    .locals 11

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_0:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_1:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_2:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_3:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_4:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_5:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v6, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_6:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v7, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_7:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v8, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_8:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v9, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_9:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget-object v10, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_10:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    filled-new-array/range {v0 .. v10}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 19
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_0_txt:I

    const-string v2, "LEVEL_0"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_0:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 22
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/4 v1, 0x1

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_1_txt:I

    const-string v4, "LEVEL_1"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_1:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/4 v1, 0x2

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_2_txt:I

    const-string v4, "LEVEL_2"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_2:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 28
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/4 v1, 0x3

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_3_txt:I

    const-string v4, "LEVEL_3"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_3:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/4 v1, 0x4

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_4_txt:I

    const-string v4, "LEVEL_4"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_4:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 34
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/4 v1, 0x5

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_5_txt:I

    const-string v4, "LEVEL_5"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_5:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 37
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/4 v1, 0x6

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_6_txt:I

    const-string v4, "LEVEL_6"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_6:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 40
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/4 v1, 0x7

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_7_txt:I

    const-string v4, "LEVEL_7"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_7:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 43
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/16 v1, 0x8

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_8_txt:I

    const-string v4, "LEVEL_8"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_8:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 46
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/16 v1, 0x9

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_9_txt:I

    const-string v4, "LEVEL_9"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_9:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 49
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    const/16 v1, 0xa

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_audio_level_10_txt:I

    const-string v4, "LEVEL_10"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->LEVEL_10:Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 17
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->$values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->DICTIONARY:Ljava/util/Map;

    .line 63
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v2, v0, v3

    .line 64
    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->DICTIONARY:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 69
    iput p3, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->mStringResourceId:I

    return-void
.end method

.method public static getStringResId(Ljava/lang/String;)I
    .locals 2

    .line 79
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 81
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    .line 80
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->mStringResourceId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;
    .locals 1

    .line 17
    const-class v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;
    .locals 1

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/media/parameter/AudioLevel;

    return-object v0
.end method
