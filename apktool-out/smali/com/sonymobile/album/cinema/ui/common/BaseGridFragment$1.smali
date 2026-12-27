.class Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;
.super Ljava/lang/Object;
.source "BaseGridFragment.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseCopyResultNotifier$DatabaseCopyResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError()V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 93
    :cond_0
    new-instance v1, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1$1;-><init>(Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
