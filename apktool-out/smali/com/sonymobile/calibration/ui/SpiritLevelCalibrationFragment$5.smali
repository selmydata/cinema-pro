.class Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$5;
.super Ljava/lang/Object;
.source "SpiritLevelCalibrationFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 686
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$5;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 690
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$5;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$800(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraManager;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$5;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {v1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$900(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$5;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {v2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1700(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraDevice$StateCallback;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$5;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {v3}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1800(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/os/Handler;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 694
    invoke-virtual {v0}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 695
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$5;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    .line 696
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 692
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    :goto_0
    return-void
.end method
