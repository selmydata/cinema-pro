.class public abstract Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;
.super Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
.source "SwitchCameraPickerSettingDialog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$Companion;,
        Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008&\u0018\u0000 \u001d2\u00020\u0001:\u0002\u001d\u001eB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0014\u001a\u00020\u0008H\u0014J\u0008\u0010\u0015\u001a\u00020\u0016H\u0014J\u0008\u0010\u0017\u001a\u00020\u0016H\u0014J\u0008\u0010\u0018\u001a\u00020\u0016H\u0016J\u0008\u0010\u0019\u001a\u00020\u0016H\u0016J\u0010\u0010\u001a\u001a\u00020\u00162\u0006\u0010\u001b\u001a\u00020\u001cH\u0004R\u0012\u0010\u0003\u001a\u00020\u0004X\u00a4\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0005\u0010\u0006R\u001a\u0010\u0007\u001a\u00020\u0008X\u0084\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\t\"\u0004\u0008\n\u0010\u000bR \u0010\u000c\u001a\u0008\u0018\u00010\rR\u00020\u0000X\u0084\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;",
        "Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;",
        "()V",
        "captureSessionListener",
        "Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;",
        "getCaptureSessionListener",
        "()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;",
        "isSwitchCameraRequested",
        "",
        "()Z",
        "setSwitchCameraRequested",
        "(Z)V",
        "requestSwitchCameraRunnable",
        "Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;",
        "getRequestSwitchCameraRunnable",
        "()Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;",
        "setRequestSwitchCameraRunnable",
        "(Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;)V",
        "switchCameraListener",
        "Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;",
        "onClickBack",
        "onClickOk",
        "",
        "onCloseDialog",
        "onStart",
        "onStop",
        "requestSwitchCamera",
        "lens",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
        "Companion",
        "RequestSwitchCameraRunnable",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$Companion;

.field public static final REQUEST_TIME_INTERVAL_MILLIS:J = 0xc8L


# instance fields
.field private isSwitchCameraRequested:Z

.field private requestSwitchCameraRunnable:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;

.field private final switchCameraListener:Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->Companion:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;-><init>()V

    .line 20
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$switchCameraListener$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$switchCameraListener$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;)V

    check-cast v0, Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->switchCameraListener:Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;

    return-void
.end method


# virtual methods
.method protected abstract getCaptureSessionListener()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;
.end method

.method protected final getRequestSwitchCameraRunnable()Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->requestSwitchCameraRunnable:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;

    return-object p0
.end method

.method protected final isSwitchCameraRequested()Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->isSwitchCameraRequested:Z

    return p0
.end method

.method protected onClickBack()Z
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->isPreviewStateReady()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    .line 64
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onClickBack()Z

    move-result p0

    :goto_0
    return p0
.end method

.method protected onClickOk()V
    .locals 2

    .line 69
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f09023c

    .line 70
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 71
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onClickOk()V

    :cond_1
    return-void
.end method

.method protected onCloseDialog()V
    .locals 1

    .line 76
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onCloseDialog()V

    .line 77
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->requestSwitchCameraRunnable:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;

    if-eqz p0, :cond_0

    .line 78
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    check-cast p0, Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onStart()V
    .locals 2

    .line 45
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onStart()V

    .line 46
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 47
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->switchCameraListener:Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V

    .line 48
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->getCaptureSessionListener()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 2

    .line 53
    invoke-super {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onStop()V

    .line 54
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 55
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->switchCameraListener:Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V

    .line 56
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->getCaptureSessionListener()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V

    :cond_0
    return-void
.end method

.method protected final requestSwitchCamera(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V
    .locals 4

    const-string v0, "lens"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Lens"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    if-eq v0, p1, :cond_0

    .line 85
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V

    .line 86
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    .line 87
    move-object v1, v0

    check-cast v1, Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 88
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->requestSwitchCameraRunnable:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;

    :cond_0
    return-void
.end method

.method protected final setRequestSwitchCameraRunnable(Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->requestSwitchCameraRunnable:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;

    return-void
.end method

.method protected final setSwitchCameraRequested(Z)V
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->isSwitchCameraRequested:Z

    return-void
.end method
