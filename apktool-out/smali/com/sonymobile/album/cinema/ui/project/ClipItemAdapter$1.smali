.class Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;
.super Ljava/lang/Object;
.source "ClipItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/project/ClipItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
        "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

.field final synthetic val$item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 310
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;->val$item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCanceled()V
    .locals 0

    return-void
.end method

.method public onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/ui/common/Thumbnail;)V
    .locals 1

    .line 314
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->-$$Nest$fgetmCacheManager(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;->val$item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getContentKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->put(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;)V

    .line 315
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;->val$item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->indexOfValue(Ljava/lang/Object;)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->notifyItemChanged(I)V

    return-void
.end method

.method public bridge synthetic onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .locals 0

    .line 310
    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$1;->onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/ui/common/Thumbnail;)V

    return-void
.end method
