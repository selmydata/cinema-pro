.class public Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
.source "ResolutionSettingDialog.java"


# instance fields
.field private final mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;-><init>()V

    .line 21
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    return-void
.end method

.method public static newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;
    .locals 2

    .line 30
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 31
    const-string v1, "UserSettingKey"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 32
    const-string p0, "StorageType"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 33
    new-instance p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;-><init>()V

    .line 34
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method protected onPickerValueChanged(I)V
    .locals 2

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->changeEnabled(Z)V

    .line 43
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onPickerValueChanged(I)V

    .line 45
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_0

    .line 46
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object p1, v0, p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 47
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 48
    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 50
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 51
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getCaptureFpsSameAsFps(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 58
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 59
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V

    .line 61
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onStart()V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 66
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V

    .line 69
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onStop()V

    return-void
.end method
