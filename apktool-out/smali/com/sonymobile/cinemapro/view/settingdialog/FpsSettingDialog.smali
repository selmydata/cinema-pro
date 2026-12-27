.class public Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;
.source "FpsSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;
    }
.end annotation


# static fields
.field protected static final STORAGE_TYPE:Ljava/lang/String; = "StorageType"


# instance fields
.field private mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field private final mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

.field private mFps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

.field private final mMessageDialogListener:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)Lcom/sonymobile/cinemapro/configuration/parameters/Fps;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mFps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCaptureFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmFps(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mFps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetFpsSettingIndex(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->getFpsSettingIndex(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)I

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;-><init>()V

    .line 38
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;

    .line 41
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mFps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 43
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 45
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    return-void
.end method

.method private getFpsSettingIndex(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)I
    .locals 5

    .line 137
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v0, v0

    new-array v1, v0, [F

    const/4 v2, 0x0

    move v3, v2

    .line 138
    :goto_0
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    array-length v4, v4

    if-ge v3, v4, :cond_0

    .line 139
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object v4, v4, v3

    check-cast v4, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsValue()F

    move-result v4

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 141
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsValue()F

    move-result p0

    .line 143
    invoke-static {v1, p0}, Ljava/util/Arrays;->binarySearch([FF)I

    move-result p1

    if-ltz p1, :cond_1

    return p1

    :cond_1
    neg-int p1, p1

    add-int/lit8 v3, p1, -0x1

    if-nez v3, :cond_2

    return v2

    :cond_2
    if-ne v3, v0, :cond_3

    add-int/lit8 v0, v0, -0x1

    return v0

    :cond_3
    add-int/lit8 p1, p1, -0x2

    .line 157
    aget v0, v1, p1

    sub-float v0, p0, v0

    aget v1, v1, v3

    sub-float/2addr v1, p0

    cmpg-float p0, v0, v1

    if-gtz p0, :cond_4

    return p1

    :cond_4
    return v3
.end method

.method private isHighSpeedFpsSwitched(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z
    .locals 1

    .line 214
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 215
    sget-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result p0

    sget-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 216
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

.method public static newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;
    .locals 2

    .line 73
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 74
    const-string v1, "UserSettingKey"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 75
    const-string p0, "StorageType"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 76
    new-instance p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;-><init>()V

    .line 77
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method protected getCaptureSessionListener()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;
    .locals 0

    .line 132
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    return-object p0
.end method

.method public onPause()V
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/Messageable;->unregisterMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    .line 90
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->onPause()V

    return-void
.end method

.method public onPickerScrollEnd()V
    .locals 3

    .line 195
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_2

    .line 196
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f090177

    .line 200
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 201
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getSelectedItemPosition()I

    move-result v0

    aget-object v0, v1, v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 202
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 203
    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 204
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-ne v0, v1, :cond_1

    .line 205
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_RECORDING_DUE_TO_HIGH_SPEED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 206
    :cond_1
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-ne v0, v1, :cond_2

    .line 207
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_RECORDING_DUE_TO_4K_60FPS:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onPickerValueChanged(I)V
    .locals 3

    .line 95
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    .line 96
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->getRequestSwitchCameraRunnable()Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 97
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object p1, v0, p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 99
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_1

    .line 100
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 102
    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 103
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-ne p1, v0, :cond_1

    :cond_0
    return-void

    .line 114
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 115
    sget-object v1, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFpsSupportedLens(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;I)Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    .line 116
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getCaptureFpsSameAsFps(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v1

    .line 117
    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->isHighSpeedFpsSwitched(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->changeEnabled(Z)V

    if-eqz v0, :cond_2

    .line 120
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mFps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 121
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 122
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->requestSwitchCamera(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V

    goto :goto_0

    .line 124
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {v0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 125
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    invoke-interface {p0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 83
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->onResume()V

    .line 84
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog;->mMessageDialogListener:Lcom/sonymobile/cinemapro/view/settingdialog/FpsSettingDialog$MessageDialogListenerImpl;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/Messageable;->registerMessageDialogListener(Lcom/sonymobile/cinemapro/Messageable$MessageDialogListener;)V

    return-void
.end method
