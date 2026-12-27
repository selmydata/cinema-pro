.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
.super Ljava/lang/Enum;
.source "MeteredManual.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingBooleanValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingBooleanValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

.field public static final enum ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

.field public static final TAG:Ljava/lang/String; = "MeteredManual"


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
    .locals 2

    .line 20
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 21
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    const-string v1, "ON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    .line 22
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    const-string v1, "OFF"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    .line 20
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 20
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
    .locals 2

    .line 112
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    .line 113
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 114
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isMeteredManualSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 115
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    :cond_0
    return-object v0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
    .locals 2

    .line 87
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 88
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 90
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isMeteredManualSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 91
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p0, 0x0

    .line 93
    new-array p0, p0, [Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
    .locals 1

    .line 20
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;
    .locals 1

    .line 20
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 35
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V

    return-void
.end method

.method public getBooleanValue()Z
    .locals 1

    .line 78
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getIconId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 43
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->METERED_MANUAL:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 98
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 73
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
