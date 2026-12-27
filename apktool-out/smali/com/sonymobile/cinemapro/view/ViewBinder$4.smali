.class Lcom/sonymobile/cinemapro/view/ViewBinder$4;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

.field final synthetic val$dialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

.field final synthetic val$objects:[Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 480
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$4;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$4;->val$dialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$4;->val$objects:[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 483
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$4;->val$dialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->getCheckBoxKey()Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$4;->val$dialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    .line 484
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->getCheckBoxKey()Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 487
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;-><init>()V

    .line 488
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$4;->val$dialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    iput-object v1, v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mDialogId:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    .line 489
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$4;->val$objects:[Ljava/lang/Object;

    iput-object v1, v0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;->mOptions:[Ljava/lang/Object;

    .line 490
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$4;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->-$$Nest$fgetmMessageDialogController(Lcom/sonymobile/cinemapro/view/ViewBinder;)Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->request(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogRequest;)Z

    return-void
.end method
