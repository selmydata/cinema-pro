.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;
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

    .line 322
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl-IA;)V

    return-void
.end method


# virtual methods
.method public onClickEvent(Landroid/view/View;)V
    .locals 1

    .line 325
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 327
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$misInternalProject(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 329
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 330
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;->newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/view/settingdialog/CaptureFpsSettingDialog;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowSettingDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroidx/fragment/app/Fragment;)V

    goto :goto_0

    .line 332
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$misInternalProject(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 334
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_FPS_DUE_TO_RECORDING_SD_CARD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowMessageDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 336
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    if-ne p1, v0, :cond_3

    .line 337
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_FPS_DUE_TO_PROJECT_FPS_120:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowMessageDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 339
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mcanChangeProjectSettings(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 340
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowMessageDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    goto :goto_0

    .line 343
    :cond_4
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$4;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING_AFTER_REC:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowMessageDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :goto_0
    return-void
.end method
