.class Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;
.super Ljava/lang/Object;
.source "ExposureSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 52
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 53
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    .line 56
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->-$$Nest$fgetmProperExposureGap(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)I

    move-result v0

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMinExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 57
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object p1, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->PROPER_EXPOSURE_GAP_TOO_DARK:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    goto/16 :goto_0

    .line 58
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->-$$Nest$fgetmProperExposureGap(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)I

    move-result v0

    .line 59
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxExposureCompensation(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p1

    if-le v0, p1, :cond_1

    .line 60
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object p1, Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;->PROPER_EXPOSURE_GAP_TOO_BRIGHT:Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    goto/16 :goto_0

    .line 62
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    const v1, 0x7f090177

    if-ne p1, v0, :cond_2

    .line 63
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 65
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 66
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    iget-object v1, v0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    .line 67
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->-$$Nest$fgetmProperExposureGap(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)I

    move-result p0

    .line 66
    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->-$$Nest$mgetProperShutterIndex(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;I)I

    move-result p0

    .line 69
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setPosition(I)V

    .line 70
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->requestItemFocus(I)V

    .line 71
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAutoShutterSpeed()V

    goto :goto_0

    .line 73
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    if-ne p1, v0, :cond_3

    .line 74
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 76
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 77
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    iget-object v1, v0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    .line 78
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->getUserSettingKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->-$$Nest$fgetmProperExposureGap(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)I

    move-result p0

    .line 77
    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->-$$Nest$mgetProperIsoIndex(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;I)I

    move-result p0

    .line 80
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setPosition(I)V

    .line 81
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->requestItemFocus(I)V

    :cond_3
    :goto_0
    return-void
.end method
