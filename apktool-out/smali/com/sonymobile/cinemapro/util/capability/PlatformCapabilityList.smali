.class public Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;
.super Ljava/lang/Object;
.source "PlatformCapabilityList.java"


# static fields
.field private static final KEY_EXTERNAL_CAMERA:Ljava/lang/String; = "external_camera"

.field private static final KEY_PRODUCT_NAME:Ljava/lang/String; = "product_name"

.field private static final KEY_REAR_MIC:Ljava/lang/String; = "rear_mic"

.field private static final KEY_WIND_NOISE_REDUCTION:Ljava/lang/String; = "wind_noise_reduction"

.field private static final REAR_MIC_ADDRESS:Ljava/lang/String; = "back"

.field private static final THIRD_MIC_ATTACHED:Ljava/lang/String; = "3rd_mic_attached"

.field private static final THIRD_MIC_CAPABILITY_VER_1:Ljava/lang/String; = "1"

.field private static final THIRD_MIC_CAPABILITY_VER_2:Ljava/lang/String; = "2"

.field private static final THIRD_MIC_CAPABILITY_VER_KEY:Ljava/lang/String; = "3rd_mic_capable_pf"

.field private static final WIND_NR_SUPPORT_KEY:Ljava/lang/String; = "wind_nr_supported"


# instance fields
.field public final EXTERNAL_CAMERA:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/cinemapro/util/capability/CapabilityItem<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final PRODUCT_NAME:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/cinemapro/util/capability/CapabilityItem<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final REAR_MIC:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/cinemapro/util/capability/CapabilityItem<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final WIND_NOISE_REDUCTION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/cinemapro/util/capability/CapabilityItem<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/util/capability/CapabilityItem<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    const-string v0, "loadPlatformCapabilityFromDevice"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 73
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/util/capability/StringCapabilityItem;

    const-string v1, "product_name"

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->getProductName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/util/capability/StringCapabilityItem;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->PRODUCT_NAME:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 74
    new-instance v0, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;

    .line 75
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->isExternalCameraSupported(Landroid/content/Context;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v1, "external_camera"

    invoke-direct {v0, v1, p1}, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;-><init>(Ljava/lang/String;Ljava/lang/Boolean;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->EXTERNAL_CAMERA:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 76
    new-instance p1, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;

    .line 77
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->isWindNoiseReduceSupported()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "wind_noise_reduction"

    invoke-direct {p1, v1, v0}, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;-><init>(Ljava/lang/String;Ljava/lang/Boolean;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->WIND_NOISE_REDUCTION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 78
    new-instance p1, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;

    .line 79
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->isRearMicSupported()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "rear_mic"

    invoke-direct {p1, v1, v0}, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;-><init>(Ljava/lang/String;Ljava/lang/Boolean;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->REAR_MIC:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 80
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->createList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->mValues:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    const-string p1, "loadPlatformCapabilityFromSharedPreferences"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 64
    :cond_0
    new-instance p1, Lcom/sonymobile/cinemapro/util/capability/StringCapabilityItem;

    const-string v0, "product_name"

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/util/capability/StringCapabilityItem;-><init>(Ljava/lang/String;Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->PRODUCT_NAME:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 65
    new-instance p1, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;

    const-string v0, "external_camera"

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;-><init>(Ljava/lang/String;Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->EXTERNAL_CAMERA:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 66
    new-instance p1, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;

    const-string v0, "wind_noise_reduction"

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;-><init>(Ljava/lang/String;Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->WIND_NOISE_REDUCTION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 67
    new-instance p1, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;

    const-string v0, "rear_mic"

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/util/capability/BooleanCapabilityItem;-><init>(Ljava/lang/String;Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->REAR_MIC:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 68
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->createList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->mValues:Ljava/util/List;

    return-void
.end method

.method private createList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/util/capability/CapabilityItem<",
            "*>;>;"
        }
    .end annotation

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 86
    iget-object v1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->PRODUCT_NAME:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    iget-object v1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->EXTERNAL_CAMERA:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    iget-object v1, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->WIND_NOISE_REDUCTION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->REAR_MIC:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private getProductName(Landroid/content/Context;)Ljava/lang/String;
    .locals 11

    .line 100
    const-class p0, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraManager;

    const/4 p1, 0x0

    .line 101
    new-array v0, p1, [Ljava/lang/String;

    .line 102
    const-string v0, "Unknown"

    if-nez p0, :cond_0

    .line 103
    const-string p0, "Application failed to get CameraManager."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-object v0

    .line 107
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1

    .line 113
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 115
    :try_start_1
    array-length v3, v1

    move v4, p1

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v1, v4

    .line 116
    invoke-virtual {p0, v5}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v6

    .line 117
    new-instance v7, Lcom/sonymobile/cinemapro/util/capability/CameraStaticParameters;

    invoke-direct {v7, v6}, Lcom/sonymobile/cinemapro/util/capability/CameraStaticParameters;-><init>(Landroid/hardware/camera2/CameraCharacteristics;)V

    .line 119
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/util/capability/CameraStaticParameters;->getLensFacing()I

    move-result v6

    const/4 v8, 0x2

    if-eq v6, v8, :cond_1

    .line 120
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/util/capability/CameraStaticParameters;->getSensorName()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    .line 121
    new-array v8, v7, [Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "sensorInfoList: sensorName "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, p1

    invoke-static {v8}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 122
    new-array v7, v7, [Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "sensorInfoList: id "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, p1

    invoke-static {v7}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 123
    new-instance v7, Landroid/util/Pair;

    invoke-direct {v7, v6, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 132
    :cond_2
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/ProductsSensorMap;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 133
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    .line 138
    :cond_3
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 139
    :cond_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 140
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 141
    new-instance v4, Landroid/util/Pair;

    .line 142
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/cinemapro/device/CameraInfo;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/CameraInfo;->getSensorName()Ljava/lang/String;

    move-result-object v5

    .line 143
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/device/CameraInfo;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/CameraInfo;->getDeviceId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v5, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 141
    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_1

    .line 152
    :cond_5
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    :cond_6
    return-object v0

    :catch_0
    move-exception p0

    .line 127
    const-string p1, "Fail to get characteristics for the specific camera id."

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0

    :catch_1
    move-exception p0

    .line 109
    const-string p1, "Application failed to get Camera IDs from Manager."

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private isExternalCameraSupported(Landroid/content/Context;)Z
    .locals 0

    .line 166
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 168
    const-string p1, "android.hardware.camera.external"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isRearMicSupported()Z
    .locals 7

    .line 204
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "audio"

    .line 205
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 206
    const-string v0, "3rd_mic_capable_pf"

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 211
    :cond_0
    const-string v2, "="

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 212
    array-length v3, v0

    const/4 v4, 0x2

    if-eq v3, v4, :cond_1

    return v1

    :cond_1
    const/4 v3, 0x1

    .line 216
    aget-object v5, v0, v3

    const-string v6, "1"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 219
    invoke-virtual {p0, v3}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    .line 220
    array-length v0, p0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v4, p0, v2

    .line 221
    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v5

    const/16 v6, 0xf

    if-ne v5, v6, :cond_2

    const-string v5, "back"

    .line 222
    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->getAddress()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v3

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1

    .line 227
    :cond_4
    const-string v5, "2"

    aget-object v0, v0, v3

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 228
    const-string v0, "3rd_mic_attached"

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_5

    return v1

    .line 232
    :cond_5
    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 233
    array-length v0, p0

    if-eq v0, v4, :cond_6

    return v1

    .line 236
    :cond_6
    aget-object p0, p0, v3

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_7
    return v1
.end method

.method private isWindNoiseReduceSupported()Z
    .locals 3

    .line 179
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "audio"

    .line 180
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    .line 181
    const-string v0, "wind_nr_supported"

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getParameters(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 186
    :cond_0
    const-string v1, "="

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 187
    array-length v1, p0

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x1

    .line 191
    aget-object p0, p0, v1

    const-string v2, "1"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v0
.end method


# virtual methods
.method public values()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/util/capability/CapabilityItem<",
            "*>;>;"
        }
    .end annotation

    .line 95
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->mValues:Ljava/util/List;

    return-object p0
.end method
