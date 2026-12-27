.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;
.super Ljava/lang/Object;
.source "FocusSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->setOnKeyListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V
    .locals 0

    .line 434
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 437
    new-instance v5, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9$1;

    invoke-direct {v5, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;)V

    const/4 p1, 0x1

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_2

    .line 518
    :pswitch_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_0

    return p1

    .line 521
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_6

    .line 522
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmPullFocusButton1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Landroid/widget/Button;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Button;->requestFocus()Z

    return p1

    .line 508
    :pswitch_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_1

    return p1

    .line 511
    :cond_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_6

    .line 512
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->requestFocus()Z

    return p1

    .line 480
    :pswitch_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_3

    .line 481
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mcancelTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    .line 482
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    .line 483
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setSnapProgress(I)V

    .line 484
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 485
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 486
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 487
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 488
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    .line 489
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    .line 485
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    goto :goto_0

    .line 492
    :cond_2
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 493
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 494
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 495
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    .line 496
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    .line 492
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->requestMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    :goto_0
    return p1

    .line 501
    :cond_3
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_6

    .line 502
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    return p1

    .line 452
    :pswitch_3
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_5

    .line 453
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mcancelTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    .line 454
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    .line 455
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setSnapProgress(I)V

    .line 456
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 457
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 458
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 459
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 460
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    .line 461
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    .line 457
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    goto :goto_1

    .line 464
    :cond_4
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 465
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 466
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 467
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    .line 468
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    .line 464
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->requestMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    :goto_1
    return p1

    .line 473
    :cond_5
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_6

    .line 474
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    return p1

    :cond_6
    :goto_2
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
