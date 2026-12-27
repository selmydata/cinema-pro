.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
.super Ljava/lang/Enum;
.source "CaptureFps.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field public static final enum CAPTURE_FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field public static final enum CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field public static final enum CAPTURE_FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field public static final enum CAPTURE_FPS_25:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field public static final enum CAPTURE_FPS_30:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field public static final enum CAPTURE_FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field public static final TAG:Ljava/lang/String; = "CaptureFps"


# instance fields
.field private final mCaptureFpsIntValue:I

.field private final mIconId:I

.field private final mIsDropFrame:Z

.field private final mTextId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 6

    .line 22
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_25:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_30:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    filled-new-array/range {v0 .. v5}, [Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 15

    .line 23
    new-instance v7, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    const/16 v5, 0x18

    const/4 v6, 0x1

    const-string v1, "CAPTURE_FPS_24"

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x1

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v7, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 29
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    const/16 v13, 0x19

    const/4 v14, 0x0

    const-string v9, "CAPTURE_FPS_25"

    const/4 v10, 0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_25:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 35
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    const/16 v6, 0x1e

    const/4 v7, 0x1

    const-string v2, "CAPTURE_FPS_30"

    const/4 v3, 0x2

    const/4 v5, -0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_30:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 41
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    const/16 v13, 0x3c

    const/4 v14, 0x1

    const-string v9, "CAPTURE_FPS_60"

    const/4 v10, 0x3

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 47
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    const/16 v6, 0x78

    const-string v2, "CAPTURE_FPS_119_88"

    const/4 v3, 0x4

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 53
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    const/16 v13, 0x78

    const/4 v14, 0x0

    const-string v9, "CAPTURE_FPS_120"

    const/4 v10, 0x5

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 22
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIZ)V"
        }
    .end annotation

    .line 84
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 85
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mIconId:I

    .line 86
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mTextId:I

    .line 87
    iput p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mCaptureFpsIntValue:I

    .line 88
    iput-boolean p6, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mIsDropFrame:Z

    return-void
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 1

    .line 198
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object v0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 0

    .line 135
    filled-new-array {p0}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getOptions([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object p0

    return-object p0
.end method

.method public static getOptions([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 13

    .line 139
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 142
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 143
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object p0

    array-length v1, p0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p0, v3

    .line 144
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v5

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v6

    if-ne v5, v6, :cond_0

    .line 145
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 149
    :cond_1
    :goto_1
    new-array p0, v2, [Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object p0

    .line 152
    :cond_2
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAvailableCameraIdsMap()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 154
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v2

    :goto_2
    if-ge v6, v4, :cond_9

    aget-object v7, v3, v6

    .line 156
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v2

    :cond_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 157
    sget-object v11, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v12

    invoke-virtual {v11, v12}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 158
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v11

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v12

    if-eq v11, v12, :cond_5

    .line 160
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v11

    .line 159
    invoke-static {v10, v11, p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHighSpeedFrameDurationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;F[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 162
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v11

    .line 161
    invoke-static {v10, v11, p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHighSpeedFpsSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z

    move-result v10

    if-eqz v10, :cond_7

    if-eqz v5, :cond_4

    .line 166
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v10

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v11

    cmpl-float v10, v10, v11

    if-lez v10, :cond_7

    :cond_4
    move-object v5, v7

    goto :goto_3

    .line 171
    :cond_5
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v11

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsValue()F

    move-result v12

    cmpl-float v11, v11, v12

    if-nez v11, :cond_7

    .line 173
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v9

    .line 172
    invoke-static {v10, v9, p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHighSpeedFpsSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z

    move-result v9

    goto :goto_3

    .line 176
    :cond_6
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v11

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v12

    if-ne v11, v12, :cond_3

    .line 178
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v9

    invoke-static {v10, v9, p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isFrameDurationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z

    move-result v9

    :cond_7
    :goto_3
    if-eqz v9, :cond_3

    .line 184
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_9
    if-eqz v5, :cond_a

    .line 191
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 194
    :cond_a
    new-array p0, v2, [Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 1

    .line 22
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 1

    .line 22
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 93
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V

    return-void
.end method

.method public getCaptureFpsIntValue()I
    .locals 0

    .line 127
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mCaptureFpsIntValue:I

    return p0
.end method

.method public getFpsValue()F
    .locals 2

    .line 131
    sget-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    iget v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mCaptureFpsIntValue:I

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mIsDropFrame:Z

    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFpsValue(IZ)F

    move-result p0

    return p0
.end method

.method public getIconId()I
    .locals 0

    .line 113
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 98
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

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
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 123
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->mCaptureFpsIntValue:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
