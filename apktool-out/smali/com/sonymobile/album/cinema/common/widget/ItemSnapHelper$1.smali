.class Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$1;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "ItemSnapHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 1

    .line 67
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 68
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 70
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->-$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-static {p0, v0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->-$$Nest$mnotifySnapItemChanged(Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    :cond_0
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    .line 57
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V

    .line 58
    iget-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 60
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->-$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p3

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result p1

    invoke-static {p0, p3, p2, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->-$$Nest$mnotifySnapItemChanged(Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    :cond_0
    return-void
.end method
