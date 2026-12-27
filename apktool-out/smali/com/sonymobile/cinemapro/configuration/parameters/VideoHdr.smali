.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;
.super Ljava/lang/Enum;
.source "VideoHdr.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingBooleanValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingBooleanValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

.field public static final enum HDR_OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

.field public static final enum HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

.field private static final sParameterTextId:I = -0x1


# instance fields
.field private final mIconId:I

.field private final mTextId:I

.field private final mValue:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;
    .locals 2

    .line 22
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 23
    new-instance v6, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    const/4 v4, -0x1

    const-string v5, "on-video-hdr"

    const-string v1, "HDR_ON"

    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    .line 27
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    const/4 v11, -0x1

    const-string v12, "off"

    const-string v8, "HDR_OFF"

    const/4 v9, 0x1

    const/4 v10, -0x1

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    .line 22
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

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

    .line 51
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 52
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->mIconId:I

    .line 53
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->mTextId:I

    .line 54
    iput-object p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->mValue:Ljava/lang/String;

    return-void
.end method

.method public static getDefaultValue(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;
    .locals 0

    .line 147
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isVideoHdrSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 148
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    return-object p0

    .line 150
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    return-object p0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;
    .locals 1

    .line 138
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 139
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isVideoHdrSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 140
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    .line 143
    new-array p0, p0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    return-object p0
.end method

.method public static valueOf(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;
    .locals 5

    .line 121
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 122
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "value is empty."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-object v1

    .line 126
    :cond_1
    :try_start_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 127
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v3, v4, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 132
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

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;
    .locals 1

    .line 22
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;
    .locals 1

    .line 22
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 59
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)V

    return-void
.end method

.method public getBooleanValue()Z
    .locals 1

    .line 109
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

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

    .line 84
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 64
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 74
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 94
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->mValue:Ljava/lang/String;

    return-object p0
.end method
