.class Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;
.super Ljava/lang/Object;
.source "FpsSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureRequested()V
    .locals 3

    .line 49
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->isSwitchCameraRequested()Z

    move-result v0

    if-nez v0, :cond_0

    .line 50
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->changeEnabled(Z)V

    goto :goto_0

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->-$$Nest$fgetmFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 53
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->-$$Nest$fgetmFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v2

    if-eq v0, v2, :cond_1

    .line 54
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->-$$Nest$fgetmFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 56
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->-$$Nest$fputmFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)V

    .line 59
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->-$$Nest$fgetmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 60
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->-$$Nest$fgetmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v2

    if-eq v0, v2, :cond_3

    .line 61
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->-$$Nest$fgetmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 63
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->-$$Nest$fputmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V

    .line 65
    :cond_4
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->setSwitchCameraRequested(Z)V

    :goto_0
    return-void
.end method
