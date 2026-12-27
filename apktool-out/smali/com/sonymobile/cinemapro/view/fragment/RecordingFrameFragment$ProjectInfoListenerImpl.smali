.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ProjectInfoListenerImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 973
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;-><init>()V

    return-void
.end method


# virtual methods
.method public onProjectLoadCompleted(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 2

    .line 988
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz v0, :cond_0

    .line 989
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "New project information : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 990
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$monProjectLoadCompleted(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    :cond_0
    return-void
.end method

.method public onProjectLoadFailed()V
    .locals 0

    return-void
.end method

.method public onProjectLoadStarted()V
    .locals 0

    return-void
.end method

.method public onProjectUpdated(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 2

    .line 996
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz v0, :cond_0

    .line 997
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Update project information : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 998
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$monProjectUpdated(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    :cond_0
    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)V
    .locals 0

    .line 978
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$ProjectInfoListenerImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    return-void
.end method
