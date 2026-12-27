.class Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;
.super Ljava/lang/Object;
.source "ClipItemCallback.java"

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


# direct methods
.method constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public areContentsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 0

    .line 16
    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;->isSameContentOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 12
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;->areContentsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public areItemsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z
    .locals 0

    .line 21
    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;->isSameItemOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 12
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;->areItemsTheSame(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    return p0
.end method

.method public compare(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I
    .locals 0

    .line 26
    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;->isSameTypeOf(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 27
    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;->compareTo(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 28
    :cond_0
    instance-of p0, p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    if-eqz p0, :cond_1

    const/4 p0, -0x1

    return p0

    .line 30
    :cond_1
    instance-of p0, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    .line 33
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 12
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ComparableItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCallback;->compare(Lcom/sonymobile/album/cinema/ui/common/ComparableItem;Lcom/sonymobile/album/cinema/ui/common/ComparableItem;)I

    move-result p0

    return p0
.end method

.method public onChange(II)V
    .locals 0

    return-void
.end method

.method public onInsert(II)V
    .locals 0

    return-void
.end method

.method public onMove(II)V
    .locals 0

    return-void
.end method

.method public onRemove(II)V
    .locals 0

    return-void
.end method
