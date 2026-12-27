.class public final Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$switchCameraListener$1;
.super Ljava/lang/Object;
.source "SwitchCameraPickerSettingDialog.kt"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016\u00a8\u0006\u0005"
    }
    d2 = {
        "com/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$switchCameraListener$1",
        "Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;",
        "onFinished",
        "",
        "onStarted",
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
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$switchCameraListener$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinished()V
    .locals 0

    return-void
.end method

.method public onStarted()V
    .locals 1

    .line 25
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$switchCameraListener$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;->setSwitchCameraRequested(Z)V

    return-void
.end method
