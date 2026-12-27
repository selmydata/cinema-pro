.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;
.super Ljava/lang/Object;
.source "FocusSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;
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

    .line 95
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private setLockFocusImage(Z)V
    .locals 1

    .line 111
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f090241

    .line 115
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;

    .line 116
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setLockFocusImage(Z)V

    return-void
.end method


# virtual methods
.method public onFocusRangeChanged(IZ)V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne v0, v1, :cond_1

    if-eqz p2, :cond_0

    .line 100
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->isInRange(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 101
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V

    .line 102
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusSeekBar(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 104
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 105
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$1;->setLockFocusImage(Z)V

    .line 106
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "finish touch focus"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void
.end method
