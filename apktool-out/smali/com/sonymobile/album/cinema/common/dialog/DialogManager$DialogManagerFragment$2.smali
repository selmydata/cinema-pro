.class Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;
.super Ljava/lang/Object;
.source "DialogManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->showDialog(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

.field final synthetic val$dialog:Landroidx/fragment/app/DialogFragment;

.field final synthetic val$forResult:Z

.field final synthetic val$isVolatile:Z

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 130
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->this$0:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->val$dialog:Landroidx/fragment/app/DialogFragment;

    iput-object p3, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->val$tag:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->val$isVolatile:Z

    iput-boolean p5, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->val$forResult:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 133
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->this$0:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->val$dialog:Landroidx/fragment/app/DialogFragment;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->val$tag:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->val$isVolatile:Z

    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$2;->val$forResult:Z

    invoke-static {v0, v1, v2, v3, p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mshowDialogImpl(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Landroidx/fragment/app/DialogFragment;Ljava/lang/String;ZZ)V

    return-void
.end method
