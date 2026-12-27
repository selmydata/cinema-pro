.class Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1$1;
.super Ljava/lang/Object;
.source "BaseGridFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;->onError()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1$1;->this$1:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1$1;->this$1:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1$1;->this$1:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseGridFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newMemoryErrorDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v1, "REQUEST_MEMORY_ERROR"

    invoke-virtual {v0, p0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialog(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method
