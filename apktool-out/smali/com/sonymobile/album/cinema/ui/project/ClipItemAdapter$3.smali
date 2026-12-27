.class Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$3;
.super Ljava/lang/Object;
.source "ClipItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->getCaptureRateLoaderCallbacks()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
        "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;)V
    .locals 0

    .line 344
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCanceled()V
    .locals 0

    return-void
.end method

.method public onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V
    .locals 3

    .line 347
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->-$$Nest$fgetmCacheManager(Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object p1

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getCaptureRateCacheKey()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;

    iget-object v2, p2, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->captureRate:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->put(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;)V

    .line 349
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getContentKey()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$3;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;

    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->indexOfValue(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;->notifyItemChanged(I)V

    return-void
.end method

.method public bridge synthetic onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .locals 0

    .line 344
    check-cast p2, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$3;->onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V

    return-void
.end method
