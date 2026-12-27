.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
.super Ljava/lang/Enum;
.source "Peaking.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

.field public static final enum ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;


# instance fields
.field private final mIconId:I

.field private final mTextId:I

.field private final mValue:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 2

    .line 20
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 21
    new-instance v6, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    const v4, 0x7f100230

    const-string v5, "on"

    const-string v1, "ON"

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    const v11, 0x7f10022f

    const-string v12, "off"

    const-string v8, "OFF"

    const/4 v9, 0x1

    const/4 v10, -0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    .line 20
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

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

    .line 53
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 54
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->mIconId:I

    .line 55
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->mTextId:I

    .line 56
    iput-object p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->mValue:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 1

    .line 106
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object v0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 2

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 96
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 97
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPeakingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 98
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    .line 102
    new-array p0, p0, [Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 1

    .line 20
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;
    .locals 1

    .line 20
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 61
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)V

    return-void
.end method

.method public getIconId()I
    .locals 0

    .line 81
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 66
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 76
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 86
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->mValue:Ljava/lang/String;

    return-object p0
.end method
