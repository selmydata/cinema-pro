.class Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "SpiritLevelCalibrationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->createCameraPreviewSession()V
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

    .line 782
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 0

    return-void
.end method

.method public onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    .line 787
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1000(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 792
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {v0, p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$2002(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;

    .line 795
    :try_start_0
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$2000(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraCaptureSession;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$2100(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    .line 796
    invoke-static {v1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$2200(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1800(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/os/Handler;

    move-result-object p0

    .line 795
    invoke-virtual {p1, v0, v1, p0}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingRequest(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/os/Handler;)I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 798
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    :goto_0
    return-void
.end method
