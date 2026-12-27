.class Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;
.super Ljava/lang/Object;
.source "CaptureFpsSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureRequested()V
    .locals 2

    .line 34
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->isSwitchCameraRequested()Z

    move-result v0

    if-nez v0, :cond_0

    .line 35
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->changeEnabled(Z)V

    goto :goto_0

    .line 37
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->-$$Nest$fgetmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 38
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->-$$Nest$fgetmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v1

    if-eq v0, v1, :cond_1

    .line 39
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->-$$Nest$fgetmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 41
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->-$$Nest$fputmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V

    .line 43
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->setSwitchCameraRequested(Z)V

    :goto_0
    return-void
.end method
