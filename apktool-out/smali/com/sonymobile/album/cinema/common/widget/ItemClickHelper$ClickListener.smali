.class Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;
.super Ljava/lang/Object;
.source "ItemClickHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClickListener"
.end annotation


# instance fields
.field private mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;


# direct methods
.method public constructor <init>(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 164
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->-$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 165
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->-$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->-$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-interface {v0, v1, p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;->onItemClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z

    :cond_0
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 172
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->-$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->-$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->-$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-interface {v0, v1, p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;->onItemLongClick(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 178
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->-$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->-$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->this$0:Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;

    invoke-static {v1}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;->-$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$ClickListener;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    invoke-interface {v0, v1, p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$OnItemClickListener;->onItemTouch(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
