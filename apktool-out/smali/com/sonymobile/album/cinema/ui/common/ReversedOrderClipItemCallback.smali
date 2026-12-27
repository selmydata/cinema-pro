.class public Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;
.super Ljava/lang/Object;
.source "ReversedOrderClipItemCallback.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
        "Lcom/sonymobile/album/cinema/ui/common/ComparableItem;",
        ">;"
    }
.end annotation


# instance fields
.field private mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
            "Lcom/sonymobile/album/cinema/ui/common/ComparableItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
            "Lcom/sonymobile/album/cinema/ui/common/ComparableItem;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    return-void
.end method


# virtual methods
.method public areContentsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 13
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->areContentsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public areItemsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 13
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->areItemsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public compare(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I
    .locals 1

    .line 33
    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;->isSameTypeOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    mul-int/lit8 p0, p0, -0x1

    return p0

    .line 36
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 13
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->compare(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I

    move-result p0

    return p0
.end method

.method public onChange(II)V
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->onChange(II)V

    return-void
.end method

.method public onInsert(II)V
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->onInsert(II)V

    return-void
.end method

.method public onMove(II)V
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->onMove(II)V

    return-void
.end method

.method public onRemove(II)V
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ReversedOrderClipItemCallback;->mCallback:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->onRemove(II)V

    return-void
.end method
