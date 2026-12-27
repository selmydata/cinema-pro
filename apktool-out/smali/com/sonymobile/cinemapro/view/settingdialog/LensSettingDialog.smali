.class public Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;
.source "LensSettingDialog.java"


# instance fields
.field private final mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;-><init>()V

    .line 34
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    return-void
.end method

.method public static newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;
    .locals 2

    .line 44
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 45
    const-string v1, "UserSettingKey"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 46
    new-instance p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;-><init>()V

    .line 47
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method protected getCaptureSessionListener()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;
    .locals 0

    .line 139
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->mCaptureSessionListener:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    return-object p0
.end method

.method protected getContentDescriptionValues()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getOptions(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, [Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 111
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 112
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v5

    .line 113
    invoke-static {v5}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v6

    invoke-static {v6}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 114
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getFocalLengthContentDescription(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 116
    invoke-static {v5}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getApertures(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 117
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    .line 118
    invoke-static {v5}, Ljava/util/Collections;->min(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    .line 119
    invoke-static {v5}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    .line 120
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 122
    invoke-virtual {v6}, Ljava/lang/Float;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Ljava/lang/Float;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v6, v5}, [Ljava/lang/Object;

    move-result-object v5

    const v6, 0x7f1001fb

    .line 120
    invoke-virtual {v7, v6, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    .line 124
    :cond_0
    const-string v5, ""

    :goto_1
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->isApertureSettingSupported()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 125
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 127
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ", "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 130
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getTextId()I

    move-result v4

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_3
    return-object v0
.end method

.method protected getEnabledItemListInternal([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 55
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 56
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v0

    .line 58
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p1

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getFpsSupportedOptions(I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object p1

    .line 57
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_0

    .line 61
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->getPickerValues(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    array-length p2, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_0

    aget-object v2, p0, v1

    .line 62
    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method protected onPickerScrollEnd()V
    .locals 4

    .line 83
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f090177

    .line 87
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    .line 88
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->isEnabledItem(I)Z

    move-result v1

    if-nez v1, :cond_2

    .line 89
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    const/4 v2, 0x0

    .line 90
    :goto_0
    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->getPickerValues(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    array-length v3, v3

    if-ge v2, v3, :cond_2

    .line 91
    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->getPickerValues(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    aget-object v3, v3, v2

    if-ne v3, v1, :cond_1

    .line 92
    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setPosition(I)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method protected onPickerValueChanged(I)V
    .locals 2

    .line 74
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->isEnabledItem(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    .line 76
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->getRequestSwitchCameraRunnable()Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 77
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->mValues:[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aget-object p1, v0, p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->requestSwitchCamera(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V

    :cond_0
    return-void
.end method
