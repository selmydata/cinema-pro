.class Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;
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
        "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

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
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ">;"
        }
    .end annotation

    const/16 p2, 0x66

    if-ne p1, p2, :cond_0

    .line 220
    new-instance p1, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;

    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    const-string v0, ""

    invoke-direct {p1, p2, p0, v0}, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItemLoader;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    return-object p1

    .line 223
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public onLoadFinished(Landroidx/loader/content/Loader;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ">;",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ")V"
        }
    .end annotation

    .line 230
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$fputmScreenGrabItem(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    .line 232
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->-$$Nest$msyncAdapter(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;)V

    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 213
    check-cast p2, Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;->onLoadFinished(Landroidx/loader/content/Loader;Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    return-void
.end method

.method public onLoaderReset(Landroidx/loader/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;",
            ">;)V"
        }
    .end annotation

    .line 237
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;->setScreenGrabItem(Lcom/sonymobile/album/cinema/ui/common/ScreenGrabItem;)V

    return-void
.end method
