.class Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;
.super Ljava/lang/Object;
.source "CustomWhiteBalanceSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onWbCustomStateChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;)V
    .locals 6

    .line 45
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 49
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$4;->$SwitchMap$com$sonymobile$cinemapro$device$CaptureResultNotifier$WbCustomStatus:[I

    iget-object v1, p1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;->mStatus:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatus;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatus;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 p1, 0x2

    if-eq v0, p1, :cond_1

    goto/16 :goto_0

    .line 72
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->CUSTOM_WB_FAILED:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/Messageable;->requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    .line 73
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->-$$Nest$mcloseCustomWbDialog(Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;I)V

    goto :goto_0

    .line 51
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 52
    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 53
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    iget-object v2, v2, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 54
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 55
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    iget-object v3, v3, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 56
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v3

    .line 57
    iget v4, p1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;->mCustomGm:F

    invoke-static {v3, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->constrainCustomGmFloatValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;F)F

    move-result v3

    .line 58
    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_AB_GM_VALUE:[F

    invoke-virtual {v4}, [F->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    .line 59
    aput v3, v4, v1

    .line 60
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v1

    iget-object v5, p1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;->mCustomRatio:[I

    invoke-virtual {v2, v1, v5}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->setCustomRatio(Ljava/lang/String;[I)V

    .line 61
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->setAbGmValue(Ljava/lang/String;[F)V

    .line 62
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v1

    iget p1, p1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;->mCustomTemperature:F

    invoke-virtual {v2, v1, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->setTemperature(Ljava/lang/String;F)V

    .line 63
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->setCustomGm(Ljava/lang/String;F)V

    .line 65
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V

    .line 67
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 68
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object v0, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->CUSTOM_WB_SUCCESS:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/Messageable;->requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    .line 69
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    const/4 p1, -0x1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->-$$Nest$mcloseCustomWbDialog(Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;I)V

    :goto_0
    return-void
.end method
