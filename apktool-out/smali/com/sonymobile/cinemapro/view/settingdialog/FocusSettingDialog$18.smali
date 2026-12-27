.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;
.super Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$OnSeekBarChangeListener;
.source "FocusSettingDialog.java"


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

    .line 824
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$OnSeekBarChangeListener;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$OnSeekBarChangeListener-IA;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    if-eqz p3, :cond_0

    .line 839
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object p3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, p3, p2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V

    .line 840
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 827
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$mcancelTouchFocus(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V

    .line 828
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    .line 829
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-interface {v0, v1, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V

    .line 830
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne p1, v0, :cond_0

    .line 831
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$18;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 833
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->CENTER:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendFocusChangedEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;)V

    return-void
.end method
