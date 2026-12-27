.class Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$1;
.super Ljava/lang/Object;
.source "RecordControlFrameFragment.java"

# interfaces
.implements Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;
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

    .line 76
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$1;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouchExplorationStateChanged(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 79
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$1;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$misDialogOpened(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 80
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$1;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mfocusOnRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

    :cond_0
    return-void
.end method
