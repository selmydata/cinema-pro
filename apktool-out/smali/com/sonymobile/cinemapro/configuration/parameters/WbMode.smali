.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;
.super Ljava/lang/Enum;
.source "WbMode.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingStringValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingStringValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

.field public static final enum PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

.field public static final TAG:Ljava/lang/String; = "WbMode"

.field public static final enum TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;
    .locals 2

    .line 15
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 17
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    const-string v1, "TEMPERATURE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    .line 18
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    const-string v1, "PRESET"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    .line 15
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 15
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;
    .locals 1

    .line 69
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    return-object v0
.end method

.method public static getDefaultWbModeExtensionValue()Ljava/lang/String;
    .locals 4

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 79
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    .line 80
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    new-instance v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;

    invoke-direct {v1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;-><init>(Ljava/util/HashMap;)V

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;->serialize()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;
    .locals 1

    .line 60
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-result-object v0

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;
    .locals 1

    .line 15
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;
    .locals 1

    .line 15
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 26
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)V

    return-void
.end method

.method public getIconId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getInitialStringValue()Ljava/lang/String;
    .locals 0

    .line 87
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->getDefaultWbModeExtensionValue()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 31
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 41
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

    .line 56
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
