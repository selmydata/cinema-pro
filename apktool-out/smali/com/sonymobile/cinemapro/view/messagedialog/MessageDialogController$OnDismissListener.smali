.class Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;
.super Ljava/lang/Object;
.source "MessageDialogController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnDismissListener"
.end annotation


# instance fields
.field private final mParameter:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 278
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;->mParameter:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 283
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->-$$Nest$fgetmOnDismissListener(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;->mParameter:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;->onDismiss(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    .line 284
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->-$$Nest$fgetmDialogList(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 285
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->-$$Nest$fputmCurrentDialogId(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    .line 286
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnDismissListener;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->-$$Nest$mshow(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)V

    return-void
.end method
