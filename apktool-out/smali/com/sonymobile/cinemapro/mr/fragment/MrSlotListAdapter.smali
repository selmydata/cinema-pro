.class public final Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "MrSlotListAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$Companion;,
        Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$DividerGridItemDecoration;,
        Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$SlotItemViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMrSlotListAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MrSlotListAdapter.kt\ncom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,144:1\n1#2:145\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u0000 \u00182\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0003\u0018\u0019\u001aB/\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0012\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t\u00a2\u0006\u0002\u0010\u000cJ\u0008\u0010\u000f\u001a\u00020\u0010H\u0016J\u0018\u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u00022\u0006\u0010\u0013\u001a\u00020\u0010H\u0016J\u0018\u0010\u0014\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0010H\u0016R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u001a\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "context",
        "Landroid/content/Context;",
        "slotItemList",
        "",
        "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
        "onSlotItemClicked",
        "Lkotlin/Function1;",
        "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
        "",
        "(Landroid/content/Context;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V",
        "getContext",
        "()Landroid/content/Context;",
        "getItemCount",
        "",
        "onBindViewHolder",
        "holder",
        "position",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "Companion",
        "DividerGridItemDecoration",
        "SlotItemViewHolder",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$Companion;

.field public static final SLOT_LIST_COLUMN_CONT:I = 0x3


# instance fields
.field private final context:Landroid/content/Context;

.field private final onSlotItemClicked:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final slotItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$7TucJaonhuJ-yodBNYZGb-1S3VA(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;ILandroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->onBindViewHolder$lambda$1(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;ILandroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "slotItemList"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSlotItemClicked"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->context:Landroid/content/Context;

    .line 25
    iput-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->slotItemList:Ljava/util/List;

    .line 26
    iput-object p3, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->onSlotItemClicked:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;ILandroid/view/View;)V
    .locals 0

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    iget-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->slotItemList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;->getSlotItem()Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->onSlotItemClicked:Lkotlin/jvm/functions/Function1;

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getItemCount()I
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->slotItemList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    .line 44
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    new-instance v1, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    check-cast p1, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$SlotItemViewHolder;

    .line 49
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->slotItemList:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$SlotItemViewHolder;->bindData(Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;)V

    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 1

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;->context:Landroid/content/Context;

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const p2, 0x7f0c0060

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 37
    new-instance p1, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$SlotItemViewHolder;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$SlotItemViewHolder;-><init>(Landroid/view/View;)V

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method
