.class Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper$1;
.super Landroidx/recyclerview/widget/LinearSmoothScroller;
.source "DrumPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->createScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# static fields
.field private static final MILLISECONDS_PER_INCH:F = 100.0f


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

.field final synthetic val$layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;Landroid/content/Context;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
    .locals 0

    .line 745
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper$1;->val$layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/LinearSmoothScroller;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected calculateSpeedPerPixel(Landroid/util/DisplayMetrics;)F
    .locals 0

    .line 750
    iget p0, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    int-to-float p0, p0

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr p1, p0

    return p1
.end method

.method protected onTargetFound(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$Action;)V
    .locals 2

    .line 755
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper$1;->val$layoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p2, v0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x0

    .line 760
    aget p2, p1, p2

    const/4 v0, 0x1

    .line 761
    aget p1, p1, v0

    .line 762
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper$1;->calculateTimeForDeceleration(I)I

    move-result v0

    if-lez v0, :cond_1

    .line 764
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper$1;->mDecelerateInterpolator:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p3, p2, p1, v0, p0}, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$Action;->update(IIILandroid/view/animation/Interpolator;)V

    :cond_1
    return-void
.end method
