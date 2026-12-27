.class Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$1;
.super Ljava/lang/Object;
.source "DispCustomDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;

.field final synthetic val$histogramValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$1;->val$histogramValue:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 74
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->HISTOGRAM:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 75
    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    .line 76
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->-$$Nest$mgetNextHistogram(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    move-result-object v0

    .line 77
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$1;->val$histogramValue:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 78
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 79
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    return-void
.end method
