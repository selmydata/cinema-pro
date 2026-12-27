.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/IsoSettingView$IsoSettingViewListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V
    .locals 0

    .line 359
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIsoValueSelected(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Z)V
    .locals 2

    .line 363
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 364
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmChangeLocation(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    move-result-object v0

    if-eqz p3, :cond_0

    .line 365
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->AUTO_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 366
    :cond_0
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p3}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p3

    invoke-interface {p3, p2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 367
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p3

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p3, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p3

    const v1, 0x7f090134

    invoke-static {p0, p3, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mupdateValueText(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;I)V

    .line 368
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p3, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;->SET:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeSettingAction;Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    :cond_1
    return-void
.end method

.method public onRequestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V
    .locals 1

    .line 374
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmMessageable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/Messageable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 375
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$9;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmMessageable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/Messageable;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/Messageable;->requestShowToast(Lcom/sonymobile/cinemapro/view/toast/ToastView$MessageType;)V

    :cond_0
    return-void
.end method
