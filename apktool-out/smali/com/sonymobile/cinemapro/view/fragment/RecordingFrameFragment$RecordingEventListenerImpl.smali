.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecordingEventListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 846
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onMaxDurationReached()V
    .locals 1

    .line 886
    const-string v0, "onMaxDurationReached"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 887
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz v0, :cond_0

    .line 888
    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mdisableFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 889
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmPreviewRequestable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/PreviewRequestable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 890
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmPreviewRequestable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/PreviewRequestable;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable;->requestScaleDownAnimation()V

    :cond_0
    return-void
.end method

.method public onMaxFileSizeReached()V
    .locals 1

    .line 897
    const-string v0, "onMaxFileSizeReached"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 898
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz v0, :cond_0

    .line 899
    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mdisableFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 900
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmPreviewRequestable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/PreviewRequestable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 901
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmPreviewRequestable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/PreviewRequestable;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable;->requestScaleDownAnimation()V

    :cond_0
    return-void
.end method

.method public onRecordingFailed()V
    .locals 1

    .line 875
    const-string v0, "onRecordingFailed"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 876
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz v0, :cond_0

    .line 877
    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mdisableFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V

    .line 878
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmPreviewRequestable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/PreviewRequestable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 879
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmPreviewRequestable(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/PreviewRequestable;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/PreviewRequestable;->requestScaleDownAnimation()V

    :cond_0
    return-void
.end method

.method public onRecordingProgressChanged(J)V
    .locals 2

    .line 867
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRecordingProgressChanged: progress="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 868
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz p0, :cond_0

    .line 869
    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$mupdateTimeCode(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;J)V

    :cond_0
    return-void
.end method

.method public onStartRecording()V
    .locals 0

    return-void
.end method

.method public onStopRecording()V
    .locals 0

    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V
    .locals 0

    .line 852
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$RecordingEventListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    return-void
.end method
