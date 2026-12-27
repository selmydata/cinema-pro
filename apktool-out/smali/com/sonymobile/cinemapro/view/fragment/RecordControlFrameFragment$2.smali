.class Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;
.super Ljava/lang/Object;
.source "RecordControlFrameFragment.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field mIsTouched:Z

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 86
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->mIsTouched:Z

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 89
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    const/4 v3, 0x5

    if-eq v0, v3, :cond_4

    const/4 v3, 0x6

    if-eq v0, v3, :cond_2

    goto :goto_1

    .line 116
    :cond_0
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mhandleRecordButtonCanceled(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V

    .line 117
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->mIsTouched:Z

    goto :goto_1

    .line 98
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {v0, p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$misButtonContainPoint(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/MotionEvent;Landroid/view/View;)Z

    move-result p2

    if-nez p2, :cond_5

    .line 99
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mhandleRecordButtonCanceled(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V

    .line 100
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->mIsTouched:Z

    goto :goto_1

    .line 107
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {v0, p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$misButtonContainPoint(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/MotionEvent;Landroid/view/View;)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->mIsTouched:Z

    if-eqz p2, :cond_3

    .line 108
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_0

    .line 110
    :cond_3
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mhandleRecordButtonCanceled(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V

    .line 112
    :goto_0
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->mIsTouched:Z

    goto :goto_1

    .line 93
    :cond_4
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-static {p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->-$$Nest$mhandleRecordButtonPressed(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V

    .line 94
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;->mIsTouched:Z

    :cond_5
    :goto_1
    return v1
.end method
