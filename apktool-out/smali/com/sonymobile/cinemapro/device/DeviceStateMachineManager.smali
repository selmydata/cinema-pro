.class Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;
.super Ljava/lang/Object;
.source "DeviceStateMachineManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback;
    }
.end annotation


# instance fields
.field private mActiveCameraSessionList:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;",
            ">;"
        }
    .end annotation
.end field

.field private final mActiveCameraSessionListLock:Ljava/lang/Object;

.field private mApplicationContext:Landroid/content/Context;

.field private mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

.field private mDeviceStateMachineCallback:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

.field private mUiThreadHandler:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDeviceStateMachineCallback(Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mDeviceStateMachineCallback:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mDeviceStateMachineCallback:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

    .line 34
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mActiveCameraSessionListLock:Ljava/lang/Object;

    .line 48
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mApplicationContext:Landroid/content/Context;

    .line 49
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    .line 50
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mUiThreadHandler:Landroid/os/Handler;

    .line 51
    iput-object p3, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mDeviceStateMachineCallback:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

    .line 53
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mActiveCameraSessionList:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method createDeviceStateMachine(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine;
    .locals 11

    const-string v0, "Session["

    const-string v1, "CameraAccess_"

    .line 67
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Initialize DeviceState. create sessionID:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 70
    :cond_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mActiveCameraSessionListLock:Ljava/lang/Object;

    monitor-enter v2

    .line 72
    :try_start_0
    new-instance v3, Landroid/os/HandlerThread;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xa

    invoke-direct {v3, v1, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 74
    invoke-virtual {v3}, Landroid/os/HandlerThread;->start()V

    .line 75
    new-instance v8, Landroid/os/Handler;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v8, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 77
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mActiveCameraSessionList:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v4

    :goto_0
    if-eqz v1, :cond_2

    .line 79
    new-array v5, v3, [Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "] is pending to open due to active session["

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mActiveCameraSessionList:Ljava/util/LinkedList;

    .line 80
    invoke-virtual {v6}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "] exists."

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v4

    .line 79
    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 84
    :cond_2
    new-instance v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    iget-object v6, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mApplicationContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mCameraDeviceHandler:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    iget-object v9, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mUiThreadHandler:Landroid/os/Handler;

    new-instance v10, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback;

    const/4 v5, 0x0

    invoke-direct {v10, p0, v5}, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback;-><init>(Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback-IA;)V

    move-object v5, v0

    invoke-direct/range {v5 .. v10}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;Landroid/os/Handler;Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;)V

    .line 91
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mActiveCameraSessionList:Ljava/util/LinkedList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    .line 94
    sget-object p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_INITIALIZE:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p1, v5, v4

    aput-object p2, v5, v3

    .line 98
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v5, p2

    const/4 p1, 0x3

    aput-object p3, v5, p1

    .line 94
    invoke-virtual {v0, p0, v5}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 100
    monitor-exit v2

    return-object v0

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method removeActiveCameraSession(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Z
    .locals 4

    const-string v0, "Session["

    .line 111
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mActiveCameraSessionListLock:Ljava/lang/Object;

    monitor-enter v1

    .line 112
    :try_start_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mActiveCameraSessionList:Ljava/util/LinkedList;

    invoke-virtual {v2, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    .line 113
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->mActiveCameraSessionList:Ljava/util/LinkedList;

    invoke-virtual {p0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 118
    monitor-exit v1

    return v3

    .line 115
    :cond_0
    new-array p0, v3, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "] is already invalid."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aput-object p1, p0, v0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 116
    monitor-exit v1

    return v0

    :catchall_0
    move-exception p0

    .line 118
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method
