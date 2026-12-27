.class Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;
.super Ljava/lang/Object;
.source "ProjectFragment.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCaptureRateLoaderCallbacks()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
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
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    .line 967
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCanceled()V
    .locals 1

    .line 985
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmCaptureRateLoader(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->pause()V

    .line 986
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->access$200(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 987
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mshowCombineDifferentFpsDialog(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 988
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mfinishActionMode(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    return-void
.end method

.method public onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V
    .locals 3

    .line 970
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getCacheManager()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object p1

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getCaptureRateCacheKey()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;

    iget-object v2, p2, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->captureRate:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->put(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;)V

    .line 972
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmClipItems(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getContentKey()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 973
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmRemainingLoadClipItems(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->getContentKey()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 974
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmRemainingLoadClipItems(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmActionMode(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Landroidx/appcompat/view/ActionMode;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 977
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$msyncAdapter(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 978
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mcheckAndStartCombine(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .locals 0

    .line 967
    check-cast p2, Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$7;->onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V

    return-void
.end method
