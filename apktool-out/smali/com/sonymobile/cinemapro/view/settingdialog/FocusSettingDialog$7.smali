.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;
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

    .line 257
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 6

    const/4 p1, 0x1

    packed-switch p2, :pswitch_data_0

    goto/16 :goto_3

    .line 320
    :pswitch_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_0

    return p1

    .line 323
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_7

    .line 324
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getVisibility()I

    move-result p2

    if-nez p2, :cond_1

    .line 325
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->requestFocus()Z

    goto :goto_0

    .line 327
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusButtonFar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/PressButton;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->requestFocus()Z

    :goto_0
    return p1

    .line 314
    :pswitch_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-eq p0, p1, :cond_2

    .line 315
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    if-nez p0, :cond_7

    :cond_2
    return p1

    .line 288
    :pswitch_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_4

    .line 289
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mcancelTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    .line 290
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 291
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 292
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 293
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 294
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 295
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    move-result-object v5

    .line 291
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    goto :goto_1

    .line 298
    :cond_3
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 299
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 300
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 301
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 302
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    move-result-object v5

    .line 298
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->requestMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    :goto_1
    return p1

    .line 307
    :cond_4
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_7

    .line 308
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    return p1

    .line 262
    :pswitch_3
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_6

    .line 263
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mcancelTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    .line 264
    invoke-virtual {p3}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 265
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 266
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 267
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 268
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 269
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    move-result-object v5

    .line 265
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    goto :goto_2

    .line 272
    :cond_5
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 273
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result v2

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p2

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 274
    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 275
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v3

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p2

    .line 276
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getKeyProgressIncrement()I

    move-result v4

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    move-result-object v5

    .line 272
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->requestMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    :goto_2
    return p1

    .line 281
    :cond_6
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-ne p2, p1, :cond_7

    .line 282
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$7;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    return p1

    :cond_7
    :goto_3
    const/4 p0, 0x0

    return p0

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
