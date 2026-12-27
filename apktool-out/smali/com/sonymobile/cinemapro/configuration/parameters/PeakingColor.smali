.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
.super Ljava/lang/Enum;
.source "PeakingColor.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

.field public static final enum BLUE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

.field public static final enum RED:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

.field public static final enum WHITE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

.field public static final enum YELLOW:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;


# instance fields
.field private final mIconId:I

.field private final mTextId:I

.field private final mValue:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
    .locals 4

    .line 20
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->WHITE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->RED:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->YELLOW:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->BLUE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 21
    new-instance v6, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    const v4, 0x7f100126

    const-string v5, "peaking-color-white"

    const-string v1, "WHITE"

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->WHITE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    const v11, 0x7f100124

    const-string v12, "peaking-color-red"

    const-string v8, "RED"

    const/4 v9, 0x1

    const/4 v10, -0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->RED:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    .line 29
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    const v5, 0x7f100127

    const-string v6, "peaking-color-yellow"

    const-string v2, "YELLOW"

    const/4 v3, 0x2

    const/4 v4, -0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->YELLOW:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    .line 33
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    const v11, 0x7f100123

    const-string v12, "peaking-color-blue"

    const-string v8, "BLUE"

    const/4 v9, 0x3

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->BLUE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    .line 20
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 61
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 62
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->mIconId:I

    .line 63
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->mTextId:I

    .line 64
    iput-object p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->mValue:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
    .locals 1

    .line 117
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->WHITE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object v0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
    .locals 7

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 104
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 106
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 105
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getPeakingColors(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p0

    .line 107
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    .line 108
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->getValue()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 109
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 113
    :cond_1
    new-array p0, v2, [Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
    .locals 1

    .line 20
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;
    .locals 1

    .line 20
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 69
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V

    return-void
.end method

.method public getIconId()I
    .locals 0

    .line 89
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 74
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING_COLOR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 84
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 94
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->mValue:Ljava/lang/String;

    return-object p0
.end method
