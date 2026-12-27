.class Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;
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

.field final synthetic val$grab:Landroid/view/View;

.field final synthetic val$grabImage:Landroid/widget/ImageView;

.field final synthetic val$grabText:Landroid/widget/TextView;

.field final synthetic val$peakingValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Landroid/widget/TextView;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 362
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$peakingValue:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$grab:Landroid/view/View;

    iput-object p4, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$grabImage:Landroid/widget/ImageView;

    iput-object p5, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$grabText:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 365
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    .line 366
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$mgetNextPeaking(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object v0

    .line 367
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$peakingValue:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 368
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 369
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 370
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$grab:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setActivated(Z)V

    .line 371
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$grabImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setActivated(Z)V

    .line 372
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$grabText:Landroid/widget/TextView;

    const v1, 0x3ecccccd    # 0.4f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_0

    .line 374
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$grab:Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setActivated(Z)V

    .line 375
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$grabImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setActivated(Z)V

    .line 376
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$9;->val$grabText:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 378
    :goto_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    return-void
.end method
