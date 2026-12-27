.class Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;
.super Landroidx/recyclerview/widget/SortedListAdapterCallback;
.source "SortedMapAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Wrapper"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<I:",
        "Ljava/lang/Object;",
        ">",
        "Landroidx/recyclerview/widget/SortedListAdapterCallback<",
        "TI;>;"
    }
.end annotation


# instance fields
.field private mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
            "-TI;>;"
        }
    .end annotation
.end field

.field private mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;)Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    return-object p0
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    .locals 0

    .line 340
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/SortedListAdapterCallback;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 337
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mListeners:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)V
    .locals 1

    .line 348
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->hasListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 349
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TI;)Z"
        }
    .end annotation

    .line 363
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TI;)Z"
        }
    .end annotation

    .line 368
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TI;)I"
        }
    .end annotation

    .line 373
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    :goto_0
    return p0
.end method

.method public hasListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)Z
    .locals 0

    .line 354
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public onChanged(II)V
    .locals 1

    .line 421
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    if-eqz v0, :cond_0

    .line 422
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->onChange(II)V

    .line 425
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/SortedListAdapterCallback;->onChanged(II)V

    .line 427
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;

    .line 428
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;->onChanged(II)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onInserted(II)V
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    if-eqz v0, :cond_0

    .line 380
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->onInsert(II)V

    .line 383
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/SortedListAdapterCallback;->onInserted(II)V

    .line 385
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;

    .line 386
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;->onInserted(II)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onMoved(II)V
    .locals 1

    .line 407
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    if-eqz v0, :cond_0

    .line 408
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->onMove(II)V

    .line 411
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/SortedListAdapterCallback;->onMoved(II)V

    .line 413
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;

    .line 414
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;->onMoved(II)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onRemoved(II)V
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    if-eqz v0, :cond_0

    .line 394
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->onRemove(II)V

    .line 397
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/SortedListAdapterCallback;->onRemoved(II)V

    .line 399
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;

    .line 400
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;->onRemoved(II)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public removeListener(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Listener;)V
    .locals 0

    .line 358
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
            "-TI;>;)V"
        }
    .end annotation

    .line 344
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    return-void
.end method
