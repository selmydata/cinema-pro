.class Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$13;
.super Ljava/lang/Object;
.source "GlobalMenuDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V
    .locals 0

    .line 441
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$13;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 444
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 445
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$13;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 447
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 448
    new-instance p1, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;-><init>()V

    const-string v0, "setting_dialog"

    const v1, 0x7f0900dc

    invoke-virtual {p0, v1, p1, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 450
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    goto :goto_0

    .line 453
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$13;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_SETTING_DUE_TO_FPS_SETTING:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :cond_1
    :goto_0
    return-void
.end method
