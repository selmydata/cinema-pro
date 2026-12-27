.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;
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

    .line 135
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 138
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusMovingController(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    move-result-object v0

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I

    move-result v1

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    .line 139
    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mgetFocusLabelPosition2nd(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)I

    move-result v2

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mgetFocusSpeed(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)F

    move-result v3

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 140
    invoke-interface {p1, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 141
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v4

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmFocusMovingControlListener(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    move-result-object v5

    .line 138
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMoveFocus(IIFILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    .line 142
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->recordPullFocusTimes()V

    .line 143
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;->POS_B:Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendFocusChangedEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$Afkey;)V

    return-void
.end method
