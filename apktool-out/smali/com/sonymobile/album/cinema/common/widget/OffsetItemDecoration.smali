.class public Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "OffsetItemDecoration.java"


# static fields
.field public static final DEFAULT_OFFSET_DP:F = 2.0f

.field public static final HORIZONTAL:I = 0x0

.field public static final VERTICAL:I = 0x1


# instance fields
.field protected mFooterItemOffset:I

.field protected mHeaderItemOffset:I

.field protected mItemHorizontalOffset:I

.field protected mItemVerticalOffset:I

.field protected mOrientation:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;-><init>(Landroid/content/Context;)V

    .line 45
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->setOrientation(I)V

    .line 46
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->makeDefault()V

    return-void
.end method

.method private makeDefault()V
    .locals 4

    const/high16 v0, 0x40000000    # 2.0f

    .line 50
    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/view/Dimensions;->dp(F)I

    move-result v0

    .line 51
    iget v1, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mOrientation:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    .line 52
    invoke-virtual {p0, v3, v0}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->setItemOffset(II)V

    goto :goto_0

    :cond_0
    if-nez v1, :cond_1

    .line 54
    invoke-virtual {p0, v0, v3}, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->setItemOffset(II)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public getItemOffset()I
    .locals 2

    .line 80
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mOrientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemHorizontalOffset:I

    :goto_0
    return p0
.end method

.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 3

    .line 87
    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p2

    .line 88
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p4

    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p4

    const/4 v0, 0x1

    sub-int/2addr p4, v0

    .line 90
    iget v1, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mOrientation:I

    const/4 v2, 0x0

    if-ne v1, v0, :cond_2

    if-nez p2, :cond_0

    .line 94
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemHorizontalOffset:I

    iget p3, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mHeaderItemOffset:I

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    invoke-virtual {p1, p2, p3, p2, p0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_0
    if-eq p2, p4, :cond_1

    .line 97
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemHorizontalOffset:I

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    invoke-virtual {p1, p2, v2, p2, p0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 100
    :cond_1
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemHorizontalOffset:I

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mFooterItemOffset:I

    invoke-virtual {p1, p2, v2, p2, p0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 103
    :cond_2
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutDirection()I

    move-result p3

    if-ne p3, v0, :cond_5

    if-nez p2, :cond_3

    .line 107
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemHorizontalOffset:I

    iget p3, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mHeaderItemOffset:I

    invoke-virtual {p1, p2, p3, p0, p3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_3
    if-eq p2, p4, :cond_4

    .line 110
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemHorizontalOffset:I

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    invoke-virtual {p1, p2, p0, v2, p0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 113
    :cond_4
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mFooterItemOffset:I

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    invoke-virtual {p1, p2, p0, v2, p0}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_5
    if-nez p2, :cond_6

    .line 120
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mHeaderItemOffset:I

    iget p3, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemHorizontalOffset:I

    invoke-virtual {p1, p2, p3, p0, p3}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    :cond_6
    if-eq p2, p4, :cond_7

    .line 123
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemHorizontalOffset:I

    invoke-virtual {p1, v2, p2, p0, p2}, Landroid/graphics/Rect;->set(IIII)V

    goto :goto_0

    .line 126
    :cond_7
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mFooterItemOffset:I

    invoke-virtual {p1, v2, p2, p0, p2}, Landroid/graphics/Rect;->set(IIII)V

    :goto_0
    return-void
.end method

.method public setFooterOffset(I)V
    .locals 0

    .line 69
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mFooterItemOffset:I

    return-void
.end method

.method public setHeaderOffset(I)V
    .locals 0

    .line 64
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mHeaderItemOffset:I

    return-void
.end method

.method public setItemOffset(II)V
    .locals 0

    .line 74
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemHorizontalOffset:I

    .line 75
    iput p2, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mItemVerticalOffset:I

    return-void
.end method

.method public setOrientation(I)V
    .locals 0

    .line 59
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/OffsetItemDecoration;->mOrientation:I

    return-void
.end method
