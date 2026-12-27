.class Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickPositiveListenerImpl;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$MessageDialogOnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MessageDialogOnClickPositiveListenerImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V
    .locals 0

    .line 949
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickPositiveListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickPositiveListenerImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickPositiveListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V

    return-void
.end method


# virtual methods
.method public onClick(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)V
    .locals 1

    .line 953
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onClickPositiveListener onClick()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 954
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$MessageDialogOnClickPositiveListenerImpl;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onClickMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;I)V

    return-void
.end method
