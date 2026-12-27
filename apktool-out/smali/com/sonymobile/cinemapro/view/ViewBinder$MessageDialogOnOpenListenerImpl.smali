.class Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnOpenListenerImpl;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnOpenListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MessageDialogOnOpenListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V
    .locals 0

    .line 997
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnOpenListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnOpenListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnOpenListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    return-void
.end method


# virtual methods
.method public onOpen(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 0

    .line 1001
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnOpenListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onMessageDialogOpened(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    return-void
.end method
