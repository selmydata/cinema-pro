.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$10;
.super Ljava/lang/Object;
.source "FocusSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->bindListeners()V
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

    .line 680
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$10;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 683
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$10;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    .line 684
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$10;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    new-instance p1, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusDetailSettingDialog;-><init>()V

    const-string v0, "setting_dialog"

    const/16 v1, 0x65

    invoke-virtual {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->showDialog(Landroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    return-void
.end method
