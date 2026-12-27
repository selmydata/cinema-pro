.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;
.super Ljava/lang/Object;
.source "ScreenGrabPagerFragment.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;II)V
    .locals 0

    .line 222
    sget-object p2, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->FINISHED:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    if-ne p1, p2, :cond_0

    .line 223
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$fgetmItemSnapHelper(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/widget/ItemSnapHelper;->getSnapItemViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 225
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    .line 233
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-static {p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$minitRecyclerView(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;Landroidx/recyclerview/widget/RecyclerView;)V

    .line 234
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-static {p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$fgetmRecyclerView(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 235
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$fgetmRotateActionTask(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 236
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$fgetmRotateActionTask(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;)Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;->unregisterProgressObserver()V

    .line 237
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment$4;->this$0:Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->-$$Nest$fputmRotateActionTask(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;Lcom/sonymobile/album/cinema/ui/action/RotateActionTask;)V

    :cond_0
    return-void
.end method
