.class public Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;
.super Landroid/widget/HorizontalScrollView;
.source "ClickableHorizontalScrollView.java"


# instance fields
.field private mParentView:Landroid/view/View;

.field private mScrollX1:F

.field private mScrollX2:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 22
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mScrollX1:F

    .line 23
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mScrollX2:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 22
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mScrollX1:F

    .line 23
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mScrollX2:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 22
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mScrollX1:F

    .line 23
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mScrollX2:F

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 40
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->getY()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 42
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mParentView:Landroid/view/View;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 43
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mParentView:Landroid/view/View;

    .line 46
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mParentView:Landroid/view/View;

    if-eqz v0, :cond_4

    .line 47
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_2

    goto :goto_0

    .line 53
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mScrollX2:F

    .line 54
    iget v3, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mScrollX1:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x41200000    # 10.0f

    cmpl-float v0, v0, v3

    if-lez v0, :cond_4

    .line 57
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->setAction(I)V

    .line 58
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mParentView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 59
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->setAction(I)V

    goto :goto_0

    .line 64
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mParentView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    goto :goto_0

    .line 49
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mScrollX1:F

    .line 50
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ClickableHorizontalScrollView;->mParentView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 68
    :cond_4
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method
