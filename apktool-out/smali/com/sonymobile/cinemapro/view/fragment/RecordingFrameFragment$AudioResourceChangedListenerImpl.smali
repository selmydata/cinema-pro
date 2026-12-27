.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioResourceChangedListenerImpl"
.end annotation


# instance fields
.field private mIsExternalMic:Z

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Z)V
    .locals 0

    .line 1040
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1041
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;->mIsExternalMic:Z

    return-void
.end method


# virtual methods
.method public onAudioResourceChanged()V
    .locals 1

    .line 1046
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;->mIsExternalMic:Z

    if-eqz v0, :cond_1

    .line 1052
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$AudioResourceChangedListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getView()Landroid/view/View;

    move-result-object p0

    const v0, 0x7f090160

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    .line 1053
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isExternalMicConnected()Z

    move-result v0

    if-nez v0, :cond_0

    const v0, 0x7f100176

    .line 1054
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f100175

    .line 1056
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(I)V

    :cond_1
    :goto_0
    return-void
.end method
