.class Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity$1;
.super Ljava/lang/Object;
.source "CinemaListActivity.java"

# interfaces
.implements Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0

    return-void
.end method

.method public onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 1

    .line 59
    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout$Tab;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->access$002(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 60
    invoke-static {}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->access$100()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, v0, :cond_0

    .line 61
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->needRequestStorageAccessPermission()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 62
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->startStorageAccessPermissionActivity()V

    .line 65
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;

    invoke-static {}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->access$200()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->-$$Nest$msetStorageType(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 66
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->-$$Nest$mreloadListItems(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;)V

    return-void
.end method

.method public onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0

    return-void
.end method
