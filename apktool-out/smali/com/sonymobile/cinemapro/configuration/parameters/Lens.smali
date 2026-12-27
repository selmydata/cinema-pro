.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
.super Ljava/lang/Enum;
.source "Lens.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

.field public static final enum LENS_1:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

.field public static final enum LENS_2:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

.field public static final enum LENS_3:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

.field public static final enum LENS_4:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

.field public static final TAG:Ljava/lang/String; = "Lens"


# instance fields
.field private final mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 4

    .line 24
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->LENS_1:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->LENS_2:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->LENS_3:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->LENS_4:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetmCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    const/4 v1, 0x0

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_1:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const-string v3, "LENS_1"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;-><init>(Ljava/lang/String;ILcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->LENS_1:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 28
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    const/4 v1, 0x1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_2:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const-string v3, "LENS_2"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;-><init>(Ljava/lang/String;ILcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->LENS_2:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 31
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    const/4 v1, 0x2

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_3:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const-string v3, "LENS_3"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;-><init>(Ljava/lang/String;ILcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->LENS_3:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 34
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    const/4 v1, 0x3

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->LENS_MODE_4:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    const-string v3, "LENS_4"

    invoke-direct {v0, v3, v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;-><init>(Ljava/lang/String;ILcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->LENS_4:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 24
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            ")V"
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 46
    iput-object p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-void
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 1

    .line 121
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->LENS_1:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-object v0
.end method

.method public static getFpsSupportedOptions(I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 10

    .line 138
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 140
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v1, v4

    .line 143
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v6

    invoke-static {v6}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isHybridZoomSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 144
    sget-object v6, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    int-to-float v7, p0

    invoke-virtual {v6, v7}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFrameDuration(F)J

    move-result-wide v6

    .line 146
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v8

    invoke-static {v8}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v8

    .line 145
    invoke-static {v8}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getHybridZoomMinFrameDuration(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-gez v6, :cond_0

    goto :goto_2

    .line 150
    :cond_0
    sget-object v6, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {v6, p0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 152
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v6

    invoke-static {v6}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v6

    .line 151
    invoke-static {v6, p0, p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHighSpeedFpsSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z

    move-result v6

    goto :goto_1

    .line 155
    :cond_1
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v6

    invoke-static {v6}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v6

    .line 154
    invoke-static {v6, p0, p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isFrameDurationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z

    move-result v6

    :goto_1
    if-eqz v6, :cond_2

    .line 158
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 162
    :cond_3
    new-array p0, v3, [Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-object p0
.end method

.method public static getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 6

    .line 111
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 112
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 113
    iget-object v5, v4, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {v5}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isCapturingModeSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 114
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 117
    :cond_1
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->sort(Ljava/util/List;)[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    return-object v0
.end method

.method public static isApertureSettingSupported()Z
    .locals 6

    .line 182
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 183
    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isCapturingModeSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    .line 187
    :cond_0
    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedApertures(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 188
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-le v4, v5, :cond_1

    return v5

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method private static sort(Ljava/util/List;)[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
            ">;)[",
            "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;"
        }
    .end annotation

    .line 166
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens$1;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v0, 0x0

    .line 173
    new-array v0, v0, [Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-interface {p0, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 1

    .line 24
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 1

    .line 24
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 51
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V

    return-void
.end method

.method public getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-object p0
.end method

.method public getFocalLengthContentDescription(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    iget-object v0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 101
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getMinFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 102
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getMaxFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const v0, 0x7f100200

    .line 99
    invoke-virtual {p1, v0, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 104
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 105
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getFocalLengthResId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 104
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public getFocalLengthResId()I
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getFocalLengthResId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getIconId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 56
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    .line 61
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->getTitleTextId()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 66
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 1

    .line 76
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->isApertureSettingSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getFocalLengthResId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 79
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getLensResId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method
