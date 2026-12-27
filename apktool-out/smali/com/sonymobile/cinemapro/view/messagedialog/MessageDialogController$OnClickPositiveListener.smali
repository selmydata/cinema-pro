.class Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickPositiveListener;
.super Ljava/lang/Object;
.source "MessageDialogController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnClickPositiveListener"
.end annotation


# instance fields
.field private final mParameter:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickPositiveListener;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 223
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickPositiveListener;->mParameter:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 228
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickPositiveListener;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->-$$Nest$fgetmOnClickPositiveListener(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$OnClickPositiveListener;->mParameter:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;->onClick(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    return-void
.end method
