.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;
.super Ljava/lang/Object;
.source "FocusSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->bindListeners()V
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

    .line 754
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 757
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mcancelTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    .line 758
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object p1

    .line 759
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result v1

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mgetFocusLabelPosition2nd(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)I

    move-result v2

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mgetFocusSpeed(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)F

    move-result v3

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 760
    invoke-interface {p1, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 761
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v4

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$15;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    move-result-object v5

    .line 758
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMoveFocus(IIFILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    .line 762
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->POS_B:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendFocusChangedEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;)V

    return-void
.end method
