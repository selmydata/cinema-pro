.class public final enum Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
.super Ljava/lang/Enum;
.source "Fps.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Fps;",
        ">;",
        "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

.field public static final enum FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

.field public static final enum FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

.field public static final enum FPS_25:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

.field public static final enum FPS_30:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

.field public static final enum FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

.field public static final TAG:Ljava/lang/String; = "Fps"


# instance fields
.field private final mFpsIntValue:I

.field private final mIconId:I

.field private final mIsDropFrame:Z

.field private final mTextId:I


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 5

    .line 25
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_25:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_30:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 15

    .line 26
    new-instance v7, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    const/16 v5, 0x18

    const/4 v6, 0x1

    const-string v1, "FPS_24"

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x1

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v7, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 32
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    const/16 v13, 0x19

    const/4 v14, 0x0

    const-string v9, "FPS_25"

    const/4 v10, 0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_25:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 38
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    const/16 v6, 0x1e

    const/4 v7, 0x1

    const-string v2, "FPS_30"

    const/4 v3, 0x2

    const/4 v5, -0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_30:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 44
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    const/16 v13, 0x3c

    const/4 v14, 0x1

    const-string v9, "FPS_60"

    const/4 v10, 0x3

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 50
    new-instance v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    const/16 v6, 0x78

    const-string v2, "FPS_119_88"

    const/4 v3, 0x4

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;-><init>(Ljava/lang/String;IIIIZ)V

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 25
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->$values()[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIIIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIZ)V"
        }
    .end annotation

    .line 81
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 82
    iput p3, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mIconId:I

    .line 83
    iput p4, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mTextId:I

    .line 84
    iput p5, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mFpsIntValue:I

    .line 85
    iput-boolean p6, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mIsDropFrame:Z

    return-void
.end method

.method public static getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 1

    .line 191
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-object v0
.end method

.method public static getMaxSupportedFps(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 5

    .line 171
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_0

    .line 172
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object p0

    return-object p0

    .line 175
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v0

    .line 176
    filled-new-array {p1}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p1

    .line 177
    new-instance v1, Landroidx/collection/ArraySet;

    invoke-direct {v1}, Landroidx/collection/ArraySet;-><init>()V

    .line 178
    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 180
    invoke-static {v1, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getOptions(Ljava/util/Set;[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object p0

    .line 181
    array-length p1, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_2

    aget-object v2, p0, v1

    .line 182
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v3

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v4

    if-ge v3, v4, :cond_1

    move-object v0, v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 0

    .line 157
    filled-new-array {p0}, [Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getOptions([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object p0

    return-object p0
.end method

.method private static getOptions(Ljava/util/Set;[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ">;[",
            "Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;",
            ")[",
            "Lcom/sonymobile/cinemapro/configuration/parameters/Fps;"
        }
    .end annotation

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 197
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v5, v1, v4

    .line 199
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 200
    sget-object v8, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v9

    invoke-virtual {v8, v9}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 201
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHighSpeedVideoSupported([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z

    move-result v7

    goto :goto_1

    .line 204
    :cond_1
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v8

    invoke-static {v7, v8, p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isFrameDurationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z

    move-result v7

    :goto_1
    if-eqz v7, :cond_0

    .line 208
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 214
    :cond_3
    new-array p0, v3, [Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-object p0
.end method

.method public static getOptions([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 1

    .line 161
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_0

    .line 162
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object p0

    filled-new-array {p0}, [Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object p0

    return-object p0

    .line 165
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAvailableCameraIdsMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 167
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getOptions(Ljava/util/Set;[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 5

    .line 140
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 141
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "value is empty."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-object v1

    .line 145
    :cond_1
    :try_start_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getOptions([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 146
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v3, v4, :cond_2

    return-object v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 151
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

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 1

    .line 25
    const-class v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 1

    .line 25
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->$VALUES:[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-object v0
.end method


# virtual methods
.method public apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 90
    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->set(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)V

    return-void
.end method

.method public getFpsIntValue()I
    .locals 0

    .line 124
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mFpsIntValue:I

    return p0
.end method

.method public getFpsValue()F
    .locals 2

    .line 128
    sget-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    iget v1, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mFpsIntValue:I

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mIsDropFrame:Z

    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFpsValue(IZ)F

    move-result p0

    return p0
.end method

.method public getIconId()I
    .locals 0

    .line 110
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mIconId:I

    return p0
.end method

.method public getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;
    .locals 0

    .line 95
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    return-object p0
.end method

.method public getKeyTextId()I
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->getTitleTextId()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 105
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTextId()I
    .locals 0

    .line 115
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mTextId:I

    return p0
.end method

.method public getValue()Ljava/lang/String;
    .locals 0

    .line 120
    iget p0, p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->mFpsIntValue:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
