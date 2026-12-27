.class Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$1;
.super Ljava/lang/Object;
.source "SortedMapAdapter.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->entryList(Ljava/util/Map;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "TV;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;)V
    .locals 0

    .line 295
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;TV;)I"
        }
    .end annotation

    .line 300
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->-$$Nest$fgetmWrapper(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;)Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->-$$Nest$fgetmCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;)Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$1;->this$0:Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->-$$Nest$fgetmWrapper(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;)Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;->-$$Nest$fgetmCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Wrapper;)Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    :goto_0
    return p0
.end method
