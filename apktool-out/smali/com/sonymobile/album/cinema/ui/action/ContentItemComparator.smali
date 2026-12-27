.class Lcom/sonymobile/album/cinema/ui/action/ContentItemComparator;
.super Ljava/lang/Object;
.source "ContentItemComparator.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/sonymobile/album/cinema/ui/common/ContentItem;",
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
.method public compare(Lcom/sonymobile/album/cinema/ui/common/ContentItem;Lcom/sonymobile/album/cinema/ui/common/ContentItem;)I
    .locals 0

    .line 16
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->displayName:Ljava/lang/String;

    iget-object p1, p2, Lcom/sonymobile/album/cinema/ui/common/ContentItem;->displayName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 12
    check-cast p1, Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ContentItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/action/ContentItemComparator;->compare(Lcom/sonymobile/album/cinema/ui/common/ContentItem;Lcom/sonymobile/album/cinema/ui/common/ContentItem;)I

    move-result p0

    return p0
.end method
