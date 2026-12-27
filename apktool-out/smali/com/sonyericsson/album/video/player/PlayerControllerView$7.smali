.class Lcom/sonyericsson/album/video/player/PlayerControllerView$7;
.super Ljava/lang/Object;
.source "PlayerControllerView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/album/video/player/PlayerControllerView;->onAnimationEnd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/PlayerControllerView;)V
    .locals 0

    .line 523
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 526
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmCinemaDateTaken(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    const/4 v1, 0x0

    .line 527
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getEllipsisCount(I)I

    move-result v0

    if-lez v0, :cond_0

    .line 529
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmCinemaDateTaken(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v2}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmCinemaDateTaken(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v3}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmTimingInfoView(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v3

    .line 530
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v3

    iget-object v4, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v4}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmTimingInfoView(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v4

    .line 531
    invoke-virtual {v4}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v4

    .line 529
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 532
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmTimingInfoView(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v2}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmTimingInfoView(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v3}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmTimingInfoView(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v3

    .line 533
    invoke-virtual {v3}, Landroid/widget/TextView;->getPaddingRight()I

    move-result v3

    iget-object v4, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v4}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmTimingInfoView(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v4

    .line 534
    invoke-virtual {v4}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v4

    .line 532
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 535
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmCinemaDateTaken(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setSelected(Z)V

    :cond_0
    return-void
.end method
