.class public Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;
.super Ljava/lang/Object;
.source "ItemClickHelper.java"

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;,
        Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;,
        Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;,
        Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$SimpleOnItemClickListener;
    }
.end annotation


# instance fields
.field private mListener:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method static bridge synthetic -$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->mListener:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method public constructor <init>(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;)V
    .locals 0

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 188
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->mListener:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    return-void
.end method


# virtual methods
.method public attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 222
    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/RecyclerView;->addOnChildAttachStateChangeListener(Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;)V

    return-void
.end method

.method public detachFromRecyclerView()V
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView;->removeOnChildAttachStateChangeListener(Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;)V

    const/4 v0, 0x0

    .line 228
    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public onChildViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    .line 203
    instance-of v0, p1, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;

    if-eqz v0, :cond_0

    .line 204
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;-><init>(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 205
    check-cast p1, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;

    invoke-interface {p1, v0, v0, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;->onBindListener(Landroid/view/View$OnTouchListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V

    :cond_0
    return-void
.end method

.method public onChildViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p0

    .line 214
    instance-of p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;

    if-eqz p1, :cond_0

    .line 215
    check-cast p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;->onUnbindListener()V

    :cond_0
    return-void
.end method

.method public setListener(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->mListener:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    return-void
.end method
