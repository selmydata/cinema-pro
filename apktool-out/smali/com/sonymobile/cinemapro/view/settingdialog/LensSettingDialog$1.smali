.class Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog$1;
.super Ljava/lang/Object;
.source "LensSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureRequested()V
    .locals 2

    .line 38
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->changeEnabled(Z)V

    .line 39
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/LensSettingDialog;->setSwitchCameraRequested(Z)V

    return-void
.end method
