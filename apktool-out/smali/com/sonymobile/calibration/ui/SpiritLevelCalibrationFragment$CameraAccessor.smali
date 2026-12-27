.class public Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;
.super Ljava/lang/Object;
.source "SpiritLevelCalibrationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CameraAccessor"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;


# direct methods
.method public constructor <init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V
    .locals 0

    .line 251
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setPoseRotationListener(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;)V
    .locals 0

    .line 259
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p0, p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$702(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;)Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;

    return-void
.end method
