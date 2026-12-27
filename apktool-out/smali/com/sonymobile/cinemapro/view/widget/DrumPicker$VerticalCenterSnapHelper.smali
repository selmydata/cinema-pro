.class Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;
.super Landroidx/recyclerview/widget/LinearSnapHelper;
.source "DrumPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/DrumPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "VerticalCenterSnapHelper"
.end annotation


# instance fields
.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private mScroller:Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 720
    invoke-direct {p0}, Landroidx/recyclerview/widget/LinearSnapHelper;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;-><init>()V

    return-void
.end method


# virtual methods
.method public attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 729
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 730
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/LinearSnapHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I
    .locals 2

    .line 774
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/LinearSnapHelper;->calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I

    move-result-object p1

    .line 775
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    .line 776
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmRowCount(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)I

    move-result p0

    const/4 v0, 0x1

    .line 777
    aget v1, p1, v0

    if-eqz v1, :cond_0

    rem-int/lit8 p0, p0, 0x2

    if-nez p0, :cond_0

    .line 778
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    .line 779
    aget p2, p1, v0

    add-int/2addr p2, p0

    aput p2, p1, v0

    :cond_0
    return-object p1
.end method

.method protected createScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
    .locals 2

    .line 742
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->mScroller:Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;

    if-eqz v0, :cond_0

    return-object v0

    .line 745
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper$1;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;Landroid/content/Context;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->mScroller:Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;

    return-object v0
.end method

.method public findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
    .locals 0

    .line 735
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    .line 736
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmRowCount(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)I

    move-result p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$smgetVerticalCenterView(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method
