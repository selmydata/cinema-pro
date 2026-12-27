.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;
.super Ljava/lang/Object;
.source "ProjectListItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->getLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;I)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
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
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

.field final synthetic val$item:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 177
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;->val$item:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    iput p3, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;->val$position:I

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

    .line 181
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->-$$Nest$fgetmCacheManager(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;->val$item:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->-$$Nest$mgetThumbnailCacheKey(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItem;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->put(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;)V

    .line 182
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;->val$position:I

    invoke-virtual {p1, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter;->notifyItemChanged(I)V

    return-void
.end method

.method public bridge synthetic onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .locals 0

    .line 177
    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListItemAdapter$1;->onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/ui/common/Thumbnail;)V

    return-void
.end method
