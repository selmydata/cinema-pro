.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;
.super Ljava/lang/Enum;
.source "VideoCodec.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

.field public static final enum H264:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

.field public static final enum H265:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

.field private static final TAG:Ljava/lang/String; = "VideoCodec"

.field private static final sParameterTextId:I = -0x1


# instance fields
.field private final mIconId:I

.field private final mTextId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;
    .locals 2

    .line 21
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->H264:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->H265:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 22
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    const-string v1, "H264"

    const/4 v2, 0x0

    const/4 v3, -0x1

    invoke-direct {v0, v1, v2, v3, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->H264:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    const-string v1, "H265"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v3, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->H265:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    .line 21
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 49
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->mIconId:I

    .line 50
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->mTextId:I

    return-void
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;
    .locals 1

    .line 112
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->H265:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    return-object v0
.end method

.method public static getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;
    .locals 2

    .line 107
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    const-string v0, "getOptions : H264, H265"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 108
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->H264:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->H265:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    move-result-object v0

    return-object v0
.end method

.method public static value(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;
    .locals 6

    .line 90
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 91
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "value is empty."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-object v1

    .line 95
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    .line 96
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    move-result-object v5
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v4, v5, :cond_2

    return-object v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 101
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Argument value does not exist in enum. value = [ "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " ]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :cond_3
    return-object v1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;
    .locals 1

    .line 21
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;
    .locals 1

    .line 21
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 117
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;)V

    return-void
.end method

.method public getIconId()I
    .locals 0

    .line 60
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 122
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_CODEC:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 132
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 70
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 79
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
