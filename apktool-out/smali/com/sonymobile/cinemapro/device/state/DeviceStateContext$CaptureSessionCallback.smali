.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "DeviceStateContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CaptureSessionCallback"
.end annotation


# instance fields
.field private mIsPreviewStartNotificationRequired:Z

.field private mIsRecordStartNotificationRequired:Z

.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Z)V
    .locals 1

    const/4 v0, 0x0

    .line 1127
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;ZZ)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;ZLcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Z)V

    return-void
.end method

.method private constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;ZZ)V
    .locals 0

    .line 1137
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    .line 1138
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->mIsPreviewStartNotificationRequired:Z

    .line 1139
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->mIsRecordStartNotificationRequired:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;ZZLcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;ZZ)V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 1

    .line 1162
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->mIsPreviewStartNotificationRequired:Z

    if-eqz p1, :cond_0

    .line 1163
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/PerfLog;->START_PREVIEW:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->transit()V

    const/4 p1, 0x0

    .line 1164
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->mIsPreviewStartNotificationRequired:Z

    .line 1165
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCameraDeviceInfo(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onPreviewStarted(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    .line 1168
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultCheckerLock(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1169
    :try_start_0
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmPoseRotationResultChecker(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    move-result-object p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultCheckerSet(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/util/HashSet;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmPoseRotationResultChecker(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 1171
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultCheckerSet(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/util/HashSet;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmPoseRotationResultChecker(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1174
    :cond_1
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmHistogramResultChecker(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/HistogramChecker;

    move-result-object p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultCheckerSet(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/util/HashSet;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmHistogramResultChecker(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/HistogramChecker;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 1176
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultCheckerSet(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/util/HashSet;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmHistogramResultChecker(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/HistogramChecker;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1178
    :cond_2
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1180
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultHolder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->add(Landroid/hardware/camera2/CaptureResult;)V

    .line 1181
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_3

    .line 1182
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultHolder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1183
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultHolder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->dumpLatest()V

    .line 1186
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultCheckerLock(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 1187
    :try_start_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultCheckerSet(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/util/HashSet;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;

    .line 1188
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultHolder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/CaptureResultHolder;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;->check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V

    goto :goto_0

    .line 1190
    :cond_4
    monitor-exit p2

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 1178
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V
    .locals 1

    .line 1199
    sget-boolean p2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "invoked sessionId:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCameraDeviceInfo(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " captureSession:"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1200
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " reason:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 1201
    invoke-virtual {p3}, Landroid/hardware/camera2/CaptureFailure;->getReason()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 1199
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onCaptureStarted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;JJ)V
    .locals 0

    .line 1148
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->mIsRecordStartNotificationRequired:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 1149
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->mIsRecordStartNotificationRequired:Z

    .line 1151
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmDeviceStateMachine(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_ON_CAPTURE_STARTED:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    new-array p1, p1, [Ljava/lang/Object;

    invoke-virtual {p2, p3, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 1152
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onCaptureStarted()V

    :cond_0
    return-void
.end method
