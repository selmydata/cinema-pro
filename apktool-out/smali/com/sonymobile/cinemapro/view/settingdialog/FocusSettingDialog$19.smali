.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$19;
.super Ljava/lang/Object;
.source "FocusSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->enableTouchFocus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V
    .locals 0

    .line 898
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$19;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/graphics/Rect;)V
    .locals 1

    .line 901
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 902
    const-string v0, "start touch focus"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 904
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$19;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    .line 905
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$19;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestClearFocus()V

    .line 906
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$19;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestForceTouchFocusMode()V

    .line 907
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$19;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestNotifyTouchedPosition(Landroid/graphics/Rect;)V

    return-void
.end method
