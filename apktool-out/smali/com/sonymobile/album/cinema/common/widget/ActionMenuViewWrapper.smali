.class public Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;
.super Landroid/widget/LinearLayout;
.source "ActionMenuViewWrapper.java"


# instance fields
.field private mActionMenuView:Landroidx/appcompat/widget/ActionMenuView;

.field private mActionMenuViewLayoutParams:Landroid/widget/LinearLayout$LayoutParams;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 35
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 37
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->setOrientation(I)V

    const/16 p1, 0x10

    .line 38
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->setGravity(I)V

    .line 43
    new-instance p1, Landroidx/appcompat/widget/ActionMenuView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroidx/appcompat/widget/ActionMenuView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->mActionMenuView:Landroidx/appcompat/widget/ActionMenuView;

    .line 44
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->getMinimumHeight()I

    move-result p2

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/ActionMenuView;->setMinimumHeight(I)V

    .line 45
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->mActionMenuViewLayoutParams:Landroid/widget/LinearLayout$LayoutParams;

    .line 47
    new-instance p1, Landroid/widget/Space;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p3, p2, p2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p1, p3}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 48
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->mActionMenuView:Landroidx/appcompat/widget/ActionMenuView;

    iget-object p3, p0, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->mActionMenuViewLayoutParams:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p1, p3}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 49
    new-instance p1, Landroid/widget/Space;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/widget/Space;-><init>(Landroid/content/Context;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, p2, p2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p1, p3}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public getActionMenuView()Landroidx/appcompat/widget/ActionMenuView;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->mActionMenuView:Landroidx/appcompat/widget/ActionMenuView;

    return-object p0
.end method

.method public relayout()V
    .locals 6

    .line 57
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->mActionMenuView:Landroidx/appcompat/widget/ActionMenuView;

    invoke-virtual {v0}, Landroidx/appcompat/widget/ActionMenuView;->getMenu()Landroid/view/Menu;

    move-result-object v0

    .line 58
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->mActionMenuViewLayoutParams:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 59
    invoke-interface {v0}, Landroid/view/Menu;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 60
    invoke-interface {v0, v2}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/MenuItem;->isVisible()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 61
    iget-object v3, p0, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->mActionMenuViewLayoutParams:Landroid/widget/LinearLayout$LayoutParams;

    iget v4, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/high16 v5, 0x3f800000    # 1.0f

    add-float/2addr v4, v5

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 64
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ActionMenuViewWrapper;->requestLayout()V

    return-void
.end method
