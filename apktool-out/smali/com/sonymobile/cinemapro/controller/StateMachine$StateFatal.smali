.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateFatal"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StateMachine.StateFatal"


# instance fields
.field private mIsSaving:Z

.field private mLazyAbort:Z

.field private mLazyAbortTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

.field private mStoreDataResult:Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZZ)V
    .locals 2

    .line 2142
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V

    const/4 v1, 0x0

    .line 2122
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mIsSaving:Z

    .line 2124
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbort:Z

    .line 2132
    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mStoreDataResult:Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;

    .line 2134
    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbortTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

    .line 2143
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_FATAL:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 2144
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mIsSaving:Z

    .line 2145
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbort:Z

    .line 2147
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmPendingTaskListForStandby(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    .line 2148
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmPendingTaskListForStandby(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 2152
    :cond_0
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopPreview()V

    .line 2155
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mremoveStartRecordingTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 2157
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbort:Z

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->isMessageDialogOpened()Z

    move-result p1

    if-nez p1, :cond_1

    .line 2158
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->doLazyAbort()V

    :cond_1
    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZZLcom/sonymobile/cinemapro/controller/StateMachine$StateFatal-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZZ)V

    return-void
.end method

.method private doLazyAbort()V
    .locals 3

    .line 2212
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbortTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

    if-eqz v0, :cond_0

    .line 2213
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbortTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2215
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbortTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

    .line 2216
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbortTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

    const-wide/16 v1, 0xfa0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public exit()V
    .locals 2

    .line 2205
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbortTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

    if-eqz v0, :cond_0

    .line 2206
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbortTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 2207
    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbortTask:Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal$LazyAbortTask;

    :cond_0
    return-void
.end method

.method public varargs handleDialogClosed([Ljava/lang/Object;)V
    .locals 1

    if-eqz p1, :cond_3

    .line 2175
    array-length v0, p1

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    aget-object p1, p1, v0

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;->FATAL_ALERT_DIALOG:Lcom/sonymobile/cinemapro/view/messagedialog/UiComponentKind;

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 2181
    :cond_0
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mLazyAbort:Z

    if-eqz p1, :cond_1

    .line 2182
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->doLazyAbort()V

    goto :goto_0

    .line 2183
    :cond_1
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mIsSaving:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mStoreDataResult:Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;

    if-eqz p1, :cond_3

    .line 2185
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->terminateApplication()V

    :cond_3
    :goto_0
    return-void
.end method

.method public varargs handleFinalize([Ljava/lang/Object;)V
    .locals 3

    .line 2193
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleOnStoreCompleted([Ljava/lang/Object;)V
    .locals 1

    .line 2164
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnStoreCompleted([Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 2166
    aget-object p1, p1, v0

    check-cast p1, Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->mStoreDataResult:Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;

    .line 2168
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->isMessageDialogOpened()Z

    move-result p1

    if-nez p1, :cond_0

    .line 2169
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->terminateApplication()V

    :cond_0
    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 5

    .line 2199
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v3, 0x0

    aget-object v3, p1, v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZLcom/sonymobile/cinemapro/controller/StateMachine$StatePause-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    .line 2200
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->terminateApplication()V

    return-void
.end method
