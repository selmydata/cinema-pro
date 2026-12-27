.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CaptureCallbackImpl"
.end annotation


# instance fields
.field private mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1486
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;-><init>()V

    return-void
.end method

.method private finish()V
    .locals 0

    .line 1506
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    if-eqz p0, :cond_0

    .line 1507
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$monCaptureFinished(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onCaptureCompleted()V
    .locals 0

    .line 1496
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;->finish()V

    return-void
.end method

.method public onCaptureFailed()V
    .locals 1

    .line 1501
    const-string v0, "Failed to capture."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1502
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;->finish()V

    return-void
.end method

.method setFragment(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 1491
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$CaptureCallbackImpl;->mFragment:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    return-void
.end method
