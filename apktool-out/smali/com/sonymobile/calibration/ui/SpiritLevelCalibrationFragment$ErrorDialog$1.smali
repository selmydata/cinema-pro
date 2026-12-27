.class Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog$1;
.super Ljava/lang/Object;
.source "SpiritLevelCalibrationFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$isFinishApplication:Z


# direct methods
.method constructor <init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog;ZLandroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 889
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog$1;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog;

    iput-boolean p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog$1;->val$isFinishApplication:Z

    iput-object p3, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 892
    iget-boolean p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog$1;->val$isFinishApplication:Z

    if-eqz p1, :cond_0

    .line 893
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finishAffinity()V

    goto :goto_0

    .line 895
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :goto_0
    return-void
.end method
