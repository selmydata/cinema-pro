.class final Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ScreenGrabCustomImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "OnGestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;


# direct methods
.method private constructor <init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)V
    .locals 0

    .line 630
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener;-><init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 633
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$fgetmIsBroken(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 634
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    const/16 v0, 0xc8

    invoke-static {p0, v0, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->-$$Nest$mstartScaleAnimation(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;ILandroid/view/MotionEvent;)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 641
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnGestureListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->performClick()Z

    move-result p0

    return p0
.end method
