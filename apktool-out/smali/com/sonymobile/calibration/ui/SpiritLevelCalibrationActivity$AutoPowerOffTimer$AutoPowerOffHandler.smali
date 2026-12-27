.class Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer$AutoPowerOffHandler;
.super Landroid/os/Handler;
.source "SpiritLevelCalibrationActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AutoPowerOffHandler"
.end annotation


# static fields
.field private static final MSG_AUTO_POWER_OFF:I = 0x1


# instance fields
.field final synthetic this$1:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;


# direct methods
.method public constructor <init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;Landroid/os/Looper;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer$AutoPowerOffHandler;->this$1:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

    .line 289
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 304
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 306
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer$AutoPowerOffHandler;->this$1:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;->access$300(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;)V

    .line 307
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer$AutoPowerOffHandler;->this$1:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;

    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->finishAffinity()V

    :goto_0
    return-void
.end method

.method public removeAllMessages()V
    .locals 1

    const/4 v0, 0x1

    .line 299
    invoke-virtual {p0, v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer$AutoPowerOffHandler;->removeMessages(I)V

    return-void
.end method

.method public sendAutoPowerOffMessage()V
    .locals 1

    const/4 v0, 0x1

    .line 294
    invoke-virtual {p0, v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer$AutoPowerOffHandler;->sendEmptyMessage(I)Z

    return-void
.end method
