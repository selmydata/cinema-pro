.class Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker$1;
.super Ljava/lang/Object;
.source "PoseRotationResultChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;->check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

.field final synthetic val$poseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 38
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker$1;->val$poseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;->-$$Nest$fgetmPoseRotationCallback(Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 42
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;->-$$Nest$fgetmPoseRotationCallback(Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker$1;->val$poseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;->onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;)V

    :cond_0
    return-void
.end method
