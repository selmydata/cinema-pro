.class Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;
.super Ljava/lang/Object;
.source "ClipCombineActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->onCompleted(Ljava/lang/String;Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

.field final synthetic val$tag:Ljava/lang/String;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 96
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$mdismissProgressDialog(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;)V

    .line 97
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->val$uri:Landroid/net/Uri;

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->val$tag:Ljava/lang/String;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->val$uri:Landroid/net/Uri;

    const/4 v3, -0x1

    invoke-static {v0, v3, v1, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$msetResult(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;ILjava/lang/String;Landroid/net/Uri;)V

    goto :goto_0

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object v0, v0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->val$tag:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->-$$Nest$msetResult(Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;ILjava/lang/String;Landroid/net/Uri;)V

    .line 102
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1$2;->this$1:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity$1;->this$0:Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ClipCombineActivity;->finish()V

    return-void
.end method
