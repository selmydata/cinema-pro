.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;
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

    .line 337
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 340
    new-instance v5, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;

    invoke-direct {v5, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;)V

    const/4 p1, 0x1

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_2

    .line 421
    :pswitch_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_0

    return p1

    .line 424
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_6

    .line 425
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->requestFocus()Z

    return p1

    .line 411
    :pswitch_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_1

    return p1

    .line 414
    :cond_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_6

    .line 415
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->requestFocus()Z

    return p1

    .line 383
    :pswitch_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_3

    .line 384
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mcancelTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    .line 385
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    .line 386
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setSnapProgress(I)V

    .line 387
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 388
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 389
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 390
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 391
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    .line 392
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    .line 388
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    goto :goto_0

    .line 395
    :cond_2
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 396
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 397
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 398
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    .line 399
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    .line 395
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->requestMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    :goto_0
    return p1

    .line 404
    :cond_3
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_6

    .line 405
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    return p1

    .line 355
    :pswitch_3
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_5

    .line 356
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mcancelTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    .line 357
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    .line 358
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setSnapProgress(I)V

    .line 359
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 360
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 361
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 362
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 363
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    .line 364
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    .line 360
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    goto :goto_1

    .line 367
    :cond_4
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 368
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 369
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 370
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    .line 371
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    .line 367
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->requestMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    :goto_1
    return p1

    .line 376
    :cond_5
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_6

    .line 377
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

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
