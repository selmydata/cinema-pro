.class Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$7;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton$OnCheckedChangedListener;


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

    .line 327
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$7;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/Checkable;Z)V
    .locals 2

    .line 330
    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$7;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    if-eqz p2, :cond_0

    const v1, 0x7f10011d

    goto :goto_0

    :cond_0
    const v1, 0x7f10011c

    .line 331
    :goto_0
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 330
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 333
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$7;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 334
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$7;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;->-$$Nest$fgetmCameraAccessor(Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;)Lcom/sonymobile/cinemapro/CameraAccessor;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/sonymobile/cinemapro/CameraAccessor;->setMarkInFlag(Z)V

    .line 335
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->updateMarkInFlag(Z)V

    :cond_1
    return-void
.end method
