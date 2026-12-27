.class Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$2;
.super Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;
.source "BaseGridFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 0

    .line 280
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility()V

    return-void
.end method

.method public onItemRangeChanged(IILjava/lang/Object;)V
    .locals 0

    .line 286
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility()V

    return-void
.end method

.method public onItemRangeInserted(II)V
    .locals 0

    .line 291
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility()V

    return-void
.end method

.method public onItemRangeMoved(III)V
    .locals 0

    .line 301
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility()V

    return-void
.end method

.method public onItemRangeRemoved(II)V
    .locals 0

    .line 296
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->setEmptyViewVisibility()V

    return-void
.end method
