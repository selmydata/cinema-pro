.class Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;
.super Ljava/lang/Object;
.source "ClipCombineActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->onError(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

.field final synthetic val$errorType:I

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iput p2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->val$errorType:I

    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 112
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$mdismissProgressDialog(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V

    .line 113
    iget v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->val$errorType:I

    const/4 v1, -0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 114
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    const/4 v1, 0x2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->val$tag:Ljava/lang/String;

    invoke-static {v0, v1, v3, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$msetResult(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;ILjava/lang/String;Landroid/net/Uri;)V

    goto :goto_0

    .line 116
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    const/4 v1, 0x1

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->val$tag:Ljava/lang/String;

    invoke-static {v0, v1, v3, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$msetResult(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;ILjava/lang/String;Landroid/net/Uri;)V

    .line 118
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$3;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->finish()V

    return-void
.end method
