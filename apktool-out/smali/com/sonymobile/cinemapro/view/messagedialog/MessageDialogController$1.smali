.class Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$1;
.super Ljava/lang/Object;
.source "MessageDialogController.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$1;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 177
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController$1;->this$0:Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;->-$$Nest$fgetmCurrentDialogId(Lcom/sonymobile/cinemapro/view/messagedialog/MessageDialogController;)Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->checkBoxKey:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    return-void
.end method
