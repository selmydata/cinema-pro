.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/Look;
.super Ljava/lang/Enum;
.source "Look.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Look;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final enum LOOK_01:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final enum LOOK_02:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final enum LOOK_03:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final enum LOOK_04:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final enum LOOK_05:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final enum LOOK_06:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final enum LOOK_07:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final enum LOOK_08:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

.field public static final TAG:Ljava/lang/String; = "Fps"


# instance fields
.field private final mIconId:I

.field private final mProfileValue:Ljava/lang/String;

.field private final mTextId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/Look;
    .locals 9

    .line 25
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_01:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_02:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_03:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_04:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_05:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_06:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_07:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    sget-object v7, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_08:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    sget-object v8, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    filled-new-array/range {v0 .. v8}, [Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 26
    new-instance v6, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    const/4 v4, -0x1

    const-string v5, "look_01"

    const-string v1, "LOOK_01"

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_01:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    const/4 v11, -0x1

    const-string v12, "look_02"

    const-string v8, "LOOK_02"

    const/4 v9, 0x1

    const/4 v10, -0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_02:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 36
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    const/4 v5, -0x1

    const-string v6, "look_03"

    const-string v2, "LOOK_03"

    const/4 v3, 0x2

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_03:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 41
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    const-string v12, "look_04"

    const-string v8, "LOOK_04"

    const/4 v9, 0x3

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_04:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 46
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    const-string v6, "look_05"

    const-string v2, "LOOK_05"

    const/4 v3, 0x4

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_05:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 51
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    const-string v12, "look_06"

    const-string v8, "LOOK_06"

    const/4 v9, 0x5

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_06:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 56
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    const-string v6, "look_07"

    const-string v2, "LOOK_07"

    const/4 v3, 0x6

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_07:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 61
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    const-string v12, "look_08"

    const-string v8, "LOOK_08"

    const/4 v9, 0x7

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_08:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 66
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    const-string v6, "look_09"

    const-string v2, "OFF"

    const/16 v3, 0x8

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 25
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Look;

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

    .line 85
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 86
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->mIconId:I

    .line 87
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->mTextId:I

    .line 88
    iput-object p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->mProfileValue:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/Look;
    .locals 1

    .line 183
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->LOOK:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 184
    const-string v0, "look_01"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 185
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_01:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    return-object p0

    .line 188
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    return-object p0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[Lcom/sonymobile/cinemapro/configuration/parameters/Look;
    .locals 7

    .line 157
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 159
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 160
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    .line 163
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->LOOK:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 164
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 165
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    .line 166
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->getValue()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 167
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 172
    :cond_1
    new-array p0, v2, [Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    return-object p0
.end method

.method public static valueOf(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Look;
    .locals 5

    .line 135
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 136
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "value is empty."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-object v1

    .line 140
    :cond_1
    :try_start_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->getOptions(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 141
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v3, v4, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 146
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Argument value does not exist in enum. value = [ "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " ]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :cond_3
    return-object v1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Look;
    .locals 1

    .line 25
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/Look;
    .locals 1

    .line 25
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/Look;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 93
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/Look;)V

    return-void
.end method

.method public getIconId()I
    .locals 0

    .line 113
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 98
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->getTitleTextId()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 108
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 118
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->mProfileValue:Ljava/lang/String;

    return-object p0
.end method
