.class Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;
.super Ljava/lang/Object;
.source "CinemaGridFragment.java"

# interfaces
.implements Landroidx/loader/app/LoaderManager$LoaderCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateLoader(ILandroid/os/Bundle;)Landroidx/loader/content/Loader;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroidx/loader/content/Loader<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
            ">;>;"
        }
    .end annotation

    const/16 p2, 0x65

    if-ne p1, p2, :cond_0

    .line 187
    new-instance p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    const-string v0, ""

    invoke-direct {p1, p2, p0, v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemLoader;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    return-object p1

    .line 190
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 180
    check-cast p2, Ljava/util/Map;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;->onLoadFinished(Landroidx/loader/content/Loader;Ljava/util/Map;)V

    return-void
.end method

.method public onLoadFinished(Landroidx/loader/content/Loader;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
            ">;)V"
        }
    .end annotation

    .line 198
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fputmCinemaItems(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Ljava/util/Map;)V

    .line 200
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->get(Ljava/lang/Object;)Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventManager;->onContentShown(Ljava/lang/Integer;)V

    .line 202
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$msyncAdapter(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    return-void
.end method

.method public onLoaderReset(Landroidx/loader/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItem;",
            ">;>;)V"
        }
    .end annotation

    .line 208
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->clear()V

    return-void
.end method
