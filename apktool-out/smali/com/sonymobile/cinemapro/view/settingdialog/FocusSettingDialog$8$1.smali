.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;
.super Ljava/lang/Object;
.source "FocusSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;)V
    .locals 0

    .line 341
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;->this$1:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusMoved(I)V
    .locals 1

    .line 344
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;->this$1:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;->this$1:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelPointerSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Landroid/widget/SeekBar;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;->this$1:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmSettings(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 346
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;->this$1:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 347
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;->this$1:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmLabelPointerSeekBar1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 348
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8$1;->this$1:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$msetFocusLabelPosition1st(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;I)V

    :cond_0
    return-void
.end method
