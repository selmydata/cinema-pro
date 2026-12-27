.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
.super Ljava/lang/Enum;
.source "VideoSize.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

.field public static final enum QUHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

.field public static final TAG:Ljava/lang/String; = "VideoSize"

.field public static final enum UHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

.field public static final enum _1920_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

.field public static final enum _2520_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

.field public static final enum _3840_1644:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

.field public static final enum _3840_2160:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

.field private static final sParameterTextId:I = -0x1


# instance fields
.field private mVideoRect:Landroid/graphics/Rect;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 6

    .line 26
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_2160:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_1644:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_2520_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_1920_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->UHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->QUHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    filled-new-array/range {v0 .. v5}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 27
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    new-instance v1, Landroid/graphics/Rect;

    const/16 v2, 0x870

    const/4 v3, 0x0

    const/16 v4, 0xf00

    invoke-direct {v1, v3, v3, v4, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v2, "_3840_2160"

    invoke-direct {v0, v2, v3, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;-><init>(Ljava/lang/String;ILandroid/graphics/Rect;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_2160:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 28
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    new-instance v1, Landroid/graphics/Rect;

    const/16 v2, 0x66c

    invoke-direct {v1, v3, v3, v4, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v5, "_3840_1644"

    const/4 v6, 0x1

    invoke-direct {v0, v5, v6, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;-><init>(Ljava/lang/String;ILandroid/graphics/Rect;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_1644:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 29
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    new-instance v1, Landroid/graphics/Rect;

    const/16 v5, 0x9d8

    const/16 v6, 0x438

    invoke-direct {v1, v3, v3, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v7, "_2520_1080"

    const/4 v8, 0x2

    invoke-direct {v0, v7, v8, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;-><init>(Ljava/lang/String;ILandroid/graphics/Rect;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_2520_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 30
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    new-instance v1, Landroid/graphics/Rect;

    const/16 v7, 0x780

    invoke-direct {v1, v3, v3, v7, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v7, "_1920_1080"

    const/4 v8, 0x3

    invoke-direct {v0, v7, v8, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;-><init>(Ljava/lang/String;ILandroid/graphics/Rect;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_1920_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 34
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v3, v3, v4, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v2, "UHD"

    const/4 v4, 0x4

    invoke-direct {v0, v2, v4, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;-><init>(Ljava/lang/String;ILandroid/graphics/Rect;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->UHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 35
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v3, v3, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v2, "QUHD"

    const/4 v3, 0x5

    invoke-direct {v0, v2, v3, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;-><init>(Ljava/lang/String;ILandroid/graphics/Rect;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->QUHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 26
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILandroid/graphics/Rect;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Rect;",
            ")V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 47
    iput-object p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->mVideoRect:Landroid/graphics/Rect;

    return-void
.end method

.method private static equals(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z
    .locals 2

    .line 166
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static getDefaultValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 1

    .line 184
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 186
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    .line 187
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->RESOLUTION_CAPABILITY:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/capability/ResolutionOptions;

    .line 188
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/ResolutionOptions;->getDefaultVideoSize()Ljava/lang/String;

    move-result-object p0

    .line 189
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    goto :goto_0

    .line 191
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_1644:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    :goto_0
    return-object p0
.end method

.method private static getExpectedOptions([Ljava/lang/String;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 6

    .line 170
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    .line 172
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, p0, v3

    .line 173
    const-class v5, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-static {v5, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 178
    :cond_0
    new-array p0, v2, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object p0

    .line 176
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    return-object p0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 10

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 134
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 136
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 135
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    .line 139
    iget-object v1, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->VIDEO_CONFIGURATION_MAP:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 142
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->RESOLUTION_CAPABILITY:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/capability/ResolutionOptions;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/ResolutionOptions;->getVideoSizeOptions()[Ljava/lang/String;

    move-result-object p0

    .line 143
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getExpectedOptions([Ljava/lang/String;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    .line 146
    array-length v3, p0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_4

    aget-object v5, p0, v4

    .line 148
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;

    .line 149
    new-instance v8, Landroid/graphics/Rect;

    iget v9, v7, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;->width:I

    iget v7, v7, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;->height:I

    invoke-direct {v8, v2, v2, v9, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 150
    iget-object v7, v5, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->mVideoRect:Landroid/graphics/Rect;

    invoke-static {v7, v8}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->equals(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 151
    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_2

    .line 154
    :cond_1
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 159
    :cond_3
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getDefaultValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    :cond_4
    new-array p0, v2, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object p0
.end method

.method public static valueOf(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 5

    .line 107
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 108
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "value is empty."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-object v1

    .line 112
    :cond_1
    :try_start_0
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    .line 119
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_5

    aget-object v3, p0, v2

    .line 120
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v4

    if-ne v3, v4, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 117
    :cond_3
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_2520_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object p0

    .line 115
    :cond_4
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_1644:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 126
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

    :cond_5
    return-object v1
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 1

    .line 26
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 1

    .line 26
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 57
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V

    return-void
.end method

.method public getAspect()F
    .locals 2

    .line 215
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->mVideoRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v0, v1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->mVideoRect:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    int-to-float p0, p0

    div-float/2addr v0, p0

    return v0
.end method

.method public getIconId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 65
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 199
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

    .line 95
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getVideoRect()Landroid/graphics/Rect;
    .locals 0

    .line 203
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->mVideoRect:Landroid/graphics/Rect;

    return-object p0
.end method
