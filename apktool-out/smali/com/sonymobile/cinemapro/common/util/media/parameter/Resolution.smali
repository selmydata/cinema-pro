.class public final enum Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;
.super Ljava/lang/Enum;
.source "Resolution.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

.field private static final DICTIONARY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVALID_RESOURCE_ID:I = -0x1

.field public static final enum QUHD:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

.field public static final enum UHD:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

.field public static final enum _1920_1080:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

.field public static final enum _2520_1080:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

.field public static final enum _3840_1644:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

.field public static final enum _3840_2160:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;


# instance fields
.field private final mStringResourceId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;
    .locals 6

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->_3840_2160:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->_3840_1644:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->_2520_1080:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->_1920_1080:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->UHD:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->QUHD:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    filled-new-array/range {v0 .. v5}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 19
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_1st_value_resolution_4k_txt:I

    const-string v2, "_3840_2160"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->_3840_2160:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    .line 22
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    const/4 v1, 0x1

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_2nd_value_resolution_4k_txt:I

    const-string v4, "_3840_1644"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->_3840_1644:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    const/4 v1, 0x2

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_2nd_value_resolution_2k_txt:I

    const-string v4, "_2520_1080"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->_2520_1080:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    .line 28
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    const/4 v1, 0x3

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_resolution_full_hd_txt:I

    const-string v4, "_1920_1080"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->_1920_1080:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    const/4 v1, 0x4

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_2nd_value_resolution_4k_txt:I

    const-string v4, "UHD"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->UHD:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    .line 34
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    const/4 v1, 0x5

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_2nd_value_resolution_2k_txt:I

    const-string v4, "QUHD"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->QUHD:Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    .line 17
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->$values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->DICTIONARY:Ljava/util/Map;

    .line 49
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v2, v0, v3

    .line 50
    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->DICTIONARY:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->toString()Ljava/lang/String;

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

    .line 54
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 55
    iput p3, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->mStringResourceId:I

    return-void
.end method

.method public static getStringResId(Ljava/lang/String;)I
    .locals 2

    .line 65
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 67
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    .line 66
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->mStringResourceId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;
    .locals 1

    .line 17
    const-class v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;
    .locals 1

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Resolution;

    return-object v0
.end method
