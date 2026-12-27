.class Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;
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

.field final synthetic val$hdrQualityValue:Landroid/widget/TextView;

.field final synthetic val$isHdrQualitySelectable:Z

.field final synthetic val$lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

.field final synthetic val$stabilizerValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;ZLcom/sonymobile/cinemapro/configuration/parameters/Lens;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 211
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$isHdrQualitySelectable:Z

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    iput-object p4, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$hdrQualityValue:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$stabilizerValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 214
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$isHdrQualitySelectable:Z

    if-nez p1, :cond_1

    .line 215
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$lens:Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isHybridZoomSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 216
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_CHANGE_STABILIZER:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 218
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_CHANGE_HDR_QUALITY:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :goto_0
    return-void

    .line 222
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    if-ne p1, v0, :cond_3

    .line 223
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MULTI_FRAME_HDR_DESCRIPTION:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/Messageable;->requestShowDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    .line 224
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$hdrQualityValue:Landroid/widget/TextView;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 226
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 227
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$misStabilizerSupported(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 228
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$stabilizerValue:Landroid/widget/TextView;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 230
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$stabilizerValue:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 232
    :cond_2
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    goto :goto_1

    .line 236
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$hdrQualityValue:Landroid/widget/TextView;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 238
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 239
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$misStabilizerSupported(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 240
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$stabilizerValue:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 241
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    .line 240
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 242
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$4;->val$stabilizerValue:Landroid/widget/TextView;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 244
    :cond_4
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    :goto_1
    return-void
.end method
