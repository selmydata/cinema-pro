.class Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;
.super Ljava/lang/Object;
.source "ProjectFragment.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;II)V
    .locals 1

    .line 176
    sget-object v0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->RUNNING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    if-ne p1, v0, :cond_1

    const/16 p1, 0xa

    if-lt p3, p1, :cond_1

    .line 177
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->isShowing()Z

    move-result p1

    if-nez p1, :cond_0

    .line 178
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    move-result-object p1

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_delete_progress_txt:I

    .line 179
    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->showWithHorizontalBar(I)V

    .line 181
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->setProgress(II)V

    goto :goto_0

    .line 183
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 184
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->dismiss()V

    .line 185
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment$2;->this$0:Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->-$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->release()V

    :cond_2
    :goto_0
    return-void
.end method
