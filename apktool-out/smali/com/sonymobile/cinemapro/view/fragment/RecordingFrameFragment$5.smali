.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;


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

    .line 288
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 308
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusRange(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    move-result-object v0

    .line 309
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getFocusProgress()I

    move-result v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusRange(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getFocusMax()I

    move-result v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 310
    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 311
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v2

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    move-result-object p0

    .line 308
    invoke-virtual {p1, v0, v1, v2, p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->requestMicroAdjustment(IIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    return-void
.end method

.method public onPress(Landroid/view/View;Z)V
    .locals 3

    if-eqz p2, :cond_1

    .line 292
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusRange(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    move-result-object p2

    .line 293
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getFocusProgress()I

    move-result p2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusRange(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getFocusMax()I

    move-result v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 294
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 295
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    move-result-object v2

    .line 292
    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMicroAdjustment(IIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    .line 296
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmIsFocusingByVolumeKey(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 297
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->VOL_MINUS:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendFocusChangedEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;)V

    goto :goto_0

    .line 299
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->DOWN:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendFocusChangedEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;)V

    goto :goto_0

    .line 302
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$5;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    :goto_0
    return-void
.end method
