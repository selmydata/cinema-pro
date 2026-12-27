.class public final Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;
.super Ljava/lang/Object;
.source "CameraServiceMonitor.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00009\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004*\u0001\u0008\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0010\u001a\u00020\rJ\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000c2\u0006\u0010\u0014\u001a\u00020\rH\u0002J\u0006\u0010\u0015\u001a\u00020\u0012R\u0016\u0010\u0003\u001a\u0004\u0018\u00010\u00048BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0005\u0010\u0006R\u0010\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\tR\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;",
        "",
        "()V",
        "cameraManager",
        "Landroid/hardware/camera2/CameraManager;",
        "getCameraManager",
        "()Landroid/hardware/camera2/CameraManager;",
        "mAvailabilityCallbackImpl",
        "com/sonymobile/cinemapro/device/CameraServiceMonitor$mAvailabilityCallbackImpl$1",
        "Lcom/sonymobile/cinemapro/device/CameraServiceMonitor$mAvailabilityCallbackImpl$1;",
        "mCameraAvailableMap",
        "Ljava/util/HashMap;",
        "",
        "",
        "mHandler",
        "Landroid/os/Handler;",
        "isCameraAvailable",
        "setCameraAvailable",
        "",
        "cameraId",
        "available",
        "startAvailabilityMonitoring",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;

.field private static final mAvailabilityCallbackImpl:Lcom/sonymobile/cinemapro/device/CameraServiceMonitor$mAvailabilityCallbackImpl$1;

.field private static final mCameraAvailableMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final mHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$JsIIdCgBSOMo-B4sHgp8YNurKNY()V
    .locals 0

    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->startAvailabilityMonitoring$lambda$0()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->INSTANCE:Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->mCameraAvailableMap:Ljava/util/HashMap;

    .line 25
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor$mAvailabilityCallbackImpl$1;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor$mAvailabilityCallbackImpl$1;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->mAvailabilityCallbackImpl:Lcom/sonymobile/cinemapro/device/CameraServiceMonitor$mAvailabilityCallbackImpl$1;

    .line 43
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "CameraServiceMonitor"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 44
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 45
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$setCameraAvailable(Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;Ljava/lang/String;Z)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->setCameraAvailable(Ljava/lang/String;Z)V

    return-void
.end method

.method private final getCameraManager()Landroid/hardware/camera2/CameraManager;
    .locals 1

    .line 76
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraManager;

    return-object p0
.end method

.method private final declared-synchronized setCameraAvailable(Ljava/lang/String;Z)V
    .locals 1

    monitor-enter p0

    :try_start_0
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    .line 80
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->mCameraAvailableMap:Ljava/util/HashMap;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static final startAvailabilityMonitoring$lambda$0()V
    .locals 3

    .line 53
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->INSTANCE:Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->getCameraManager()Landroid/hardware/camera2/CameraManager;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->mAvailabilityCallbackImpl:Lcom/sonymobile/cinemapro/device/CameraServiceMonitor$mAvailabilityCallbackImpl$1;

    check-cast v1, Landroid/hardware/camera2/CameraManager$AvailabilityCallback;

    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CameraManager;->registerAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final isCameraAvailable()Z
    .locals 2

    .line 67
    sget-object p0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->mCameraAvailableMap:Ljava/util/HashMap;

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final startAvailabilityMonitoring()V
    .locals 1

    .line 52
    sget-object p0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
