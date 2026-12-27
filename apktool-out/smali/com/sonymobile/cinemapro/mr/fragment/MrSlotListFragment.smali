.class public final Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;
.super Landroidx/fragment/app/Fragment;
.source "MrSlotListFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016J&\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016J\u0008\u0010\u0012\u001a\u00020\tH\u0016J\u0008\u0010\u0013\u001a\u00020\tH\u0016J\u0010\u0010\u0014\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\u000bH\u0016R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;",
        "Landroidx/fragment/app/Fragment;",
        "()V",
        "mrUserOperationListener",
        "Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;",
        "slotItemList",
        "Ljava/util/ArrayList;",
        "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
        "onActivityCreated",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "onPause",
        "onResume",
        "onSaveInstanceState",
        "outState",
        "Companion",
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
.field public static final Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$Companion;

.field private static final STATE_KEY_SLOT_LIST_ITEMS:Ljava/lang/String; = "state_key_slot_list_items"


# instance fields
.field private mrUserOperationListener:Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

.field private slotItemList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$-DbiCBPKFl40cYvzKxTG3I2XtMA(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;)V
    .locals 0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->onActivityCreated$lambda$4(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iMYAAzKL9WKjKcrPnJkWfIQ13Gw(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->onCreateView$lambda$1(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method public static final synthetic access$getMrUserOperationListener$p(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;)Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->mrUserOperationListener:Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    return-object p0
.end method

.method public static final newInstance(Ljava/util/List;)Landroidx/fragment/app/Fragment;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
            ">;)",
            "Landroidx/fragment/app/Fragment;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->Companion:Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$Companion;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$Companion;->newInstance(Ljava/util/List;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    return-object p0
.end method

.method private static final onActivityCreated$lambda$4(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 74
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const v0, 0x7f09008a

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 75
    invoke-virtual {p0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/high16 v0, 0x43340000    # 180.0f

    .line 76
    invoke-virtual {p0, v0}, Landroid/view/View;->setRotation(F)V

    :cond_0
    return-void
.end method

.method private static final onCreateView$lambda$1(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->onBackPressed()V

    :cond_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 70
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 72
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$$ExternalSyntheticLambda0;-><init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const-string v0, "inflater"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0c005f

    const/4 v1, 0x0

    .line 34
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 36
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, p2

    :goto_0
    if-eqz p3, :cond_1

    .line 38
    const-string p2, "state_key_slot_list_items"

    const-class v0, Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;

    .line 37
    invoke-virtual {p3, p2, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->slotItemList:Ljava/util/ArrayList;

    .line 41
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-string p3, "null cannot be cast to non-null type com.sonymobile.cinemapro.MrBaseActivity"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/sonymobile/cinemapro/MrBaseActivity;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/MrBaseActivity;->isSaveSettings()Z

    move-result p2

    if-eqz p2, :cond_2

    const p2, 0x7f1001a3

    .line 42
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    const p2, 0x7f10018e

    .line 44
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 41
    :goto_1
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const p3, 0x7f09011e

    .line 46
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f09008a

    .line 48
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$$ExternalSyntheticLambda1;-><init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 52
    new-instance p2, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->slotItemList:Ljava/util/ArrayList;

    if-nez v0, :cond_3

    const-string v0, "slotItemList"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_3
    check-cast v0, Ljava/util/List;

    new-instance v1, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$onCreateView$slotListAdapter$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$onCreateView$slotListAdapter$1;-><init>(Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-direct {p2, p3, v0, v1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Lkotlin/jvm/functions/Function1;)V

    const p0, 0x7f0901ea

    .line 55
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;

    .line 56
    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 57
    new-instance p2, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$DividerGridItemDecoration;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string v0, "getContext(...)"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p3}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListAdapter$DividerGridItemDecoration;-><init>(Landroid/content/Context;)V

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    .line 59
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 58
    new-instance p3, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$onCreateView$3$1;

    invoke-direct {p3, p2}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment$onCreateView$3$1;-><init>(Landroid/content/Context;)V

    check-cast p3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    return-object p1
.end method

.method public onPause()V
    .locals 1

    .line 91
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    const/4 v0, 0x0

    .line 92
    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->mrUserOperationListener:Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 83
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 84
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 85
    instance-of v1, v0, Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    if-eqz v1, :cond_0

    .line 86
    check-cast v0, Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->mrUserOperationListener:Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;

    :cond_0
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "outState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 98
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->slotItemList:Ljava/util/ArrayList;

    if-nez p0, :cond_0

    const-string p0, "slotItemList"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 97
    :cond_0
    const-string v0, "state_key_slot_list_items"

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method
