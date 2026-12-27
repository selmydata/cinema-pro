.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;
.super Ljava/lang/Enum;
.source "AwbLock.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingBooleanValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingBooleanValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

.field public static final enum ON:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

.field public static final TAG:Ljava/lang/String; = "AwbLock"


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;
    .locals 2

    .line 18
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 20
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    const-string v1, "ON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    .line 21
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    const-string v1, "OFF"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    .line 18
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 18
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;
    .locals 1

    .line 111
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    return-object v0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;
    .locals 2

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 87
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 89
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isAwbLockSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 90
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    const/4 p0, 0x0

    .line 92
    new-array p0, p0, [Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;
    .locals 1

    .line 18
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;
    .locals 1

    .line 18
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 34
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;)V

    return-void
.end method

.method public getBooleanValue()Z
    .locals 1

    .line 77
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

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

    .line 42
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->AWB_LOCK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 97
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

    .line 72
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
