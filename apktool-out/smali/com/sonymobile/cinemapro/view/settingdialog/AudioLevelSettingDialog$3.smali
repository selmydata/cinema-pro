.class Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$3;
.super Ljava/lang/Object;
.source "AudioLevelSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 183
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 185
    new-instance v0, Landroid/content/Intent;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    const-class v1, Lcom/sonymobile/cinemapro/SettingInfoActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 186
    const-string p0, "key_tutorial_type"

    sget-object v1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->MIC_SETTING_WIZARD:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 188
    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
