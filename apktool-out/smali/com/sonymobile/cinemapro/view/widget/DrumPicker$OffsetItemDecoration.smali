.class Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "DrumPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/DrumPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "OffsetItemDecoration"
.end annotation


# instance fields
.field private mRowCount:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 698
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 2

    .line 705
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I

    move-result v0

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;->mRowCount:I

    div-int/2addr v0, v1

    add-int/lit8 v1, v1, -0x1

    div-int/lit8 v1, v1, 0x2

    mul-int/2addr v0, v1

    .line 706
    invoke-virtual {p3}, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I

    move-result v1

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;->mRowCount:I

    div-int/2addr v1, p0

    div-int/lit8 p0, p0, 0x2

    mul-int/2addr v1, p0

    .line 707
    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p0

    if-nez p0, :cond_0

    .line 709
    iput v0, p1, Landroid/graphics/Rect;->top:I

    goto :goto_0

    .line 710
    :cond_0
    invoke-virtual {p4}, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    if-ne p0, p2, :cond_1

    .line 711
    iput v1, p1, Landroid/graphics/Rect;->bottom:I

    :cond_1
    :goto_0
    return-void
.end method

.method setRowCount(I)V
    .locals 0

    .line 716
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;->mRowCount:I

    return-void
.end method
