.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;
.super Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;
.source "ControlFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->updatePeaking(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

.field final synthetic val$grab:Landroid/view/View;

.field final synthetic val$grabImage:Landroid/widget/ImageView;

.field final synthetic val$grabText:Landroid/widget/TextView;

.field final synthetic val$peakingValue:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroid/widget/TextView;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 0

    .line 1090
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$peakingValue:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$grab:Landroid/view/View;

    iput-object p5, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$grabImage:Landroid/widget/ImageView;

    iput-object p6, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$grabText:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl-IA;)V

    return-void
.end method


# virtual methods
.method onClickEvent(Landroid/view/View;)V
    .locals 3

    .line 1093
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    .line 1094
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mgetNextPeaking(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object v0

    .line 1095
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$peakingValue:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getShortStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1096
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 1097
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1098
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$grab:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setActivated(Z)V

    .line 1099
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$grabImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setActivated(Z)V

    .line 1100
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$grabText:Landroid/widget/TextView;

    const v1, 0x3ecccccd    # 0.4f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    goto :goto_0

    .line 1102
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$grab:Landroid/view/View;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setActivated(Z)V

    .line 1103
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$grabImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setActivated(Z)V

    .line 1104
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$17;->val$grabText:Landroid/widget/TextView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1106
    :goto_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->MENU:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    return-void
.end method
