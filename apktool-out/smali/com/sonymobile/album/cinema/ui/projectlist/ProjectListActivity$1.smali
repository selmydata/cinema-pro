.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity$1;
.super Ljava/lang/Object;
.source "ProjectListActivity.java"

# interfaces
.implements Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;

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

    .line 57
    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout$Tab;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;->access$002(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 58
    invoke-static {}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;->access$100()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, v0, :cond_0

    .line 59
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;->needRequestStorageAccessPermission()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 60
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;->startStorageAccessPermissionActivity()V

    .line 63
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;

    invoke-static {}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;->access$200()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;->-$$Nest$msetStorageType(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 64
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;->-$$Nest$mreloadListItems(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;)V

    return-void
.end method

.method public onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0

    return-void
.end method
