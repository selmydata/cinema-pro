.class public Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;
.source "CaptureFpsSettingDialog.java"


# instance fields
.field private mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field private final mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 30
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    return-void
.end method

.method private createDisplayValue(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Ljava/lang/String;
    .locals 0

    .line 101
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getMiddleStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private isHighSpeedFpsSwitched(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z
    .locals 1

    .line 108
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 109
    sget-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result p0

    sget-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 110
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result p1

    if-eq p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;
    .locals 2

    .line 49
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 50
    const-string v1, "UserSettingKey"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 51
    new-instance p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;-><init>()V

    .line 52
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method protected getCaptureSessionListener()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    return-object p0
.end method

.method protected getDisplayValuesInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 85
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 87
    check-cast p1, [Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 88
    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->createDisplayValue(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method protected onPickerValueChanged(I)V
    .locals 3

    .line 58
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    .line 59
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->getRequestSwitchCameraRunnable()Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 61
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object p1, v0, p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 62
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->isHighSpeedFpsSwitched(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->changeEnabled(Z)V

    .line 64
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 65
    sget-object v1, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFpsSupportedLens(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;I)Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 68
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 69
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->requestSwitchCamera(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V

    goto :goto_0

    .line 71
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 74
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 75
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p1

    if-eq v0, p1, :cond_1

    .line 76
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    if-eqz p1, :cond_1

    .line 77
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->SLOW_VIDEO_RESTRICTION:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :cond_1
    return-void
.end method
