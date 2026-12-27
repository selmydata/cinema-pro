.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity$1;
.super Ljava/lang/Object;
.source "ProjectPickerActivity.java"

# interfaces
.implements Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;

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

    .line 74
    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout$Tab;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->access$002(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 75
    invoke-static {}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->access$100()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p1, v0, :cond_0

    .line 76
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->needRequestStorageAccessPermission()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 77
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->startStorageAccessPermissionActivity()V

    .line 80
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;

    invoke-static {}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->access$200()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->-$$Nest$msetStorageType(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 81
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->-$$Nest$mreloadListItems(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;)V

    return-void
.end method

.method public onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .locals 0

    return-void
.end method
