.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
.super Ljava/lang/Enum;
.source "VideoStabilizer.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingBooleanValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingBooleanValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

.field public static final enum ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

.field public static final TAG:Ljava/lang/String; = "VideoStabilizer"

.field private static final TEXT_ID_SS:I = -0x1

.field private static final TEXT_ID_VS:I = -0x1


# instance fields
.field private final mIconId:I

.field private final mTextId:I

.field private final mValue:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
    .locals 2

    .line 22
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 23
    new-instance v6, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    const/4 v4, -0x1

    const-string v5, "on"

    const-string v1, "ON"

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    .line 27
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    const/4 v11, -0x1

    const-string v12, "off"

    const-string v8, "OFF"

    const/4 v9, 0x1

    const/4 v10, -0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    .line 22
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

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

    .line 56
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 57
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->mIconId:I

    .line 58
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->mTextId:I

    .line 59
    iput-object p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->mValue:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
    .locals 1

    .line 171
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 172
    invoke-static {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->isStabilizerSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 173
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    return-object p0

    .line 177
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    return-object p0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
    .locals 0

    .line 121
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->getVideoStabilizerOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    move-result-object p0

    return-object p0
.end method

.method public static getParameterKeyTitleText()I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public static getVideoStabilizerOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
    .locals 3

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 133
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 136
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 135
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    .line 139
    iget-object v1, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->VIDEO_STABILIZATION_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const-string v2, "intelligent_active"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->VIDEO_STABILIZATION_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 141
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    const-string v2, "on"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->OPTICAL_STABILIZATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 143
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 145
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 149
    :cond_2
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    const/4 p0, 0x0

    .line 151
    new-array p0, p0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    return-object p0
.end method

.method public static isStabilizerSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z
    .locals 2

    .line 183
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 184
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isHybridZoomSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 182
    invoke-static {v0, p1, p3, v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isMultiFrameHdrModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;IZ)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 184
    :cond_0
    sget-object p4, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    .line 186
    :goto_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 185
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalStabilizationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 187
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 186
    invoke-static {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isVideoStabilizerSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 p0, 0x1

    :goto_2
    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
    .locals 1

    .line 22
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;
    .locals 1

    .line 22
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 69
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V

    return-void
.end method

.method public getBooleanValue()Z
    .locals 1

    .line 112
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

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

    .line 87
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 77
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 156
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 97
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->mValue:Ljava/lang/String;

    return-object p0
.end method
