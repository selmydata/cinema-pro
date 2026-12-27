.class public Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;
.super Ljava/lang/Object;
.source "ItemChoiceHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper$ChoiceMode;
    }
.end annotation


# static fields
.field public static final CHOICE_MODE_MULTIPLE:I = 0x2

.field public static final CHOICE_MODE_NONE:I = 0x0

.field public static final CHOICE_MODE_SINGLE:I = 0x1

.field public static final INVALID_POSITION:I = -0x1


# instance fields
.field private mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field private mCheckStates:Landroid/util/SparseIntArray;

.field private mChoiceMode:I

.field private final mExcludeItemViewTypeSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    .line 44
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    .line 46
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mExcludeItemViewTypeSet:Ljava/util/Set;

    return-void
.end method

.method private notifyItemChanged(Ljava/lang/Integer;)V
    .locals 0

    .line 187
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    if-eqz p0, :cond_0

    .line 188
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addExcludeItemViewType(I)V
    .locals 1

    .line 198
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    if-nez v0, :cond_0

    .line 202
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mExcludeItemViewTypeSet:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    .line 199
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Can not this operation while choice mode"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public allChoices(IZ)V
    .locals 4

    .line 129
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, -0x1

    if-eqz p2, :cond_2

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_5

    .line 132
    iget-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mExcludeItemViewTypeSet:Ljava/util/Set;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v2, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_1

    .line 136
    :cond_0
    iget-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p2, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p2

    if-ne p2, v1, :cond_1

    .line 138
    iget-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    invoke-virtual {p2, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 139
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_2
    if-ge p2, p1, :cond_5

    .line 144
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mExcludeItemViewTypeSet:Ljava/util/Set;

    iget-object v3, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v3, p2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_3

    .line 148
    :cond_3
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p2, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    if-ne v2, v1, :cond_4

    .line 150
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    invoke-virtual {v2, p2, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 151
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 155
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    .line 156
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->notifyItemChanged(Ljava/lang/Integer;)V

    goto :goto_4

    :cond_6
    return-void
.end method

.method public attachToAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    return-void
.end method

.method public clearChoices()V
    .locals 4

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 119
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 120
    iget-object v3, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 122
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    .line 123
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 124
    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->notifyItemChanged(Ljava/lang/Integer;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public clearExcludeItemViewType()V
    .locals 1

    .line 214
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    if-nez v0, :cond_0

    .line 218
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mExcludeItemViewTypeSet:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void

    .line 215
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Can not this operation while choice mode"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public detachFromAdapter()V
    .locals 1

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    return-void
.end method

.method public getCheckedItemCount()I
    .locals 0

    .line 165
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    return p0
.end method

.method public getCheckedItemOrder(I)I
    .locals 3

    .line 176
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    const/4 v1, 0x2

    const/4 v2, -0x1

    if-ne v0, v1, :cond_0

    .line 177
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result p0

    return p0

    :cond_0
    return v2
.end method

.method public getCheckedItemPosition()I
    .locals 2

    .line 169
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    if-ne v0, v1, :cond_0

    .line 170
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result p0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public getCheckedItems()Landroid/util/SparseIntArray;
    .locals 0

    .line 183
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clone()Landroid/util/SparseIntArray;

    move-result-object p0

    return-object p0
.end method

.method public getChoiceMode()I
    .locals 0

    .line 78
    iget p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    return p0
.end method

.method public isItemChecked(I)Z
    .locals 1

    .line 161
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result p0

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public removeExcludeItemViewType(I)V
    .locals 1

    .line 206
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    if-nez v0, :cond_0

    .line 210
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mExcludeItemViewTypeSet:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void

    .line 207
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Can not this operation while choice mode"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setChoiceMode(I)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setChoiceMode(ILandroid/util/SparseIntArray;)V

    return-void
.end method

.method public setChoiceMode(ILandroid/util/SparseIntArray;)V
    .locals 1

    .line 61
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    if-ne p1, v0, :cond_0

    return-void

    .line 64
    :cond_0
    iput p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    .line 65
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    if-nez p1, :cond_1

    .line 66
    invoke-virtual {p2}, Landroid/util/SparseIntArray;->size()I

    move-result p2

    if-lez p2, :cond_1

    .line 67
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->clearChoices()V

    goto :goto_0

    :cond_1
    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    .line 68
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p1

    if-le p1, p2, :cond_2

    .line 69
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->clearChoices()V

    .line 72
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

    if-eqz p0, :cond_3

    const/4 p1, 0x0

    .line 73
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemRangeChanged(II)V

    :cond_3
    return-void
.end method

.method public setItemChecked(IZ)V
    .locals 4

    .line 87
    iget v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    if-nez v0, :cond_0

    return-void

    .line 91
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->isItemChecked(I)Z

    move-result v0

    if-ne v0, p2, :cond_1

    return-void

    :cond_1
    if-eqz p2, :cond_3

    .line 96
    iget p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mChoiceMode:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_2

    .line 97
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->clearChoices()V

    .line 99
    :cond_2
    iget-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p2}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 100
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->notifyItemChanged(Ljava/lang/Integer;)V

    return-void

    .line 104
    :cond_3
    iget-object p2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p2

    .line 105
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 106
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->notifyItemChanged(Ljava/lang/Integer;)V

    .line 107
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_5

    .line 108
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    if-le v1, p2, :cond_4

    .line 110
    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    .line 111
    iget-object v3, p0, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->mCheckStates:Landroid/util/SparseIntArray;

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v3, v2, v1}, Landroid/util/SparseIntArray;->put(II)V

    .line 112
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->notifyItemChanged(Ljava/lang/Integer;)V

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public toggleItemChecked(I)V
    .locals 1

    .line 82
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->isItemChecked(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/album/cinema/common/widget/ItemChoiceHelper;->setItemChecked(IZ)V

    return-void
.end method
