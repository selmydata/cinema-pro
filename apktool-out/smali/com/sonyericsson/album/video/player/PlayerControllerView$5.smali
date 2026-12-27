.class Lcom/sonyericsson/album/video/player/PlayerControllerView$5;
.super Ljava/lang/Object;
.source "PlayerControllerView.java"

# interfaces
.implements Lcom/sonyericsson/album/video/player/PlayPauseButton$OnAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/album/video/player/PlayerControllerView;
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

    .line 307
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd()V
    .locals 2

    .line 315
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmVideoTitle(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 316
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmVideoTitle(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v0

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 318
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmCinemaDateTaken(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 319
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerControllerView$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerControllerView;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->-$$Nest$fgetmCinemaDateTaken(Lcom/sonyericsson/album/video/player/PlayerControllerView;)Landroid/widget/TextView;

    move-result-object p0

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    :cond_1
    return-void
.end method
