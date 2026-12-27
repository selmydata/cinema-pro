.class Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$1;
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

    .line 147
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 150
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/launcher/ApplicationLauncher;->launchAudioSettings(Landroid/app/Activity;)V

    .line 151
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendChangeWindNoiseEvent()V

    return-void
.end method
