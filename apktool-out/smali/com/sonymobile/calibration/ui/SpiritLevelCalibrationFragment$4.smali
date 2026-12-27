.class Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;
.super Ljava/lang/Object;
.source "SpiritLevelCalibrationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 330
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 333
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/sonymobile/calibration/lib/R$id;->calibrate:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_5

    .line 334
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1300(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)I

    move-result p1

    const/4 v0, 0x1

    const/high16 v1, -0x3e600000    # -20.0f

    const/high16 v3, 0x41a00000    # 20.0f

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 345
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1400(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)F

    move-result p1

    cmpl-float p1, p1, v3

    if-lez p1, :cond_1

    .line 346
    invoke-static {v3}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1502(F)F

    goto :goto_0

    .line 347
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1400(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)F

    move-result p1

    cmpg-float p1, p1, v1

    if-gez p1, :cond_2

    .line 348
    invoke-static {v1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1502(F)F

    goto :goto_0

    .line 350
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1400(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)F

    move-result p1

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1502(F)F

    goto :goto_0

    .line 337
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1400(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)F

    move-result p1

    cmpl-float p1, p1, v2

    if-lez p1, :cond_4

    .line 338
    invoke-static {v1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1502(F)F

    goto :goto_0

    .line 340
    :cond_4
    invoke-static {v3}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1502(F)F

    .line 356
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    sget p1, Lcom/sonymobile/calibration/lib/R$string;->cinema_rec_feedback_calibration_txt:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1600(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;Ljava/lang/String;)V

    goto :goto_1

    .line 357
    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sget v1, Lcom/sonymobile/calibration/lib/R$id;->reset:I

    if-ne v0, v1, :cond_6

    .line 358
    invoke-static {v2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1502(F)F

    .line 359
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    sget p1, Lcom/sonymobile/calibration/lib/R$string;->cinema_rec_feedback_return_default_txt:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->access$1600(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;Ljava/lang/String;)V

    goto :goto_1

    .line 360
    :cond_6
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    sget v0, Lcom/sonymobile/calibration/lib/R$id;->back:I

    if-ne p1, v0, :cond_7

    .line 361
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-virtual {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-virtual {v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->setResult(I)V

    .line 362
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;->this$0:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->finish()V

    :cond_7
    :goto_1
    return-void
.end method
