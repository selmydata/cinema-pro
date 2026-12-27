.class Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RequestStoreTask"
.end annotation


# instance fields
.field private final mRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V
    .locals 0

    .line 2997
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2998
    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->mRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 3003
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke RequestStoreTask"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3005
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    monitor-enter v0

    .line 3015
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    if-eq v1, v2, :cond_4

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    move-result-object v1

    .line 3016
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_FINALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    if-ne v1, v2, :cond_1

    goto :goto_0

    .line 3020
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isDeviceInSecurityLock()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 3021
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->mRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$misNeedRepairRequestId(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3024
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmPhotoSavingRequestList(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->mRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 3027
    :cond_2
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->mRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mstorePicture(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V

    goto :goto_1

    .line 3032
    :cond_3
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->mRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;->setRequestId(I)V

    .line 3035
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->mRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mstorePicture(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V

    goto :goto_1

    .line 3017
    :cond_4
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->mRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mstorePicture(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V

    .line 3038
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3041
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask$1;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$RequestStoreTask;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    move-exception p0

    .line 3038
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
