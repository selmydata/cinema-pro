.class Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$4;
.super Ljava/lang/Object;
.source "DialogManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->dismissTransientDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$4;->this$0:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 193
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment$4;->this$0:Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;->-$$Nest$mdismissAllDialogsImpl(Lcom/sonymobile/album/cinema/common/dialog/DialogManager$DialogManagerFragment;Z)V

    return-void
.end method
