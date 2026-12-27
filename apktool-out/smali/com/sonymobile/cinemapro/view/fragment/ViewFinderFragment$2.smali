.class Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$2;
.super Ljava/lang/Object;
.source "ViewFinderFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->onScaleUpAnimationRequested(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

.field final synthetic val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 418
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$2;->val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 421
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ViewFinderFragment$2;->val$projectInfo:Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStartRecording(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void
.end method
