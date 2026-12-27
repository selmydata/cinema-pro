.class public final Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;
.super Ljava/lang/Object;
.source "SwitchCameraPickerSettingDialog.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x14
    name = "RequestSwitchCameraRunnable"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0000\u0008\u0084\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;",
        "Ljava/lang/Runnable;",
        "lens",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
        "(Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V",
        "getLens",
        "()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
        "run",
        "",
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


# instance fields
.field private final lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
            ")V"
        }
    .end annotation

    const-string v0, "lens"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-void
.end method


# virtual methods
.method public final getLens()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    return-object p0
.end method

.method public run()V
    .locals 2

    .line 95
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;->lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 96
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->changeEnabled(Z)V

    .line 97
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestSwitchCamera()V

    :cond_0
    return-void
.end method
