.class public final enum Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;
.super Ljava/lang/Enum;
.source "Focus.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

.field public static final enum AF:Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

.field public static final enum DEFAULT:Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

.field private static final DICTIONARY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;",
            ">;"
        }
    .end annotation
.end field

.field public static final INVALID_RESOURCE_ID:I = -0x1

.field public static final enum MF:Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;


# instance fields
.field private final mStringResourceId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;
    .locals 3

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->AF:Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->MF:Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->DEFAULT:Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 19
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    sget v1, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_focus_auto_txt:I

    const-string v2, "AF"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->AF:Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    .line 22
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    const/4 v1, 0x1

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_focus_manual_txt:I

    const-string v4, "MF"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->MF:Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    const/4 v1, 0x2

    sget v2, Lcom/sonymobile/cinemapro/common/R$string;->cine_common_value_focus_manual_txt:I

    const-string v4, "DEFAULT"

    invoke-direct {v0, v4, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->DEFAULT:Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    .line 17
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->$values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->DICTIONARY:Ljava/util/Map;

    .line 39
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v2, v0, v3

    .line 40
    sget-object v4, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->DICTIONARY:Ljava/util/Map;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->toString()Ljava/lang/String;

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

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 45
    iput p3, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->mStringResourceId:I

    return-void
.end method

.method public static getStringResId(Ljava/lang/String;)I
    .locals 2

    .line 55
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->DICTIONARY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 57
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    .line 56
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    iget p0, p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->mStringResourceId:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;
    .locals 1

    .line 17
    const-class v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;
    .locals 1

    .line 17
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->$VALUES:[Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/media/parameter/Focus;

    return-object v0
.end method
