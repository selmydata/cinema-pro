.class Lcom/sonymobile/cinemapro/view/ViewBinder$5;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;->dismissMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

.field final synthetic val$dialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 496
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$5;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$5;->val$dialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 499
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$5;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->-$$Nest$fgetmMessageDialogController(Lcom/sonymobile/cinemapro/view/ViewBinder;)Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$5;->val$dialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->dismiss(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    return-void
.end method
