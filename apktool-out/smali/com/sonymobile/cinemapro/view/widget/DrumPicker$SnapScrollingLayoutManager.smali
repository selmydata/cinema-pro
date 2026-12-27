.class Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;
.super Landroidx/recyclerview/widget/LinearLayoutManager;
.source "DrumPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/DrumPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SnapScrollingLayoutManager"
.end annotation


# instance fields
.field private mSnapHelper:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 790
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method setSnapHelper(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;)V
    .locals 0

    .line 806
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;->mSnapHelper:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

    return-void
.end method

.method public smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V
    .locals 1

    .line 796
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;->mSnapHelper:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

    if-nez v0, :cond_0

    .line 797
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;->smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V

    return-void

    .line 800
    :cond_0
    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->createScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;

    move-result-object p1

    .line 801
    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->setTargetPosition(I)V

    .line 802
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;->startSmoothScroll(Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;)V

    return-void
.end method
