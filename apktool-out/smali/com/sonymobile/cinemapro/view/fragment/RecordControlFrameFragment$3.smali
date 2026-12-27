.class Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$3;
.super Ljava/lang/Object;
.source "RecordControlFrameFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 160
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$3;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mhandleRecordButtonReleased(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V

    .line 161
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->SW_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    .line 162
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->toString()Ljava/lang/String;

    move-result-object p1

    .line 161
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setCaptureTrigger(Ljava/lang/String;)V

    return-void
.end method
