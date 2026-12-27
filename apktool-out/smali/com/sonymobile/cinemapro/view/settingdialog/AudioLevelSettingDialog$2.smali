.class Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$2;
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

.field final synthetic val$micButton:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 161
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$2;->val$micButton:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 164
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isExternalMicConnected()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 165
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_SETTING_DUE_TO_EXTERNAL_MIC:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 169
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    .line 170
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;->-$$Nest$mgetNextMic(Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;Lcom/sonymobile/cinemapro/setting/parameters/Mic;)Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    move-result-object v0

    .line 171
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v2, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 172
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog$2;->val$micButton:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/setting/parameters/Mic;)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 173
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->onMicSettingChanged()V

    .line 174
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->MIC:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->toString()Ljava/lang/String;

    move-result-object v1

    .line 175
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 174
    invoke-virtual {p0, v1, p1, v0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendMicChangeEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    :goto_0
    return-void
.end method
