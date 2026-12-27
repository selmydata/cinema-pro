.class Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;
.super Ljava/lang/Object;
.source "ClipCombineActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->onProgress(Ljava/lang/String;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

.field final synthetic val$progress:I

.field final synthetic val$total:I


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iput p2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;->val$progress:I

    iput p3, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;->val$total:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$fgetmIsCancelled(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 82
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$mshowCancelingDialog(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V

    return-void

    .line 85
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$mshowCombineDialog(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V

    .line 86
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$fgetmProgressDialogHelper(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    move-result-object v0

    iget v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;->val$progress:I

    iget p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$1;->val$total:I

    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->setProgress(II)V

    return-void
.end method
