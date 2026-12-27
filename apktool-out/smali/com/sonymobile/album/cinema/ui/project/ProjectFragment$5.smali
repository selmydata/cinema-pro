.class Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;
.super Ljava/lang/Object;
.source "ProjectFragment.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

.field final synthetic val$newName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 530
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->val$newName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed()V
    .locals 2

    .line 533
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fputmIsRenaming(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Z)V

    .line 534
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->access$000(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 535
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mstopActionTaskObserver(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 536
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->release()V

    return-void
.end method

.method public onFinished()V
    .locals 4

    .line 541
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->val$newName:Ljava/lang/String;

    .line 542
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 543
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    .line 544
    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 549
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProjectName(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    .line 550
    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getLastProjectName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 549
    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 551
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    .line 552
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->val$newName:Ljava/lang/String;

    .line 551
    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->setLastProjectName(Landroid/content/Context;Ljava/lang/String;)V

    .line 555
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fputmIsRenaming(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Z)V

    .line 556
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->val$newName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fputmProjectName(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Ljava/lang/String;)V

    .line 557
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mupdateTitle(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 558
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mupdateProjectInfo(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 560
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmScreenGrabItemLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    move-result-object v2

    const/16 v3, 0x66

    .line 561
    invoke-virtual {v0, v3, v1, v2}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 563
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getLoaderManager()Landroidx/loader/app/LoaderManager;

    move-result-object v0

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v2}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmClipItemLoaderCallbacks(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Landroidx/loader/app/LoaderManager$LoaderCallbacks;

    move-result-object v2

    const/16 v3, 0x65

    .line 564
    invoke-virtual {v0, v3, v1, v2}, Landroidx/loader/app/LoaderManager;->restartLoader(ILandroid/os/Bundle;Landroidx/loader/app/LoaderManager$LoaderCallbacks;)Landroidx/loader/content/Loader;

    .line 567
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->access$100(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 568
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$mstopActionTaskObserver(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V

    .line 569
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$5;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->release()V

    :cond_2
    :goto_0
    return-void
.end method
