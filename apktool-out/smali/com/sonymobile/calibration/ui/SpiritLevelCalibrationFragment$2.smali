.class Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;
.super Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
.source "SpiritLevelCalibrationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 0

    .line 219
    sget-object p1, Landroid/hardware/camera2/CaptureResult;->LENS_POSE_ROTATION:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p3, p1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    if-nez p1, :cond_0

    return-void

    .line 223
    :cond_0
    iget-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$600(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)[F

    move-result-object p2

    invoke-static {p2, p1}, Ljava/util/Arrays;->equals([F[F)Z

    move-result p2

    if-nez p2, :cond_1

    .line 224
    iget-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p2, p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$602(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;[F)[F

    .line 225
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$700(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 226
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$700(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$800(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraManager;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    .line 227
    invoke-static {p3}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$600(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)[F

    move-result-object p3

    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$900(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Ljava/lang/String;

    move-result-object p0

    .line 226
    invoke-interface {p1, p2, p3, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;->onPoseRotationChanged(Landroid/hardware/camera2/CameraManager;[FLjava/lang/String;)V

    :cond_1
    return-void
.end method
