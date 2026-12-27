.class public Lcom/sonymobile/cinemapro/view/widget/DrumPicker;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "DrumPicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;,
        Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;,
        Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;,
        Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;,
        Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;,
        Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;,
        Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;,
        Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;
    }
.end annotation


# static fields
.field private static final CENTERING_TOUCH_SLOP_RATE:F = 0.2f

.field private static final DEFAULT_ROW_COUNT:I = 0x5

.field private static final RAPID_SCROLL_VELOCITY_THRESHOLD_PX:I = 0xa


# instance fields
.field private mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

.field private final mCenterBackgroundColor:Landroid/graphics/drawable/Drawable;

.field private final mCenterDisablingBackgroundColor:Landroid/graphics/drawable/Drawable;

.field private mCenterItemPosition:I

.field private final mCenterItemTextColor:I

.field private final mCenterScrollingBackgroundColor:Landroid/graphics/drawable/Drawable;

.field private final mDisableCenterItemTextColor:I

.field private final mDisableItemTextColor:I

.field private final mDisableOverlayColor:Landroid/graphics/drawable/Drawable;

.field private final mGradation:Landroid/graphics/drawable/Drawable;

.field private final mIndicatorIcon:Landroid/graphics/drawable/Drawable;

.field private final mIndicatorIconDisabled:Landroid/graphics/drawable/Drawable;

.field private final mIndicatorIconFocused:Landroid/graphics/drawable/Drawable;

.field private mItemDecoration:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;

.field private final mItemTextColor:I

.field private mLayoutManager:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;

.field private mOnCenterClickListener:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;

.field private mOnValueChangedListener:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;

.field private mRequestScroll:Z

.field private mRowCount:I

.field private mSnapHelper:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

.field private final mUpdateItemViewTask:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCenterItemPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmOnCenterClickListener(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mOnCenterClickListener:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mblockFocus(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->blockFocus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misVisibleBottom(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->isVisibleBottom(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misVisibleTop(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->isVisibleTop(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateCenterItemPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->updateCenterItemPosition(IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateItemTextColor(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->updateItemTextColor()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetVerticalCenterView(Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getVerticalCenterView(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 111
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    .line 42
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f060055

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemTextColor:I

    .line 44
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f060056

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mItemTextColor:I

    .line 45
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 46
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0600cd

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-direct {p1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterBackgroundColor:Landroid/graphics/drawable/Drawable;

    .line 48
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0600d0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableCenterItemTextColor:I

    .line 50
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0600d2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableItemTextColor:I

    .line 51
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 52
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0600cf

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-direct {p1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterScrollingBackgroundColor:Landroid/graphics/drawable/Drawable;

    .line 53
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 54
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0600ce

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-direct {p1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterDisablingBackgroundColor:Landroid/graphics/drawable/Drawable;

    .line 55
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 56
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0600d1

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-direct {p1, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableOverlayColor:Landroid/graphics/drawable/Drawable;

    .line 58
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0800d6

    invoke-virtual {p1, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mGradation:Landroid/graphics/drawable/Drawable;

    .line 60
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0800db

    invoke-virtual {p1, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIcon:Landroid/graphics/drawable/Drawable;

    .line 62
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0800d9

    invoke-virtual {p1, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIconDisabled:Landroid/graphics/drawable/Drawable;

    .line 64
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0800d8

    invoke-virtual {p1, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIconFocused:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x5

    .line 71
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    const/4 p1, 0x0

    .line 72
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    .line 85
    new-instance p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mUpdateItemViewTask:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 115
    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 42
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f060055

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemTextColor:I

    .line 44
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f060056

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mItemTextColor:I

    .line 45
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 46
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f0600cd

    invoke-virtual {p2, v0}, Landroid/content/Context;->getColor(I)I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterBackgroundColor:Landroid/graphics/drawable/Drawable;

    .line 48
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0600d0

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableCenterItemTextColor:I

    .line 50
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0600d2

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableItemTextColor:I

    .line 51
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 52
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f0600cf

    invoke-virtual {p2, v0}, Landroid/content/Context;->getColor(I)I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterScrollingBackgroundColor:Landroid/graphics/drawable/Drawable;

    .line 53
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 54
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f0600ce

    invoke-virtual {p2, v0}, Landroid/content/Context;->getColor(I)I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterDisablingBackgroundColor:Landroid/graphics/drawable/Drawable;

    .line 55
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 56
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f0600d1

    invoke-virtual {p2, v0}, Landroid/content/Context;->getColor(I)I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableOverlayColor:Landroid/graphics/drawable/Drawable;

    .line 58
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0800d6

    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mGradation:Landroid/graphics/drawable/Drawable;

    .line 60
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0800db

    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIcon:Landroid/graphics/drawable/Drawable;

    .line 62
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0800d9

    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIconDisabled:Landroid/graphics/drawable/Drawable;

    .line 64
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0800d8

    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIconFocused:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x5

    .line 71
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    const/4 p1, 0x0

    .line 72
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    .line 85
    new-instance p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mUpdateItemViewTask:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 119
    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 42
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f060055

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemTextColor:I

    .line 44
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f060056

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mItemTextColor:I

    .line 45
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 46
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0600cd

    invoke-virtual {p2, p3}, Landroid/content/Context;->getColor(I)I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterBackgroundColor:Landroid/graphics/drawable/Drawable;

    .line 48
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0600d0

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableCenterItemTextColor:I

    .line 50
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0600d2

    invoke-virtual {p1, p2}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableItemTextColor:I

    .line 51
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 52
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0600cf

    invoke-virtual {p2, p3}, Landroid/content/Context;->getColor(I)I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterScrollingBackgroundColor:Landroid/graphics/drawable/Drawable;

    .line 53
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 54
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0600ce

    invoke-virtual {p2, p3}, Landroid/content/Context;->getColor(I)I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterDisablingBackgroundColor:Landroid/graphics/drawable/Drawable;

    .line 55
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    .line 56
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0600d1

    invoke-virtual {p2, p3}, Landroid/content/Context;->getColor(I)I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableOverlayColor:Landroid/graphics/drawable/Drawable;

    .line 58
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0800d6

    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mGradation:Landroid/graphics/drawable/Drawable;

    .line 60
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0800db

    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIcon:Landroid/graphics/drawable/Drawable;

    .line 62
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0800d9

    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIconDisabled:Landroid/graphics/drawable/Drawable;

    .line 64
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0800d8

    invoke-virtual {p1, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIconFocused:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x5

    .line 71
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    const/4 p1, 0x0

    .line 72
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    .line 85
    new-instance p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask-IA;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mUpdateItemViewTask:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;

    return-void
.end method

.method private blockFocus()V
    .locals 1

    const/high16 v0, 0x60000

    .line 524
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setDescendantFocusability(I)V

    .line 525
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->requestFocus()Z

    return-void
.end method

.method private static getCenterYCoordinate(Landroid/view/View;)I
    .locals 1

    if-eqz p0, :cond_0

    .line 520
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    add-int/2addr v0, p0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static getVerticalCenterView(Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 6

    .line 507
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 508
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 509
    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getCenterYCoordinate(Landroid/view/View;)I

    move-result v3

    .line 510
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v4

    add-int/lit8 v5, p1, -0x1

    div-int/lit8 v5, v5, 0x2

    mul-int/2addr v4, v5

    .line 511
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v5

    add-int/2addr v5, v4

    if-gt v4, v3, :cond_0

    if-gt v3, v5, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private isVisibleBottom(I)Z
    .locals 4

    .line 538
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getVerticalCenterView(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 542
    :cond_0
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v0

    .line 543
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->getItemCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-eq p1, v2, :cond_1

    sub-int/2addr p1, v0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    div-int/lit8 p0, p0, 0x2

    sub-int/2addr p0, v3

    if-le p1, p0, :cond_2

    :cond_1
    move v1, v3

    :cond_2
    return v1
.end method

.method private isVisibleTop(I)Z
    .locals 3

    .line 529
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getVerticalCenterView(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 533
    :cond_0
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v0

    const/4 v2, 0x1

    if-eqz p1, :cond_1

    sub-int/2addr v0, p1

    .line 534
    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    div-int/lit8 p0, p0, 0x2

    sub-int/2addr p0, v2

    if-le v0, p0, :cond_2

    :cond_1
    move v1, v2

    :cond_2
    return v1
.end method

.method private scrollTo(I)V
    .locals 3

    .line 498
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getMeasuredHeight()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 499
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRequestScroll:Z

    return-void

    .line 502
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getMeasuredHeight()I

    move-result v0

    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    div-int/2addr v0, v2

    sub-int/2addr v2, v1

    div-int/lit8 v2, v2, 0x2

    mul-int/2addr v0, v2

    .line 503
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mLayoutManager:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;->scrollToPositionWithOffset(II)V

    return-void
.end method

.method private setTextColor(IZ)V
    .locals 2

    .line 463
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mLayoutManager:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 467
    :cond_0
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;

    if-nez v0, :cond_1

    return-void

    .line 472
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmEnabledItemList(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_6

    if-eqz p2, :cond_2

    .line 473
    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemTextColor:I

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mItemTextColor:I

    .line 474
    :goto_0
    iget-object v1, v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    if-eq p1, v1, :cond_3

    .line 475
    iget-object v1, v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3
    if-eqz p2, :cond_4

    .line 480
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIconFocused:Landroid/graphics/drawable/Drawable;

    goto :goto_1

    .line 481
    :cond_4
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_5

    .line 482
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIconDisabled:Landroid/graphics/drawable/Drawable;

    goto :goto_1

    .line 484
    :cond_5
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mIndicatorIcon:Landroid/graphics/drawable/Drawable;

    .line 486
    :goto_1
    iget-object p1, v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->indicator:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eq p0, p1, :cond_8

    .line 487
    iget-object p1, v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->indicator:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    :cond_6
    if-eqz p2, :cond_7

    .line 490
    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableCenterItemTextColor:I

    goto :goto_2

    :cond_7
    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableItemTextColor:I

    .line 491
    :goto_2
    iget-object p1, v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p1

    if-eq p0, p1, :cond_8

    .line 492
    iget-object p1, v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_8
    :goto_3
    return-void
.end method

.method private updateCenterItemPosition(IZ)V
    .locals 2

    .line 441
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    if-eq v0, p1, :cond_1

    .line 443
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    .line 444
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {v1, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->setCenterPosition(I)V

    .line 445
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->requestItemFocus(I)V

    if-eqz p2, :cond_0

    .line 446
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mOnValueChangedListener:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;

    if-eqz p2, :cond_0

    .line 447
    invoke-interface {p2, p0, v0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;->onValueChanged(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;II)V

    .line 449
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->invalidate()V

    :cond_1
    return-void
.end method

.method private updateItemTextColor()V
    .locals 6

    .line 454
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    .line 455
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getScrollState()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 456
    :goto_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mLayoutManager:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;->getItemCount()I

    move-result v3

    move v4, v2

    :goto_1
    if-ge v4, v3, :cond_2

    if-eqz v0, :cond_1

    .line 457
    iget v5, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    if-ne v5, v4, :cond_1

    move v5, v1

    goto :goto_2

    :cond_1
    move v5, v2

    :goto_2
    invoke-direct {p0, v4, v5}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setTextColor(IZ)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method


# virtual methods
.method public getMarkedPosition()I
    .locals 0

    .line 395
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    .line 396
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->getMarkedItemPosition()I

    move-result p0

    return p0
.end method

.method public getSelectedItemPosition()I
    .locals 0

    .line 386
    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    return p0
.end method

.method public isEnabledItem(I)Z
    .locals 1

    .line 406
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 407
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    .line 408
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->getEnabledItemList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 185
    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onAttachedToWindow()V

    .line 186
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mSnapHelper:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 187
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mLayoutManager:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mSnapHelper:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;->setSnapHelper(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 192
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mLayoutManager:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;->setSnapHelper(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;)V

    .line 193
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mSnapHelper:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 194
    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onDetachedFromWindow()V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 214
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->onDraw(Landroid/graphics/Canvas;)V

    .line 216
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getHeight()I

    move-result v0

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    div-int/2addr v0, v1

    add-int/lit8 v1, v1, -0x1

    .line 217
    div-int/lit8 v1, v1, 0x2

    mul-int/2addr v1, v0

    add-int/2addr v0, v1

    .line 219
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->isEnabled()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 220
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterDisablingBackgroundColor:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getWidth()I

    move-result v4

    invoke-virtual {v2, v3, v1, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 221
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterDisablingBackgroundColor:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 222
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getScrollState()I

    move-result v2

    if-eqz v2, :cond_1

    .line 223
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterScrollingBackgroundColor:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getWidth()I

    move-result v4

    invoke-virtual {v2, v3, v1, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 224
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterScrollingBackgroundColor:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 226
    :cond_1
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmEnabledItemList(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Ljava/util/List;

    move-result-object v2

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {v4}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmCenterPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)I

    move-result v4

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    .line 227
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 228
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterBackgroundColor:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getWidth()I

    move-result v4

    invoke-virtual {v2, v3, v1, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 229
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterBackgroundColor:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 231
    :cond_2
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterDisablingBackgroundColor:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getWidth()I

    move-result v4

    invoke-virtual {v2, v3, v1, v4, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 232
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterDisablingBackgroundColor:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :goto_0
    return-void
.end method

.method public onDrawForeground(Landroid/graphics/Canvas;)V
    .locals 4

    .line 239
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->onDrawForeground(Landroid/graphics/Canvas;)V

    .line 241
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mGradation:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getHeight()I

    move-result v2

    iget v3, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    div-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 244
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mGradation:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 247
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 248
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    const/high16 v2, 0x43340000    # 180.0f

    invoke-virtual {p1, v2, v1, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 249
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mGradation:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 250
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 3

    .line 124
    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onFinishInflate()V

    .line 125
    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mLayoutManager:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$SnapScrollingLayoutManager;

    .line 126
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 128
    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mSnapHelper:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$VerticalCenterSnapHelper;

    .line 130
    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mItemDecoration:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;

    .line 131
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;->setRowCount(I)V

    .line 132
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mItemDecoration:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 134
    new-instance v0, Landroidx/recyclerview/widget/DefaultItemAnimator;

    invoke-direct {v0}, Landroidx/recyclerview/widget/DefaultItemAnimator;-><init>()V

    const/4 v1, 0x0

    .line 135
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/DefaultItemAnimator;->setSupportsChangeAnimations(Z)V

    .line 136
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    .line 138
    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;-><init>(Landroid/content/Context;Landroid/view/View$OnClickListener;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    .line 151
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->setRowCount(I)V

    .line 152
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->isEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->setEnabled(Z)V

    .line 153
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 155
    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$2;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 1

    if-nez p1, :cond_0

    const/high16 v0, 0x40000

    .line 172
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setDescendantFocusability(I)V

    .line 174
    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 208
    invoke-super/range {p0 .. p5}, Landroidx/recyclerview/widget/RecyclerView;->onLayout(ZIIII)V

    .line 209
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->updateItemTextColor()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 199
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->onMeasure(II)V

    .line 200
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRequestScroll:Z

    if-eqz p1, :cond_0

    .line 201
    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->scrollTo(I)V

    const/4 p1, 0x0

    .line 202
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRequestScroll:Z

    :cond_0
    return-void
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .locals 1

    .line 179
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setPosition(I)V

    .line 180
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z

    move-result p0

    return p0
.end method

.method public onScrollStateChanged(I)V
    .locals 0

    .line 323
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->updateItemTextColor()V

    .line 324
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->invalidate()V

    return-void
.end method

.method public onScrolled(II)V
    .locals 3

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    return-void

    .line 259
    :cond_0
    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getVerticalCenterView(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 265
    :cond_1
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v0

    if-gez v0, :cond_2

    return-void

    :cond_2
    const/4 v1, 0x1

    if-lez v0, :cond_3

    .line 271
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->getItemCount()I

    move-result v2

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_3

    .line 273
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    const/16 v2, 0xa

    if-le p2, v2, :cond_3

    return-void

    .line 279
    :cond_3
    iget p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    sub-int/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-nez p2, :cond_4

    return-void

    :cond_4
    if-ne p2, v1, :cond_8

    .line 287
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getHeight()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    .line 288
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    rem-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_5

    .line 289
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr p2, v1

    .line 291
    :cond_5
    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getCenterYCoordinate(Landroid/view/View;)I

    move-result v1

    .line 292
    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    if-ge v2, v0, :cond_6

    if-lt p2, v1, :cond_7

    :cond_6
    if-le v2, v0, :cond_8

    if-le p2, v1, :cond_8

    :cond_7
    sub-int/2addr p2, v1

    .line 294
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    .line 295
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    if-le p2, p1, :cond_8

    return-void

    .line 302
    :cond_8
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mUpdateItemViewTask:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 303
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mUpdateItemViewTask:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;->-$$Nest$msetItemPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;I)V

    .line 304
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mUpdateItemViewTask:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$UpdateItemViewTask;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public requestItemFocus(I)V
    .locals 1

    if-ltz p1, :cond_1

    .line 548
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->getItemCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 551
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 553
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_1
    :goto_0
    return-void
.end method

.method public setEnabled(Z)V
    .locals 1

    .line 329
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->isEnabled()Z

    move-result v0

    if-ne p1, v0, :cond_0

    return-void

    .line 333
    :cond_0
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setEnabled(Z)V

    .line 336
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mCenterItemPosition:I

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->scrollTo(I)V

    xor-int/lit8 v0, p1, 0x1

    .line 338
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setLayoutFrozen(Z)V

    .line 339
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->updateItemTextColor()V

    .line 340
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/sonyericsson/album/video/common/DeviceProperty;->isTalkBackOn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 341
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->setEnabled(Z)V

    :cond_1
    if-eqz p1, :cond_2

    const/4 p1, 0x0

    goto :goto_0

    .line 343
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mDisableOverlayColor:Landroid/graphics/drawable/Drawable;

    :goto_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setItems(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;I)V"
        }
    .end annotation

    .line 424
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->setItems(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)V

    if-ltz p4, :cond_0

    .line 425
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->getItemCount()I

    move-result p1

    if-ge p4, p1, :cond_0

    const/4 p1, 0x0

    .line 426
    invoke-direct {p0, p4, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->updateCenterItemPosition(IZ)V

    .line 427
    invoke-direct {p0, p4}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->scrollTo(I)V

    :cond_0
    return-void
.end method

.method public setOnCenterClickListener(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mOnCenterClickListener:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;

    return-void
.end method

.method public setOnValueChangedListener(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;)V
    .locals 0

    .line 352
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mOnValueChangedListener:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;

    return-void
.end method

.method public setPosition(I)V
    .locals 1

    if-ltz p1, :cond_0

    .line 435
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->getItemCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 436
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->smoothScrollToPosition(I)V

    :cond_0
    return-void
.end method

.method public setRowCount(I)V
    .locals 1

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    .line 375
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    .line 376
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mItemDecoration:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OffsetItemDecoration;->setRowCount(I)V

    .line 377
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mAdapter:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->mRowCount:I

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->setRowCount(I)V

    return-void

    .line 372
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method
