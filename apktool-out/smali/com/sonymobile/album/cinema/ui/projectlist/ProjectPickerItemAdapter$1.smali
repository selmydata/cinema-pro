.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;
.super Ljava/lang/Object;
.source "ProjectPickerItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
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
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

.field final synthetic val$item:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;->val$item:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCanceled()V
    .locals 0

    return-void
.end method

.method public onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/ui/common/Thumbnail;)V
    .locals 2

    .line 182
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->-$$Nest$fgetmCacheManager(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;->val$item:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->-$$Nest$mgetThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->put(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;)V

    .line 183
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;->val$item:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItem;

    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->indexOfValue(Ljava/lang/Object;)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;->notifyItemChanged(I)V

    return-void
.end method

.method public bridge synthetic onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .locals 0

    .line 178
    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$1;->onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/ui/common/Thumbnail;)V

    return-void
.end method
