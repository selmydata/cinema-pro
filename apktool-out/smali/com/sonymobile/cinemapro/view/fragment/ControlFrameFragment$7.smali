.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$7;
.super Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;
.source "ControlFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 381
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$7;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl-IA;)V

    return-void
.end method


# virtual methods
.method public onClickEvent(Landroid/view/View;)V
    .locals 0

    .line 384
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 385
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$7;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowOtherSettingDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)V

    goto :goto_0

    .line 387
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$7;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_IRIS_SETTING_IN_CURRENT_LENS:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowMessageDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :goto_0
    return-void
.end method
