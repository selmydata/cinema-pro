.class Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;
.super Ljava/lang/Object;
.source "SpiritLevelMonitor.java"

# interfaces
.implements Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/calibration/util/SpiritLevelMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PoseRotationListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;


# direct methods
.method private constructor <init>(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;->this$0:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;Lcom/sonymobile/calibration/util/SpiritLevelMonitor$1;)V
    .locals 0

    .line 68
    invoke-direct {p0, p1}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;-><init>(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;)V

    return-void
.end method


# virtual methods
.method public onPoseRotationChanged(Landroid/hardware/camera2/CameraManager;[FLjava/lang/String;)V
    .locals 4

    if-eqz p2, :cond_1

    .line 74
    iget-object v0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;->this$0:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    invoke-static {v0, p1, p3}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->access$200(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;Landroid/hardware/camera2/CameraManager;Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    const/4 p3, 0x3

    .line 75
    aget p3, p2, p3

    const/4 v0, 0x2

    aget v0, p2, v0

    mul-float v1, p3, v0

    const/4 v2, 0x0

    aget v2, p2, v2

    const/4 v3, 0x1

    aget p2, p2, v3

    mul-float v3, v2, p2

    add-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v1, v3

    mul-float/2addr p3, p3

    mul-float/2addr v2, v2

    add-float/2addr p3, v2

    mul-float/2addr p2, p2

    sub-float/2addr p3, p2

    mul-float/2addr v0, v0

    sub-float/2addr p3, v0

    div-float/2addr v1, p3

    float-to-double p2, v1

    .line 81
    invoke-static {p2, p3}, Ljava/lang/Math;->atan(D)D

    move-result-wide p2

    const-wide v0, 0x4066800000000000L    # 180.0

    mul-double/2addr p2, v0

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    div-double/2addr p2, v0

    double-to-float p2, p2

    const/4 p3, 0x0

    cmpl-float p3, p2, p3

    if-ltz p3, :cond_0

    .line 83
    iget-object p0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;->this$0:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->access$300(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;Ljava/lang/Float;)V

    goto :goto_0

    .line 85
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/calibration/util/SpiritLevelMonitor$PoseRotationListenerImpl;->this$0:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    add-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->access$300(Lcom/sonymobile/calibration/util/SpiritLevelMonitor;Ljava/lang/Float;)V

    :cond_1
    :goto_0
    return-void
.end method
