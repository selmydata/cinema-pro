.class Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemAdapterCallback;
.super Ljava/lang/Object;
.source "ScreenGrabItemAdapterCallback.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback<",
        "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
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
.method public areContentsTheSame(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Z
    .locals 4

    .line 16
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->getContentKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->getContentKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    iget-wide v0, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->dateModified:J

    iget-wide v2, p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->dateModified:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_0

    iget-boolean p0, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->flagged:Z

    iget-boolean p1, p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->flagged:Z

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public bridge synthetic areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 12
    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemAdapterCallback;->areContentsTheSame(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Z

    move-result p0

    return p0
.end method

.method public areItemsTheSame(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Z
    .locals 0

    .line 23
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->getContentKey()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->getContentKey()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public bridge synthetic areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 12
    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemAdapterCallback;->areItemsTheSame(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)Z

    move-result p0

    return p0
.end method

.method public compare(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)I
    .locals 4

    .line 29
    iget-wide v0, p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->dateTaken:J

    iget-wide v2, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->dateTaken:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 30
    :cond_0
    iget-wide v0, p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->id:J

    iget-wide p0, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->id:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    :goto_0
    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 12
    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemAdapterCallback;->compare(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;)I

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
