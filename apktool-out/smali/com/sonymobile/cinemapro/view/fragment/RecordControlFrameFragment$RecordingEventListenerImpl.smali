.class Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;
.super Ljava/lang/Object;
.source "RecordControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecordingEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 393
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onMaxDurationReached()V
    .locals 1

    .line 432
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 433
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mchangeRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Z)V

    :cond_0
    return-void
.end method

.method public onMaxFileSizeReached()V
    .locals 1

    .line 439
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 440
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mchangeRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Z)V

    :cond_0
    return-void
.end method

.method public onRecordingFailed()V
    .locals 1

    .line 425
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 426
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mchangeRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Z)V

    :cond_0
    return-void
.end method

.method public onRecordingProgressChanged(J)V
    .locals 0

    return-void
.end method

.method public onStartRecording()V
    .locals 1

    .line 404
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    .line 405
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mchangeRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Z)V

    .line 407
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setIsRecording(Z)V

    return-void
.end method

.method public onStopRecording()V
    .locals 1

    .line 412
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 413
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mchangeRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Z)V

    .line 415
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setIsRecording(Z)V

    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V
    .locals 0

    .line 399
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    return-void
.end method
