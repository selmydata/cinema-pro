.class public Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;
.super Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;
.source "GridOffsetItemDecoration.java"


# static fields
.field private static final DEFAULT_OFFSET_DP:F = 2.0f


# instance fields
.field private mSpanCount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;-><init>(Landroid/content/Context;)V

    .line 29
    iput p2, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mSpanCount:I

    const/4 p2, 0x1

    .line 30
    invoke-super {p0, p2}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->setOrientation(I)V

    .line 31
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->makeDefault(Landroid/content/Context;)V

    return-void
.end method

.method private makeDefault(Landroid/content/Context;)V
    .locals 0

    .line 35
    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/view/Dimensions;->initialize(Landroid/content/Context;)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 36
    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/view/Dimensions;->dp(F)I

    move-result p1

    .line 37
    invoke-virtual {p0, p1, p1}, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->setItemOffset(II)V

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 5

    .line 61
    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p2

    .line 62
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mSpanCount:I

    rem-int v0, p2, v0

    .line 63
    iget v1, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mItemHorizontalOffset:I

    mul-int/2addr v1, v0

    iget v2, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mSpanCount:I

    div-int/2addr v1, v2

    .line 64
    iget v2, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mItemHorizontalOffset:I

    const/4 v3, 0x1

    add-int/2addr v0, v3

    iget v4, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mItemHorizontalOffset:I

    mul-int/2addr v0, v4

    iget v4, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mSpanCount:I

    div-int/2addr v0, v4

    sub-int/2addr v2, v0

    .line 66
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutDirection()I

    move-result p3

    if-eq p3, v3, :cond_0

    .line 67
    iput v1, p1, Landroid/graphics/Rect;->left:I

    .line 68
    iput v2, p1, Landroid/graphics/Rect;->right:I

    goto :goto_0

    .line 70
    :cond_0
    iput v2, p1, Landroid/graphics/Rect;->left:I

    .line 71
    iput v1, p1, Landroid/graphics/Rect;->right:I

    .line 74
    :goto_0
    iget p3, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mSpanCount:I

    if-ge p2, p3, :cond_1

    .line 75
    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mHeaderItemOffset:I

    iput p0, p1, Landroid/graphics/Rect;->top:I

    goto :goto_1

    .line 77
    :cond_1
    iget p3, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mItemVerticalOffset:I

    iput p3, p1, Landroid/graphics/Rect;->top:I

    .line 78
    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I

    move-result p3

    iget p4, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mSpanCount:I

    sub-int/2addr p3, p4

    if-lt p2, p3, :cond_2

    .line 79
    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/GridOffsetItemDecoration;->mFooterItemOffset:I

    iput p0, p1, Landroid/graphics/Rect;->bottom:I

    :cond_2
    :goto_1
    return-void
.end method

.method public setFirstColumnOffset(I)V
    .locals 0

    .line 43
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->setHeaderOffset(I)V

    return-void
.end method

.method public setLastColumnOffset(I)V
    .locals 0

    .line 49
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->setFooterOffset(I)V

    return-void
.end method

.method public setOrientation(I)V
    .locals 0

    .line 54
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
