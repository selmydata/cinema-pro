.class Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;
.super Ljava/lang/Object;
.source "ProjectFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->showCombineCompletedBar(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 794
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 797
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 801
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;->val$uri:Landroid/net/Uri;

    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProjectName(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v4

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$6;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    .line 803
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getPrivacyPolicyValue(Landroid/content/Context;)Z

    move-result v7

    const/4 v2, 0x0

    const/4 v5, 0x0

    .line 801
    const-string v6, "video/*"

    invoke-static/range {v0 .. v7}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->startPlayerActivity(Landroid/content/Context;Landroid/net/Uri;Ljava/util/ArrayList;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
