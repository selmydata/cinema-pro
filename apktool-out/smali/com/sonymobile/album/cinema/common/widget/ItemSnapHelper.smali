.class public Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;
.super Ljava/lang/Object;
.source "ItemSnapHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;,
        Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$ScrollState;
    }
.end annotation


# instance fields
.field private mListener:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;

.field private mOnScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private final mSnapHelper:Landroidx/recyclerview/widget/SnapHelper;


# direct methods
.method static bridge synthetic -$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifySnapItemChanged(Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->notifySnapItemChanged(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/SnapHelper;Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$1;-><init>(Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mOnScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    .line 49
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mSnapHelper:Landroidx/recyclerview/widget/SnapHelper;

    .line 50
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mListener:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;

    return-void
.end method

.method private notifySnapItemChanged(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mListener:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;

    if-eqz p0, :cond_0

    .line 137
    invoke-interface {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;->onSnapItemChanged(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 90
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 91
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mSnapHelper:Landroidx/recyclerview/widget/SnapHelper;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/SnapHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 92
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mOnScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method public detachFromRecyclerView()V
    .locals 2

    .line 99
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    .line 100
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mOnScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 102
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mSnapHelper:Landroidx/recyclerview/widget/SnapHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/SnapHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 103
    iput-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 3

    .line 113
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 116
    :cond_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 120
    :cond_1
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mSnapHelper:Landroidx/recyclerview/widget/SnapHelper;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/SnapHelper;->findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    .line 124
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    if-nez p0, :cond_3

    return-object v1

    .line 128
    :cond_3
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_4

    return-object v1

    :cond_4
    return-object p0
.end method

.method public setListener(Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->mListener:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$OnSnapItemChangedListener;

    return-void
.end method
