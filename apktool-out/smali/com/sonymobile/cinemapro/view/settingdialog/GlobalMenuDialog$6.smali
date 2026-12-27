.class Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;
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

.field final synthetic val$wbModeValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 273
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->val$wbModeValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 276
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-ne p1, v0, :cond_0

    .line 277
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->val$wbModeValue:Landroid/widget/TextView;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 279
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 280
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v3, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    goto :goto_0

    .line 284
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->val$wbModeValue:Landroid/widget/TextView;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 286
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 287
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v3, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    .line 291
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 292
    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;

    .line 293
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 294
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    .line 293
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/WbModeExtensionData;->getWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 296
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$6;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_1
    return-void
.end method
