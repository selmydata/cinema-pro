.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/RecordButtonEventNotifier$RecordButtonEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecordButtonEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 907
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onRecordButtonEvent(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V
    .locals 1

    .line 917
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz v0, :cond_3

    .line 918
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 926
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mhandleRecordButtonCanceled(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    goto :goto_0

    .line 923
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mhandleRecordButtonReleased(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Z

    goto :goto_0

    .line 920
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mhandleRecordButtonPressed(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Z

    :cond_3
    :goto_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V
    .locals 0

    .line 912
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordButtonEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    return-void
.end method
