.class final Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$onCreateView$slotListAdapter$1;
.super Lkotlin/jvm/internal/Lambda;
.source "MrSlotListFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "item",
        "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$onCreateView$slotListAdapter$1;->this$0:Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    check-cast p1, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$onCreateView$slotListAdapter$1;->invoke(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)V
    .locals 1

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$onCreateView$slotListAdapter$1;->this$0:Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->access$getMrUserOperationListener$p(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;)Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;->onSlotItemSelected(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)V

    :cond_0
    return-void
.end method
