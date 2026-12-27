.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$14;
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

    .line 465
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$14;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl-IA;)V

    return-void
.end method


# virtual methods
.method onClickEvent(Landroid/view/View;)V
    .locals 0

    .line 468
    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 469
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$14;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    new-instance p1, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/AudioLevelSettingDialog;-><init>()V

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowSettingDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroidx/fragment/app/Fragment;)V

    goto :goto_0

    .line 471
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$14;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_SETTING_DUE_TO_FPS_SETTING:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowMessageDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :goto_0
    return-void
.end method
