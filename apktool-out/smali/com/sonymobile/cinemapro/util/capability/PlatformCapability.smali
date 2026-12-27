.class public Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;
.super Ljava/lang/Object;
.source "PlatformCapability.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;,
        Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareTask;,
        Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;,
        Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;,
        Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$HolderType;
    }
.end annotation


# static fields
.field static final CAMERA_ID_MAIN_BACK:Ljava/lang/String; = "0"

.field static final CAMERA_ID_MAIN_FRONT:Ljava/lang/String; = "1"

.field private static CAPABILITY_VERSION:I = 0x1

.field private static final FILE_NAME:Ljava/lang/String; = "com.sonymobile.cinemapro.supported_values."

.field private static final KEY_VERSION:Ljava/lang/String; = "capability-version"

.field private static final NAGARA:Ljava/lang/String; = "taro"

.field private static final PLATFORM_NAME:Ljava/lang/String; = "platform"

.field private static final PREPARING_START_DELAY:J = 0x7d0L

.field private static final PREPARING_TIMEOUT:J = 0x3e8L

.field private static final SAGAMI:Ljava/lang/String; = "lahaina"

.field public static final TAG:Ljava/lang/String; = "PlatformCapability"

.field private static final YODO:Ljava/lang/String; = "kalama"

.field private static mHasDeviceError:Z

.field private static final sAvailableCameraIdsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sCameraCapabilityListMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            "Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;",
            ">;"
        }
    .end annotation
.end field

.field private static sCameraManager:Landroid/hardware/camera2/CameraManager;

.field private static sParameterHolderMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$HolderType;",
            "Lcom/sonymobile/cinemapro/util/capability/ParameterHolder;",
            ">;"
        }
    .end annotation
.end field

.field private static sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

.field private static sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

.field private static sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

.field private static sPrepareStateLock:Ljava/lang/Object;

.field private static sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private static sPreparingTaskFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$HolderType;",
            "Lcom/sonymobile/cinemapro/util/capability/ParameterHolder;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smprepareInternal(Ljava/util/concurrent/CountDownLatch;Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->prepareInternal(Ljava/util/concurrent/CountDownLatch;Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 92
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sAvailableCameraIdsMap:Ljava/util/Map;

    .line 105
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sParameterHolderMap:Ljava/util/Map;

    const/4 v0, 0x0

    .line 107
    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 114
    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    .line 115
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->IDLE:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 116
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static awaitPrepare()Z
    .locals 3

    const-wide/16 v0, 0x0

    .line 231
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->awaitPrepare(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    return v0
.end method

.method public static awaitPrepare(JLjava/util/concurrent/TimeUnit;)Z
    .locals 8

    const-string v0, "Fail state:"

    const-string v1, "Invoked state:"

    .line 239
    sget-object v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v2

    .line 240
    :try_start_0
    sget-boolean v3, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    new-array v3, v5, [Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v4

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 241
    :cond_0
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result v3

    aget v1, v1, v3

    const/4 v3, 0x2

    if-eq v1, v3, :cond_7

    const/4 v3, 0x3

    if-eq v1, v3, :cond_7

    .line 249
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    .line 250
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_1

    .line 253
    const-string p0, "Latch object for preparation of platform capability doesn\'t exist."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return v5

    :cond_1
    const-wide/16 v6, 0x0

    cmp-long v2, p0, v6

    if-lez v2, :cond_2

    .line 259
    :try_start_1
    invoke-virtual {v1, p0, p1, p2}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 260
    new-array p0, v5, [Ljava/lang/String;

    const-string p1, "Preparation of platform capability is timed-out."

    aput-object p1, p0, v4

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    goto :goto_0

    .line 263
    :cond_2
    invoke-virtual {v1}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 266
    :catch_0
    const-string p0, "Preparation of platform capability is interrupted."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 269
    :cond_3
    :goto_0
    sget-object p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter p0

    .line 270
    :try_start_2
    sget-object p1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object p2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result p2

    aget p1, p1, p2

    if-eq p1, v3, :cond_6

    .line 277
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_4

    new-array p1, v5, [Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v4

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 279
    :cond_4
    sget-object p1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    if-ne v1, p1, :cond_5

    .line 280
    sget-object p1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->TIMED_OUT:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object p1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 282
    :cond_5
    monitor-exit p0

    return v4

    .line 272
    :cond_6
    monitor-exit p0

    return v5

    :catchall_0
    move-exception p1

    .line 284
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    .line 244
    :cond_7
    :try_start_3
    monitor-exit v2

    return v5

    :catchall_1
    move-exception p0

    .line 250
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public static getActiveArraySize(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/graphics/Rect;
    .locals 0

    .line 876
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->ACTIVE_ARRAY_SIZE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Rect;

    return-object p0
.end method

.method public static getAvailableCameraIdsMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 423
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sAvailableCameraIdsMap:Ljava/util/Map;

    return-object v0
.end method

.method public static getAwbColorCompensationAbFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Landroid/util/Range<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 829
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->AWB_AB_FLOAT_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    return-object p0
.end method

.method public static getAwbColorCompensationGmFloat(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Landroid/util/Range<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 833
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->AWB_GM_FLOAT_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    return-object p0
.end method

.method public static getCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;
    .locals 0

    .line 434
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    return-object p0
.end method

.method public static getCameraOrientation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 0

    .line 951
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->SENSOR_ORIENTATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static getDefaultLogicalMultiCameraMode(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 0

    .line 1103
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isLogicalMultiCameraOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static getExposureCompensationStep(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F
    .locals 0

    .line 765
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->EV_STEP:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public static getFileNameForCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/String;
    .locals 2

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "com.sonymobile.cinemapro.supported_values."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->getCameraDeviceId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFileNameForPlatformCapability()Ljava/lang/String;
    .locals 1

    .line 146
    const-string v0, "com.sonymobile.cinemapro.supported_values.platform"

    return-object v0
.end method

.method public static getHistogramBucketCount(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 0

    .line 1428
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HISTOGRAM_BUCKET_COUNT:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static getHolder(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$HolderType;)Lcom/sonymobile/cinemapro/util/capability/ParameterHolder;
    .locals 7

    .line 1041
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sParameterHolderMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1042
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPreparingTaskFuture:Ljava/util/concurrent/Future;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 1044
    :try_start_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 1045
    new-array v0, v1, [Ljava/lang/String;

    const-string v3, "getHolder: get holders: E"

    aput-object v3, v0, v2

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1047
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sParameterHolderMap:Ljava/util/Map;

    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPreparingTaskFuture:Ljava/util/concurrent/Future;

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x3e8

    .line 1048
    invoke-interface {v3, v5, v6, v4}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 1047
    invoke-interface {v0, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1049
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    .line 1050
    new-array v0, v1, [Ljava/lang/String;

    const-string v1, "getHolder: get holders: X"

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1059
    :cond_1
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1060
    :try_start_1
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 1061
    monitor-exit v0

    goto/16 :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1057
    :try_start_2
    const-string v1, "Preparing failed"

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1059
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1060
    :try_start_3
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 1061
    monitor-exit v0

    goto/16 :goto_1

    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0

    :catch_1
    move-exception v0

    .line 1055
    :try_start_4
    const-string v1, "Preparing interrupted"

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1059
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1060
    :try_start_5
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 1061
    monitor-exit v0

    goto :goto_1

    :catchall_3
    move-exception p0

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p0

    :catch_2
    move-exception v0

    .line 1053
    :try_start_6
    const-string v1, "Preparing timed out"

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1059
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1060
    :try_start_7
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 1061
    monitor-exit v0

    goto :goto_1

    :catchall_4
    move-exception p0

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    throw p0

    .line 1059
    :goto_0
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1060
    :try_start_8
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 1061
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 1062
    throw p0

    :catchall_5
    move-exception p0

    .line 1061
    :try_start_9
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    throw p0

    .line 1065
    :cond_2
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPreparingTaskFuture:Ljava/util/concurrent/Future;

    invoke-interface {v0, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 1066
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1067
    :try_start_a
    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v3}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 1068
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 1071
    :try_start_b
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_3

    .line 1072
    new-array v0, v1, [Ljava/lang/String;

    const-string v3, "getHolder: call directly: E"

    aput-object v3, v0, v2

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1074
    :cond_3
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sParameterHolderMap:Ljava/util/Map;

    new-instance v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;-><init>(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask-IA;)V

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;->call()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1075
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_4

    .line 1076
    new-array v0, v1, [Ljava/lang/String;

    const-string v1, "getHolder: call directly: X"

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    goto :goto_1

    :catch_3
    move-exception v0

    .line 1079
    const-string v1, "Failed to call directly"

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :catchall_6
    move-exception p0

    .line 1068
    :try_start_c
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    throw p0

    .line 1083
    :cond_4
    :goto_1
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sParameterHolderMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/capability/ParameterHolder;

    return-object p0
.end method

.method public static getHybridZoomMinFrameDuration(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J
    .locals 2

    .line 1266
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HYBRID_ZOOM_MIN_FRAME_DURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getHybridZoomRatioRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Landroid/util/Range<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 1645
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HYBRID_ZOOM_RATIO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    return-object p0
.end method

.method public static getLensFacing(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 0

    .line 880
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->LENS_FACING:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;
    .locals 3

    .line 448
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p0, :cond_1

    .line 454
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 455
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sCameraCapabilityListMap:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 456
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sCameraCapabilityListMap:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    monitor-exit v0

    return-object p0

    .line 458
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 459
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Capabilities are not cached for camera:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception p0

    .line 458
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 452
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "CameraId is null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 449
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "PlatformCapability is not prepared."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getMaxAwbColorCompensationAb(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/Integer;
    .locals 0

    .line 813
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_AWB_AB:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0
.end method

.method public static getMaxAwbColorCompensationGm(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/Integer;
    .locals 0

    .line 821
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_AWB_GM:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0
.end method

.method public static getMaxExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 0

    .line 757
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->EV_MAX:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static getMaxHdrShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J
    .locals 2

    .line 785
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_HDR_SHUTTER_SPEED:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getMaxHistogramCount(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 0

    .line 1432
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_HISTOGRAM_COUNT:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static getMaxNumDetectedFaces(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 0

    .line 841
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_NUM_FACE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static getMaxNumFocusAreas(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 0

    .line 737
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_NUM_FOCUS_AREA:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static getMaxPreviewFps(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 4

    .line 862
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedPreviewFpsRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 864
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    if-eqz v1, :cond_0

    .line 865
    array-length v2, v1

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    .line 866
    aget v1, v1, v2

    if-ge v0, v1, :cond_0

    move v0, v1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static getMaxShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J
    .locals 2

    .line 777
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_SHUTTER_SPEED:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getMaxZoomRatio(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F
    .locals 0

    .line 884
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_ZOOM_RATIO:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public static getMinAwbColorCompensationAb(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/Integer;
    .locals 0

    .line 817
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MIN_AWB_AB:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0
.end method

.method public static getMinAwbColorCompensationGm(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/Integer;
    .locals 0

    .line 825
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MIN_AWB_GM:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0
.end method

.method public static getMinExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I
    .locals 0

    .line 761
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->EV_MIN:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static getMinExposureTimeLimit(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J
    .locals 2

    .line 915
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MIN_SHUTTER_SPEED_LIMIT:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getMinHdrShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J
    .locals 2

    .line 789
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MIN_HDR_SHUTTER_SPEED:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getMinShutterSpeed(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J
    .locals 2

    .line 781
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MIN_SHUTTER_SPEED:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getOpticalZoomRatioRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 1521
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->OPTICAL_ZOOM_RATIO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getPeakingColors(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1635
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->PEAKING_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getSensorName(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/String;
    .locals 0

    .line 444
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->SENSOR_NAME:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static getSupportedAbRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[I
    .locals 1

    .line 664
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinAwbColorCompensationAb(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxAwbColorCompensationAb(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static getSupportedAeModes(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 769
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->AE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getSupportedApertures(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 1484
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->APERTURE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getSupportedFocalLength(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 729
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSonyFocalLengthSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 730
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->SONY_FOCAL_LENGTH:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0

    .line 732
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->ANDROID_FOCAL_LENGTH:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getSupportedFocusAreaModes(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 753
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->FOCUS_AREA:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getSupportedFocusModes(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 717
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->FOCUS_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getSupportedGmRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[I
    .locals 1

    .line 675
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinAwbColorCompensationGm(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxAwbColorCompensationGm(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static getSupportedHighSpeedMinFrameDuration(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)J
    .locals 3

    .line 1218
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HIGH_SPEED_MIN_FRAME_DURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/util/capability/MinimumDurationConfiguration;

    .line 1219
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, v0, Lcom/sonymobile/cinemapro/util/capability/MinimumDurationConfiguration;->width:I

    if-ne v1, v2, :cond_0

    .line 1220
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, v0, Lcom/sonymobile/cinemapro/util/capability/MinimumDurationConfiguration;->height:I

    if-ne v1, v2, :cond_0

    .line 1221
    iget-wide p0, v0, Lcom/sonymobile/cinemapro/util/capability/MinimumDurationConfiguration;->minDuration:J

    return-wide p0

    :cond_1
    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method public static getSupportedHighSpeedVideoFpsRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;",
            ")",
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation

    .line 1278
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1281
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HIGH_SPEED_VIDEO_CONFIGURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1282
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/util/capability/HighSpeedVideoConfiguration;

    .line 1283
    iget v2, v1, Lcom/sonymobile/cinemapro/util/capability/HighSpeedVideoConfiguration;->width:I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/sonymobile/cinemapro/util/capability/HighSpeedVideoConfiguration;->height:I

    .line 1284
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 1285
    iget v2, v1, Lcom/sonymobile/cinemapro/util/capability/HighSpeedVideoConfiguration;->fpsMin:I

    iget v1, v1, Lcom/sonymobile/cinemapro/util/capability/HighSpeedVideoConfiguration;->fpsMax:I

    filled-new-array {v2, v1}, [I

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static getSupportedIsoRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Ljava/lang/Boolean;)Landroid/util/Range;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            "Ljava/lang/Boolean;",
            ")",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 795
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 796
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p1

    iget-object p1, p1, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HDR_HYBRID_ZOOM_ISO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Range;

    goto :goto_0

    .line 798
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p1

    iget-object p1, p1, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HDR_ISO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Range;

    .line 800
    :goto_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->ISO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 801
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p1

    iget-object p1, p1, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->ISO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Range;

    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_800:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getIsoValue()I

    move-result v0

    if-le p1, v0, :cond_1

    .line 802
    new-instance p1, Landroid/util/Range;

    .line 803
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->ISO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_800:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getIsoValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    return-object p1

    .line 805
    :cond_1
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->ISO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    return-object p0

    :cond_2
    return-object p1
.end method

.method public static getSupportedLooks(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 892
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->LOOK:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getSupportedMaxFrameDuration(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J
    .locals 2

    .line 1256
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_FRAME_DURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getSupportedMinFrameDuration(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)J
    .locals 3

    .line 1236
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MIN_FRAME_DURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/util/capability/MinimumDurationConfiguration;

    .line 1237
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, v0, Lcom/sonymobile/cinemapro/util/capability/MinimumDurationConfiguration;->width:I

    if-ne v1, v2, :cond_0

    .line 1238
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, v0, Lcom/sonymobile/cinemapro/util/capability/MinimumDurationConfiguration;->height:I

    if-ne v1, v2, :cond_0

    .line 1239
    iget-wide p0, v0, Lcom/sonymobile/cinemapro/util/capability/MinimumDurationConfiguration;->minDuration:J

    return-wide p0

    :cond_1
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public static getSupportedPreviewFpsRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation

    .line 857
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->FPS_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getSupportedPreviewSizes(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 853
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->PREVIEW_SIZE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getSupportedVideoConfigurationMapList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;",
            ")",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;",
            ">;"
        }
    .end annotation

    .line 1466
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1467
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->VIDEO_CONFIGURATION_MAP:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;

    .line 1468
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v2

    .line 1469
    iget v3, v1, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;->width:I

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v4

    if-ne v3, v4, :cond_0

    iget v3, v1, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;->height:I

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-ne v3, v2, :cond_0

    .line 1470
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static getSupportedWbTemperatureRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Landroid/util/Range<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 654
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->WB_TEMPERATURE_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    return-object p0
.end method

.method public static getSupportedWhiteBalance(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 773
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static getVideoHdrRecordingProfile()I
    .locals 1

    .line 935
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$HolderType;->MEDIA_CODEC:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$HolderType;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getHolder(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$HolderType;)Lcom/sonymobile/cinemapro/util/capability/ParameterHolder;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/util/capability/MediaCodecParametersHolder;

    if-nez v0, :cond_0

    .line 938
    const-string v0, "parameter is not prepared"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 941
    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/util/capability/MediaCodecParametersHolder;->getVideoHdrProfile()I

    move-result v0

    return v0
.end method

.method public static getWideZoomTargetRatio(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F
    .locals 0

    .line 888
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->WIDE_ZOOM_TARGET_RATIO:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public static getZoomRatios(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 896
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxZoomRatio(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)F

    move-result p0

    .line 898
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x78

    if-gt v1, v2, :cond_0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float v3, p0, v2

    int-to-float v4, v1

    mul-float/2addr v3, v4

    const/high16 v4, 0x42f00000    # 120.0f

    div-float/2addr v3, v4

    add-float/2addr v3, v2

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v3, v2

    .line 901
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 903
    :cond_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "getZoomRatios() : "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-object v0
.end method

.method public static hasDeviceError()Z
    .locals 1

    .line 1115
    sget-boolean v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->mHasDeviceError:Z

    return v0
.end method

.method public static isAndroidFocalLengthSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 721
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->ANDROID_FOCAL_LENGTH:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static isAwbAbCompensationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 625
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_AWB_AB:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 626
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MIN_AWB_AB:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    .line 627
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-le v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isAwbAbGmCompensationFloatSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 3

    .line 637
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->AWB_AB_FLOAT_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 638
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v1

    iget-object v1, v1, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->AWB_AB_FLOAT_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Range;

    invoke-virtual {v1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 639
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v2

    iget-object v2, v2, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->AWB_GM_FLOAT_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Range;

    invoke-virtual {v2}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    .line 640
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->AWB_GM_FLOAT_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    .line 641
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    cmpl-float p0, v0, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isAwbGmCompensationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 631
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MAX_AWB_GM:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 632
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MIN_AWB_GM:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    .line 633
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-le v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isAwbLockSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 685
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->AWB_LOCK:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_0

    .line 686
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isBuildFingerprintModified(Landroid/content/SharedPreferences;)Z
    .locals 4

    .line 564
    const-string v0, "android.os.Build.FINGERPRINT"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    return v2

    .line 567
    :cond_0
    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 568
    sget-object v0, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 569
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 570
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "version mismatch: cached: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", current : "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return v2

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static isCameraIdSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 3

    .line 1387
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1388
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sCameraCapabilityListMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    if-ne v2, p0, :cond_0

    .line 1390
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 1393
    :cond_1
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p0

    .line 1394
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static isDistortionCorrectionSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 1583
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->DISTORTION_CORRECTION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_0

    .line 1585
    const-string v0, "fast"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isExternalCameraSupported()Z
    .locals 2

    .line 1403
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1404
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->EXTERNAL_CAMERA:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 1405
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isFaceDetectionAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 845
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSmileDetectionAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    return p0
.end method

.method public static isFocusSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 703
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->FOCUS_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const-string v0, "fixed"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static isFrameDurationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z
    .locals 9

    .line 1301
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedPreviewFpsRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object v0

    .line 1303
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    const/4 v3, 0x1

    .line 1304
    aget v1, v1, v3

    if-ne p1, v1, :cond_0

    .line 1305
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedMaxFrameDuration(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J

    move-result-wide v0

    .line 1306
    sget-object v4, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    int-to-float p1, p1

    invoke-virtual {v4, p1}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFrameDuration(F)J

    move-result-wide v4

    .line 1307
    array-length p1, p2

    move v6, v2

    :goto_0
    if-ge v6, p1, :cond_3

    aget-object v7, p2, v6

    .line 1308
    invoke-static {p0, v7}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedMinFrameDuration(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)J

    move-result-wide v7

    cmp-long v7, v4, v7

    if-ltz v7, :cond_2

    cmp-long v7, v4, v0

    if-lez v7, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v2

    :cond_3
    return v3

    :cond_4
    return v2
.end method

.method public static isHighQualitySnapshotModeAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 1016
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HIGH_QUALITY_SNAPSHOT_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isHighSpeedFpsSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z
    .locals 6

    .line 1349
    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    aget-object v3, p2, v2

    .line 1351
    invoke-static {p0, v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedHighSpeedVideoFpsRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Ljava/util/List;

    move-result-object v3

    .line 1352
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 1353
    aget v5, v4, v1

    if-ne p1, v5, :cond_0

    const/4 v5, 0x1

    aget v4, v4, v5

    if-ne p1, v4, :cond_0

    return v5

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static isHighSpeedFrameDurationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;F[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z
    .locals 8

    .line 1329
    sget-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFrameDuration(F)J

    move-result-wide v0

    .line 1330
    array-length p1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, p1, :cond_1

    aget-object v4, p2, v3

    .line 1331
    invoke-static {p0, v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedHighSpeedMinFrameDuration(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v6, v4, v6

    if-eqz v6, :cond_0

    cmp-long v4, v0, v4

    if-ltz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public static isHighSpeedVideoSupported([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Z
    .locals 5

    .line 1368
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAvailableCameraIdsMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 1369
    array-length v3, p0

    :goto_0
    if-ge v2, v3, :cond_0

    aget-object v4, p0, v2

    .line 1371
    invoke-static {v1, v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedHighSpeedVideoFpsRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Ljava/util/List;

    move-result-object v4

    .line 1372
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method

.method public static isHistogramSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 1423
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HISTOGRAM:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1424
    const-string v0, "luminance"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isHybridZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 2

    .line 1655
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HYBRID_ZOOM_RATIO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HYBRID_ZOOM_RATIO_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 1656
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Range;

    invoke-virtual {p0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    cmpl-float p0, p0, v1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isIntelligentActiveSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z
    .locals 1

    .line 1185
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    if-ne p4, v0, :cond_1

    .line 1186
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->getBooleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1187
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->INTELLIGENT_ACTIVE_HDR_MFHDR_CONFIGURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    .line 1188
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->INTELLIGENT_ACTIVE_MFHDR_CONFIGURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    .line 1190
    :cond_1
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->getBooleanValue()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1191
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->INTELLIGENT_ACTIVE_HDR_CONFIGURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    .line 1192
    :cond_2
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->INTELLIGENT_ACTIVE_CONFIGURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1197
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/util/capability/VideoConfiguration;

    .line 1198
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object p4

    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result p4

    iget v0, p2, Lcom/sonymobile/cinemapro/util/capability/VideoConfiguration;->mWidth:I

    if-ne p4, v0, :cond_3

    .line 1199
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object p4

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result p4

    iget v0, p2, Lcom/sonymobile/cinemapro/util/capability/VideoConfiguration;->mHeight:I

    if-ne p4, v0, :cond_3

    iget p2, p2, Lcom/sonymobile/cinemapro/util/capability/VideoConfiguration;->mFps:I

    if-gt p3, p2, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public static isLogicalMultiCameraOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 1093
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->LOGICAL_MULTI_CAMERA_OPTICAL_ZOOM:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isManualFocusSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 690
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MANUAL_FOCUS:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_0

    .line 691
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isMeteredManualSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 1414
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->METERED_MANUAL:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isMultiAutoFocusSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 745
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedFocusAreaModes(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 747
    const-string v0, "multi"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isMultiFrameHdrModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 1543
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->MULTI_FRAME_HDR_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1544
    const-string v0, "on-multi-frame-hdr"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isMultiFrameHdrModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;IZ)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    return v0

    .line 1561
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->VIDEO_CONFIGURATION_MAP:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1563
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;

    .line 1564
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p3, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;->width:I

    if-ne v1, v2, :cond_1

    .line 1565
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, p3, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;->height:I

    if-ne v1, v2, :cond_1

    iget v1, p3, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;->fpsMin:I

    if-lt p2, v1, :cond_1

    iget v1, p3, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;->fpsMax:I

    if-gt p2, v1, :cond_1

    iget p3, p3, Lcom/sonymobile/cinemapro/util/capability/VideoConfigurationMap;->functions:I

    and-int/lit8 p3, p3, 0x8

    if-eqz p3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public static isNagaraBoard()Z
    .locals 2

    .line 1502
    sget-object v0, Landroid/os/Build;->BOARD:Ljava/lang/String;

    const-string v1, "taro"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isObjectTrackingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 695
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->OBJECT_TRACKING:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isOisEisSyncSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 979
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->OIS_EIS_SYNC:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isOpticalStabilizationSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 2

    .line 961
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->OPTICAL_STABILIZATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 963
    const-string v1, "on"

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method public static isOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 1531
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getOpticalZoomRatioRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p0

    .line 1533
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-static {p0}, Ljava/util/Collections;->min(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    cmpl-float p0, v0, p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isPeakingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 2

    .line 1619
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->PEAKING_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1620
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1621
    const-string v1, "off"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isPowerSavingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 2

    .line 909
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->POWER_SAVING_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 910
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 911
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "off"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public static isPrepared()Z
    .locals 4

    .line 406
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 407
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    .line 417
    monitor-exit v0

    return v3

    .line 409
    :cond_0
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sCameraCapabilityListMap:Ljava/util/Map;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    if-eqz v1, :cond_1

    const/4 v3, 0x1

    :cond_1
    monitor-exit v0

    return v3

    .line 412
    :cond_2
    monitor-exit v0

    return v3

    :catchall_0
    move-exception v1

    .line 419
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isRearMicSupported()Z
    .locals 2

    .line 1452
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1453
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->REAR_MIC:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 1454
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isSagamiBoard()Z
    .locals 2

    .line 1493
    sget-object v0, Landroid/os/Build;->BOARD:Ljava/lang/String;

    const-string v1, "lahaina"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isSceneRecognitionSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 837
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->SCENE_RECOGNITION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static isSharedPreferencesValid(Landroid/content/SharedPreferences;)Z
    .locals 1

    .line 555
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isBuildFingerprintModified(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isVersionModified(Landroid/content/SharedPreferences;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    .line 556
    :cond_1
    :goto_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_2

    const-string p0, "prefs is invalid."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static isSmileDetectionAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 849
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->SMILE_DETECTION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isSonyFocalLengthSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 725
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->SONY_FOCAL_LENGTH:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static isSteadyShotSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z
    .locals 1

    .line 1148
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    if-ne p4, v0, :cond_1

    .line 1149
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->getBooleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1150
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->STEADY_SHOT_HDR_MFHDR_CONFIGURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    .line 1151
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->STEADY_SHOT_MFHDR_CONFIGURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    .line 1153
    :cond_1
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->getBooleanValue()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1154
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->STEADY_SHOT_HDR_CONFIGURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    .line 1155
    :cond_2
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->STEADY_SHOT_CONFIGURATION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 1160
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/util/capability/VideoConfiguration;

    .line 1161
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object p4

    invoke-virtual {p4}, Landroid/graphics/Rect;->width()I

    move-result p4

    iget v0, p2, Lcom/sonymobile/cinemapro/util/capability/VideoConfiguration;->mWidth:I

    if-ne p4, v0, :cond_3

    .line 1162
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object p4

    invoke-virtual {p4}, Landroid/graphics/Rect;->height()I

    move-result p4

    iget v0, p2, Lcom/sonymobile/cinemapro/util/capability/VideoConfiguration;->mHeight:I

    if-ne p4, v0, :cond_3

    iget p2, p2, Lcom/sonymobile/cinemapro/util/capability/VideoConfiguration;->mFps:I

    if-gt p3, p2, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public static isSuperWideSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 4

    .line 708
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->WIDE_ZOOM_TARGET_RATIO:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    float-to-double v0, p0

    const-wide v2, 0x3ff028f5c28f5c29L    # 1.01

    cmpl-double p0, v0, v2

    if-lez p0, :cond_1

    .line 709
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_0

    const-string p0, "isSuperWideSupported() SUPPORT"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    const/4 p0, 0x1

    return p0

    .line 712
    :cond_1
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_2

    const-string p0, "isSuperWideSupported() NOT SUPPORT"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static isTouchFocusSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 741
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxNumFocusAreas(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p0

    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isTrackingFocusDuringLockSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 699
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->TRACKING_FOCUS_DURING_LOCK:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isUsecaseAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 991
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->USECASE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 992
    const-string v0, "usecase_video"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isVagueControlModeAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 1004
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->VAGUE_CONTROL_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static isVersionModified(Landroid/content/SharedPreferences;)Z
    .locals 3

    .line 579
    const-string v0, "capability-version"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    return v2

    :cond_0
    const/4 v1, 0x0

    .line 582
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 583
    sget v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->CAPABILITY_VERSION:I

    if-eq p0, v0, :cond_2

    .line 584
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "version mismatch: cached: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ", current : "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->CAPABILITY_VERSION:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return v2

    :cond_2
    return v1
.end method

.method public static isVideoHdrSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 0

    .line 925
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->HDR_VIDEO_SUPPORTED:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static isVideoSensitivitySmoothingModeSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 1

    .line 1602
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->SENSITIVITY_SMOOTHING_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_0

    .line 1604
    const-string v0, "on"

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isVideoStabilizationModeAvailable(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 2

    .line 1028
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->VIDEO_STABILIZATION_MODE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 1030
    const-string v1, "on"

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v0
.end method

.method public static isVideoStabilizerSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z
    .locals 1

    .line 1130
    invoke-static {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSteadyShotSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1131
    invoke-static {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isIntelligentActiveSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;ILcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isWbTemperatureSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z
    .locals 2

    .line 645
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const-string v1, "temperature1"

    .line 646
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 647
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    const-string v1, "temperature2"

    .line 648
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 649
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const-string v0, "temperature3"

    .line 650
    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isWindNoiseReductionSupported()Z
    .locals 2

    .line 1441
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1442
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->WIND_NOISE_REDUCTION:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 1443
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static isYodoBoard()Z
    .locals 2

    .line 1511
    sget-object v0, Landroid/os/Build;->BOARD:Ljava/lang/String;

    const-string v1, "kalama"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static loadCameraCapabilityFromDevice(Landroid/content/Context;Landroid/hardware/camera2/CameraManager;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;
    .locals 4

    const-string v0, "Mandatory capabilities could not be retrieved. fps-range is empty:"

    .line 515
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked cameraId:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 519
    :try_start_0
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->getCameraDeviceId()Ljava/lang/String;

    move-result-object p2

    .line 518
    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p1

    .line 520
    new-instance p2, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    new-instance v2, Lcom/sonymobile/cinemapro/util/capability/CameraStaticParameters;

    invoke-direct {v2, p1}, Lcom/sonymobile/cinemapro/util/capability/CameraStaticParameters;-><init>(Landroid/hardware/camera2/CameraCharacteristics;)V

    invoke-direct {p2, p0, v2}, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/util/capability/CameraStaticParameters;)V

    .line 524
    iget-object p0, p2, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->FPS_RANGE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    .line 525
    iget-object p1, p2, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->PREVIEW_SIZE:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 533
    :cond_0
    new-array p0, v3, [Ljava/lang/String;

    const-string p1, "CameraCapabilities are loadded from device."

    aput-object p1, p0, v2

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-object p2

    .line 527
    :cond_1
    :goto_0
    new-array p2, v3, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " preview-size is empty:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p2, v2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    .line 536
    const-string p1, "Fail to load capabilities from device."

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method private static loadCameraCapabilityFromPreferences(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;
    .locals 2

    .line 471
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoked cameraId:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 474
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getFileNameForCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/String;

    move-result-object p1

    .line 473
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->loadPreferences(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 478
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    return-object v0
.end method

.method private static loadPlatformCapabilityFromDevice(Landroid/content/Context;)Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;
    .locals 3

    .line 544
    :try_start_0
    new-instance v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 546
    new-array p0, p0, [Ljava/lang/String;

    const-string v1, "PlatformCapabilities are loaded from device."

    const/4 v2, 0x0

    aput-object v1, p0, v2

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 549
    const-string v0, "Fail to load PlatformCapabilities from device."

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static loadPlatformCapabilityFromPreferences(Landroid/content/Context;)Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;
    .locals 2

    .line 483
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getFileNameForPlatformCapability()Ljava/lang/String;

    move-result-object v0

    .line 482
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->loadPreferences(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 487
    :cond_0
    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    return-object v1
.end method

.method private static loadPreferences(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences;
    .locals 3

    const/4 v0, 0x0

    .line 493
    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->getSharedPreferences(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x0

    .line 494
    const-string v1, "shared-preferences is not valid: name = "

    if-nez p0, :cond_0

    .line 495
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-object v0

    .line 498
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSharedPreferencesValid(Landroid/content/SharedPreferences;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 499
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loaded from shared-preferences: name = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-object p0

    .line 502
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->i([Ljava/lang/String;)V

    .line 503
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-object v0
.end method

.method public static prepareAsync(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;)V
    .locals 7

    const-string v0, "Invoked state:"

    .line 175
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->hasDeviceError()Z

    move-result v1

    const/4 v2, 0x0

    .line 176
    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->setDeviceError(Z)V

    .line 177
    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v3

    .line 178
    :try_start_0
    sget-boolean v4, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    new-array v4, v5, [Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v2

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    if-eqz v1, :cond_2

    .line 181
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->IDLE:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 182
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    if-eqz v1, :cond_1

    .line 183
    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    .line 185
    :cond_1
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sCameraCapabilityListMap:Ljava/util/Map;

    if-eqz v1, :cond_2

    .line 186
    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 187
    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sCameraCapabilityListMap:Ljava/util/Map;

    .line 190
    :cond_2
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result v2

    aget v1, v1, v2

    if-eq v1, v5, :cond_4

    .line 199
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result v1

    if-nez v1, :cond_3

    .line 200
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 202
    :cond_3
    const-string v1, "PlatformCapability"

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildScheduledExecutor(Ljava/lang/String;I)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 203
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->RUNNING:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 204
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v1, v5}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    sput-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    .line 205
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareTask;

    sget-object v4, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v4, p0, v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareTask;-><init>(Ljava/util/concurrent/CountDownLatch;Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareTask-IA;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 206
    monitor-exit v3

    return-void

    .line 192
    :cond_4
    monitor-exit v3

    return-void

    :catchall_0
    move-exception p0

    .line 206
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static prepareInternal(Ljava/util/concurrent/CountDownLatch;Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;)V
    .locals 17

    move-object/from16 v1, p0

    const-string v0, "Preparation of platform capability is finished with Illegal state. state:"

    const-string v2, "Preparation of platform capability is finished with Illegal state. state:"

    .line 292
    sget-object v3, Lcom/sonymobile/cinemapro/common/util/PerfLog;->PLATFORM_CAPABILITY_PREPARE:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 293
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 294
    const-class v4, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/CameraManager;

    .line 299
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    const-wide/16 v6, 0x7d0

    const/4 v8, 0x0

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x1

    const/4 v12, 0x0

    .line 302
    :try_start_0
    invoke-static {v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->loadPlatformCapabilityFromPreferences(Landroid/content/Context;)Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    move-result-object v13

    if-nez v13, :cond_0

    .line 305
    invoke-static {v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->loadPlatformCapabilityFromDevice(Landroid/content/Context;)Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    move-result-object v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    move v14, v11

    goto :goto_0

    :cond_0
    move v14, v12

    :goto_0
    if-nez v13, :cond_5

    .line 355
    sget-object v15, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v15

    .line 356
    :try_start_1
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v11, :cond_2

    if-eq v0, v10, :cond_1

    if-eq v0, v9, :cond_1

    goto :goto_1

    .line 359
    :cond_1
    new-array v0, v11, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    goto :goto_1

    .line 365
    :cond_2
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    if-ne v1, v0, :cond_3

    .line 366
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->IDLE:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 392
    :cond_3
    :goto_1
    invoke-virtual/range {p0 .. p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 393
    invoke-interface/range {p1 .. p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;->onPrepared()V

    .line 395
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_4

    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "prepare: request preparing parameters"

    aput-object v1, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 396
    :cond_4
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;

    invoke-direct {v1, v8}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;-><init>(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask-IA;)V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 397
    invoke-interface {v0, v1, v6, v7, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/util/concurrent/Callable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPreparingTaskFuture:Ljava/util/concurrent/Future;

    .line 399
    monitor-exit v15

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 312
    :cond_5
    :try_start_2
    iget-object v2, v13, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->PRODUCT_NAME:Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_a

    .line 314
    new-array v2, v11, [Ljava/lang/String;

    const-string v3, "Product name can\'t be determined!"

    aput-object v3, v2, v12

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 355
    sget-object v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v2

    .line 356
    :try_start_3
    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object v4, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result v4

    aget v3, v3, v4

    if-eq v3, v11, :cond_7

    if-eq v3, v10, :cond_6

    if-eq v3, v9, :cond_6

    goto :goto_2

    .line 359
    :cond_6
    new-array v3, v11, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v12

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    goto :goto_2

    .line 365
    :cond_7
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    if-ne v1, v0, :cond_8

    .line 366
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->IDLE:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 392
    :cond_8
    :goto_2
    invoke-virtual/range {p0 .. p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 393
    invoke-interface/range {p1 .. p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;->onPrepared()V

    .line 395
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_9

    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "prepare: request preparing parameters"

    aput-object v1, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 396
    :cond_9
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;

    invoke-direct {v1, v8}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;-><init>(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask-IA;)V

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 397
    invoke-interface {v0, v1, v6, v7, v3}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/util/concurrent/Callable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPreparingTaskFuture:Ljava/util/concurrent/Future;

    .line 399
    monitor-exit v2

    return-void

    :catchall_1
    move-exception v0

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    .line 316
    :cond_a
    :try_start_4
    const-string v0, "Unknown"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 317
    new-array v0, v11, [Ljava/lang/String;

    const-string v15, "Product name: Unknown"

    aput-object v15, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 321
    :cond_b
    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/ProductsSensorMap;->get(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 322
    sget-object v15, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sAvailableCameraIdsMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v6, v16

    check-cast v6, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/device/CameraInfo;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/CameraInfo;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v15, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v6, 0x7d0

    goto :goto_3

    .line 325
    :cond_c
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sAvailableCameraIdsMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11

    .line 326
    new-array v0, v11, [Ljava/lang/String;

    const-string v2, "Camera list could not be retrieved from camera device."

    aput-object v2, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 355
    sget-object v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v2

    .line 356
    :try_start_5
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v11, :cond_e

    if-eq v0, v10, :cond_d

    if-eq v0, v9, :cond_d

    goto :goto_4

    .line 359
    :cond_d
    new-array v0, v11, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Preparation of platform capability is finished with Illegal state. state:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    goto :goto_4

    .line 365
    :cond_e
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    if-ne v1, v0, :cond_f

    .line 366
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->IDLE:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 392
    :cond_f
    :goto_4
    invoke-virtual/range {p0 .. p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 393
    invoke-interface/range {p1 .. p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;->onPrepared()V

    .line 395
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_10

    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "prepare: request preparing parameters"

    aput-object v1, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 396
    :cond_10
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;

    invoke-direct {v1, v8}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;-><init>(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask-IA;)V

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x7d0

    .line 397
    invoke-interface {v0, v1, v4, v5, v3}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/util/concurrent/Callable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPreparingTaskFuture:Ljava/util/concurrent/Future;

    .line 399
    monitor-exit v2

    return-void

    :catchall_2
    move-exception v0

    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v0

    .line 331
    :cond_11
    :try_start_6
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v12

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 334
    invoke-static {v3, v6}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->loadCameraCapabilityFromPreferences(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v7

    if-nez v7, :cond_12

    .line 338
    invoke-static {v3, v4, v6}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->loadCameraCapabilityFromDevice(Landroid/content/Context;Landroid/hardware/camera2/CameraManager;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    move-result-object v7

    move v2, v11

    :cond_12
    if-nez v7, :cond_17

    .line 343
    new-array v0, v11, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Platform capability could not load cameraCapabilityList for camera:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 344
    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v12

    .line 343
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 355
    sget-object v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v2

    .line 356
    :try_start_7
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result v3

    aget v0, v0, v3

    if-eq v0, v11, :cond_14

    if-eq v0, v10, :cond_13

    if-eq v0, v9, :cond_13

    goto :goto_6

    .line 359
    :cond_13
    new-array v0, v11, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Preparation of platform capability is finished with Illegal state. state:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    goto :goto_6

    .line 365
    :cond_14
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    if-ne v1, v0, :cond_15

    .line 366
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->IDLE:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 392
    :cond_15
    :goto_6
    invoke-virtual/range {p0 .. p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 393
    invoke-interface/range {p1 .. p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;->onPrepared()V

    .line 395
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_16

    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "prepare: request preparing parameters"

    aput-object v1, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 396
    :cond_16
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;

    invoke-direct {v1, v8}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;-><init>(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask-IA;)V

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x7d0

    .line 397
    invoke-interface {v0, v1, v4, v5, v3}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/util/concurrent/Callable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPreparingTaskFuture:Ljava/util/concurrent/Future;

    .line 399
    monitor-exit v2

    return-void

    :catchall_3
    move-exception v0

    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    throw v0

    .line 347
    :cond_17
    :try_start_8
    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto/16 :goto_5

    .line 355
    :cond_18
    sget-object v6, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v6

    .line 356
    :try_start_9
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object v7, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result v7

    aget v0, v0, v7

    if-eq v0, v11, :cond_1a

    if-eq v0, v10, :cond_19

    if-eq v0, v9, :cond_19

    goto :goto_8

    .line 359
    :cond_19
    new-array v0, v11, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Preparation of platform capability is finished with Illegal state. state:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    goto :goto_8

    .line 365
    :cond_1a
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    if-ne v1, v0, :cond_1d

    .line 366
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->IDLE:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 368
    sput-object v4, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sCameraManager:Landroid/hardware/camera2/CameraManager;

    .line 369
    sput-object v5, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sCameraCapabilityListMap:Ljava/util/Map;

    .line 370
    sput-object v13, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    if-eqz v2, :cond_1c

    .line 374
    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 373
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1b
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 376
    sget-object v4, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->EXTERNAL:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    if-eq v2, v4, :cond_1b

    .line 377
    invoke-static {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getFileNameForCameraCapability(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sCameraCapabilityListMap:Ljava/util/Map;

    .line 378
    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/util/capability/CameraCapabilityList;->values()Ljava/util/List;

    move-result-object v2

    .line 377
    invoke-static {v3, v4, v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->store(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)Z

    goto :goto_7

    :cond_1c
    if-eqz v14, :cond_1d

    .line 383
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    if-eqz v0, :cond_1d

    .line 384
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getFileNameForPlatformCapability()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPlatformCapabilityList:Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;

    .line 385
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapabilityList;->values()Ljava/util/List;

    move-result-object v2

    .line 384
    invoke-static {v3, v0, v2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->store(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)Z

    .line 392
    :cond_1d
    :goto_8
    invoke-virtual/range {p0 .. p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 393
    invoke-interface/range {p1 .. p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;->onPrepared()V

    .line 395
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1e

    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "prepare: request preparing parameters"

    aput-object v1, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 396
    :cond_1e
    sget-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;

    invoke-direct {v1, v8}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;-><init>(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask-IA;)V

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x7d0

    .line 397
    invoke-interface {v0, v1, v3, v4, v2}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/util/concurrent/Callable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPreparingTaskFuture:Ljava/util/concurrent/Future;

    .line 399
    monitor-exit v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 402
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->PLATFORM_CAPABILITY_PREPARE:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    return-void

    :catchall_4
    move-exception v0

    .line 399
    :try_start_a
    monitor-exit v6
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    throw v0

    :catchall_5
    move-exception v0

    .line 355
    sget-object v2, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareStateLock:Ljava/lang/Object;

    monitor-enter v2

    .line 356
    :try_start_b
    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$1;->$SwitchMap$com$sonymobile$cinemapro$util$capability$PlatformCapability$PrepareState:[I

    sget-object v4, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->ordinal()I

    move-result v4

    aget v3, v3, v4

    if-eq v3, v11, :cond_20

    if-eq v3, v10, :cond_1f

    if-eq v3, v9, :cond_1f

    goto :goto_9

    .line 359
    :cond_1f
    new-array v3, v11, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Preparation of platform capability is finished with Illegal state. state:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v12

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    goto :goto_9

    .line 365
    :cond_20
    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareLatch:Ljava/util/concurrent/CountDownLatch;

    if-ne v1, v3, :cond_21

    .line 366
    sget-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;->IDLE:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    sput-object v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareState:Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareState;

    .line 392
    :cond_21
    :goto_9
    invoke-virtual/range {p0 .. p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 393
    invoke-interface/range {p1 .. p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;->onPrepared()V

    .line 395
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_22

    new-array v1, v11, [Ljava/lang/String;

    const-string v3, "prepare: request preparing parameters"

    aput-object v3, v1, v12

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 396
    :cond_22
    sget-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPrepareTaskExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;

    invoke-direct {v3, v8}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask;-><init>(Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$PrepareParametersTask-IA;)V

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x7d0

    .line 397
    invoke-interface {v1, v3, v5, v6, v4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/util/concurrent/Callable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->sPreparingTaskFuture:Ljava/util/concurrent/Future;

    .line 399
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 400
    throw v0

    :catchall_6
    move-exception v0

    .line 399
    :try_start_c
    monitor-exit v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    throw v0
.end method

.method public static setDeviceError(Z)V
    .locals 0

    .line 1111
    sput-boolean p0, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->mHasDeviceError:Z

    return-void
.end method

.method static store(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/util/capability/CapabilityItem<",
            "*>;>;)Z"
        }
    .end annotation

    .line 593
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "store: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 595
    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;->getSharedPreferences(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-nez p0, :cond_2

    .line 599
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_1

    const-string p0, "Failed to obtain shared prefs."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return v0

    .line 603
    :cond_2
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 606
    sget-object p1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 607
    const-string v0, "android.os.Build.FINGERPRINT"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 608
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "android.os.Build.FINGERPRINT: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 610
    :cond_3
    sget p1, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->CAPABILITY_VERSION:I

    .line 611
    const-string v0, "capability-version"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 612
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "KEY_VERSION: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 614
    :cond_4
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;

    .line 615
    invoke-virtual {p2, p0}, Lcom/sonymobile/cinemapro/util/capability/CapabilityItem;->write(Landroid/content/SharedPreferences$Editor;)V

    goto :goto_0

    .line 618
    :cond_5
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 619
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_6

    const-string p0, "store: success."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_6
    const/4 p0, 0x1

    return p0
.end method
