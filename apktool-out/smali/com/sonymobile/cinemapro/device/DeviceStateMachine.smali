.class public Lcom/sonymobile/cinemapro/device/DeviceStateMachine;
.super Ljava/lang/Object;
.source "DeviceStateMachine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;,
        Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;
    }
.end annotation


# static fields
.field public static final DEVICE_INTERNAL_ERROR_CODE:I = -0x1


# instance fields
.field private mCopiedCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

.field private mCurrentState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

.field private mDeviceStateContext:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCopiedCaptureRequestHolder(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mCopiedCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceState;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceStateContext(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mDeviceStateContext:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;Lcom/sonymobile/cinemapro/device/state/DeviceState;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->changeTo(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;Landroid/os/Handler;Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;)V
    .locals 8

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 100
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mCopiedCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    .line 117
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateNone;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateNone;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    .line 118
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    move-object v1, v0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p0

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;Landroid/os/Handler;Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/DeviceStateMachine;Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mDeviceStateContext:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    return-void
.end method

.method private changeTo(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V
    .locals 2

    .line 296
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->equalsState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)Z

    move-result v0

    if-nez v0, :cond_1

    instance-of v0, p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateNone;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 302
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changed state from:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", to:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 303
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mDeviceStateContext:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->exit(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 304
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mCurrentState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    .line 305
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mDeviceStateContext:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->entry(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public getDeviceThreadhandler()Landroid/os/Handler;
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mDeviceStateContext:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceThreadHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method public varargs sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V
    .locals 2

    .line 143
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mDeviceStateContext:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    new-instance v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$1;-><init>(Lcom/sonymobile/cinemapro/device/DeviceStateMachine;Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->runOnDeviceThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method updateCaptureRequestHolder(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V
    .locals 0

    .line 316
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->deepCopy()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->mCopiedCaptureRequestHolder:Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    return-void
.end method
