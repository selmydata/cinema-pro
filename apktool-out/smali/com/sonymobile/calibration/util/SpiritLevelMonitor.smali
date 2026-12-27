.class public Lcom/sonymobile/calibration/util/SpiritLevelMonitor;
.super Ljava/lang/Object;
.source "SpiritLevelMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;,
        Lcom/sonymobile/calibration/util/SpiritLevelMonitor$SensorEventListenerImpl;,
        Lcom/sonymobile/calibration/util/SpiritLevelMonitor$SpiritLevelListener;
    }
.end annotation


# static fields
.field public static final ROTATION_0:I = 0x1

.field public static final ROTATION_180:I = 0x3

.field public static final ROTATION_270:I = 0x4

.field public static final ROTATION_90:I = 0x2

.field public static final ROTATION_UNKNOWN:I

.field private static sInstance:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;


# instance fields
.field private mCameraAccessor:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;

.field private mHandlerThread:Landroid/os/HandlerThread;

.field private final mIsMonitoring:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mPoseRotationListener:Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;

.field private mPoseRotationRoll:F

.field private mSensorEventListener:Landroid/hardware/SensorEventListener;

.field private final mSensorManager:Landroid/hardware/SensorManager;

.field private final mSpiritLevelListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonymobile/calibration/util/SpiritLevelMonitor$SpiritLevelListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSpiritLevelListeners:Ljava/util/List;

    .line 49
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mIsMonitoring:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mPoseRotationRoll:F

    .line 57
    new-instance v0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor$1;-><init>(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    .line 66
    new-instance v0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;-><init>(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;Lcom/sonymobile/calibration/util/SpiritLevelMonitor$1;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mPoseRotationListener:Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;

    .line 134
    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSensorManager:Landroid/hardware/SensorManager;

    return-void
.end method

.method static synthetic access$000(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;)Ljava/util/List;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSpiritLevelListeners:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)I
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->getCameraOrientation(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;Ljava/lang/Float;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->updatePoseRotationRoll(Ljava/lang/Float;)V

    return-void
.end method

.method static synthetic access$400()Lcom/sonymobile/calibration/util/SpiritLevelMonitor;
    .locals 1

    .line 30
    sget-object v0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->sInstance:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;)Ljava/lang/Float;
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->getPoseRotationRoll()Ljava/lang/Float;

    move-result-object p0

    return-object p0
.end method

.method private getCameraOrientation(Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)I
    .locals 0

    .line 114
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 115
    sget-object p1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, p1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 118
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p0, 0x0

    return p0
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/sonymobile/calibration/util/SpiritLevelMonitor;
    .locals 2

    const-class v0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    monitor-enter v0

    .line 127
    :try_start_0
    sget-object v1, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->sInstance:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    if-nez v1, :cond_0

    .line 128
    new-instance v1, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    invoke-direct {v1, p0}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->sInstance:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    .line 130
    :cond_0
    sget-object p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->sInstance:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private declared-synchronized getPoseRotationRoll()Ljava/lang/Float;
    .locals 1

    monitor-enter p0

    .line 96
    :try_start_0
    iget v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mPoseRotationRoll:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private startMonitoring()V
    .locals 6

    .line 164
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mIsMonitoring:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 165
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SpiritLevelMonitor"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mHandlerThread:Landroid/os/HandlerThread;

    .line 166
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 167
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 168
    iget-object v1, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v2, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    const/4 v3, 0x1

    .line 169
    invoke-virtual {v1, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v4

    const/4 v5, 0x2

    .line 168
    invoke-virtual {v1, v2, v4, v5, v0}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    .line 171
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mIsMonitoring:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 172
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mCameraAccessor:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;

    if-eqz v0, :cond_0

    .line 173
    iget-object p0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mPoseRotationListener:Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;

    invoke-virtual {v0, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;->setPoseRotationListener(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;)V

    :cond_0
    return-void
.end method

.method private stopMonitoring()V
    .locals 3

    .line 179
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mIsMonitoring:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    const/4 v0, 0x0

    .line 181
    iput-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mHandlerThread:Landroid/os/HandlerThread;

    .line 182
    iget-object v1, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v2, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {v1, v2}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 183
    iget-object v1, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mIsMonitoring:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 184
    iget-object p0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mCameraAccessor:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;

    if-eqz p0, :cond_0

    .line 185
    invoke-virtual {p0, v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;->setPoseRotationListener(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;)V

    :cond_0
    return-void
.end method

.method private updateMonitoring()V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSpiritLevelListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 157
    invoke-direct {p0}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->startMonitoring()V

    goto :goto_0

    .line 159
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->stopMonitoring()V

    :goto_0
    return-void
.end method

.method private declared-synchronized updatePoseRotationRoll(Ljava/lang/Float;)V
    .locals 0

    monitor-enter p0

    .line 92
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mPoseRotationRoll:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public registerSpiritLevelListener(Lcom/sonymobile/calibration/util/SpiritLevelMonitor$SpiritLevelListener;)V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSpiritLevelListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 142
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSpiritLevelListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->updateMonitoring()V

    return-void
.end method

.method public setCameraAccessor(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mCameraAccessor:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;

    return-void
.end method

.method public unregisterSpiritLevelListener(Lcom/sonymobile/calibration/util/SpiritLevelMonitor$SpiritLevelListener;)V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->mSpiritLevelListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 152
    invoke-direct {p0}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->updateMonitoring()V

    return-void
.end method
