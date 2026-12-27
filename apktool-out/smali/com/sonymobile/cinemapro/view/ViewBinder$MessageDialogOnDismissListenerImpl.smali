.class Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnDismissListenerImpl;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MessageDialogOnDismissListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V
    .locals 0

    .line 985
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnDismissListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnDismissListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnDismissListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    return-void
.end method


# virtual methods
.method public onDismiss(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 1

    .line 989
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "OnDismissListener onDismiss()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 990
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnDismissListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onDismissMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V

    return-void
.end method
