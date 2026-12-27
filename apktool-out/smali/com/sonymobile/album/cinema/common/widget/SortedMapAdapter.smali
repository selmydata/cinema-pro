.class public abstract Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SortedMapAdapter.java"

# interfaces
.implements Ljava/util/Map;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;,
        Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;,
        Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;,
        Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$EntryComparator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        "VH:",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "TVH;>;",
        "Ljava/util/Map<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field private final mList:Landroidx/recyclerview/widget/SortedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/recyclerview/widget/SortedList<",
            "TV;>;"
        }
    .end annotation
.end field

.field private final mMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private final mWrapper:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper<",
            "TV;>;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmWrapper(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;)Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mWrapper:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TV;>;)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 70
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mWrapper:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;

    .line 71
    new-instance v1, Landroidx/recyclerview/widget/SortedList;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Class;

    invoke-direct {v1, p1, v0}, Landroidx/recyclerview/widget/SortedList;-><init>(Ljava/lang/Class;Landroidx/recyclerview/widget/SortedList$Callback;)V

    iput-object v1, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    .line 72
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    return-void
.end method

.method private static entryList(Ljava/util/Map;Ljava/util/Comparator;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Map<",
            "TK;TV;>;",
            "Ljava/util/Comparator<",
            "-TV;>;)",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 308
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 310
    new-instance p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$EntryComparator;

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$EntryComparator;-><init>(Ljava/util/Comparator;)V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method


# virtual methods
.method public addListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)V
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mWrapper:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->addListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)V

    return-void
.end method

.method public clear()V
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 129
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/SortedList;->clear()V

    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .locals 0

    .line 141
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method protected entryList(Ljava/util/Map;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)",
            "Ljava/util/List<",
            "+",
            "Ljava/util/Map$Entry<",
            "+TK;+TV;>;>;"
        }
    .end annotation

    .line 295
    new-instance v0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$1;-><init>(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;)V

    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->entryList(Ljava/util/Map;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public entrySet()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    .line 229
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TV;"
        }
    .end annotation

    .line 162
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/SortedList;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 157
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .locals 0

    .line 122
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getItemCount()I
    .locals 0

    .line 96
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->size()I

    move-result p0

    return p0
.end method

.method public getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method public hasListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)Z
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mWrapper:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->hasListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)Z

    move-result p0

    return p0
.end method

.method public indexOfKey(Ljava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)I"
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->indexOfValue(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public indexOfValue(Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)I"
        }
    .end annotation

    .line 151
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/SortedList;->indexOf(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isEmpty()Z
    .locals 0

    .line 221
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public keySet()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation

    .line 236
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 102
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 104
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const/4 v0, 0x0

    .line 110
    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 112
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    .line 168
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    .line 172
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/SortedList;->add(Ljava/lang/Object;)I

    goto :goto_0

    :cond_0
    if-eq p1, p2, :cond_1

    .line 175
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/SortedList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p0, v0, p2}, Landroidx/recyclerview/widget/SortedList;->updateItemAt(ILjava/lang/Object;)V

    :cond_1
    :goto_0
    return-object p1
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    .line 184
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/SortedList;->beginBatchedUpdates()V

    .line 190
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->entryList(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 192
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 196
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/SortedList;->endBatchedUpdates()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/SortedList;->endBatchedUpdates()V

    .line 197
    throw p1
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .line 203
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 206
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/SortedList;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-object p1
.end method

.method public removeListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)V
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mWrapper:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->removeListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)V

    return-void
.end method

.method public setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
            "-TV;>;)V"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/SortedList;->clear()V

    .line 77
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mWrapper:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;

    invoke-virtual {v0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    .line 78
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/recyclerview/widget/SortedList;->addAll(Ljava/util/Collection;)V

    return-void
.end method

.method public size()I
    .locals 0

    .line 215
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public syncTo(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    .line 248
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 250
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, p1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 252
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 253
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->putAll(Ljava/util/Map;)V

    return-void

    .line 257
    :cond_0
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 258
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->clear()V

    return-void

    .line 262
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/SortedList;->beginBatchedUpdates()V

    .line 266
    :try_start_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->entryList(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 268
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    .line 269
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 273
    invoke-virtual {p0, v1, v2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 277
    :cond_2
    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 281
    :cond_3
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->entryList(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 283
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 288
    :cond_4
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/SortedList;->endBatchedUpdates()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mList:Landroidx/recyclerview/widget/SortedList;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/SortedList;->endBatchedUpdates()V

    .line 289
    throw p1
.end method

.method public values()Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    .line 243
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->mMap:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method
