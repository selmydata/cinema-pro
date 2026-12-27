.class Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$1;
.super Ljava/lang/Object;
.source "DialogManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->dismissDialog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 106
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$1;->this$0:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$1;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$1;->this$0:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$1;->val$tag:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mdismissDialogImpl(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Ljava/lang/String;)V

    return-void
.end method
