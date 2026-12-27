.class Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;
.super Ljava/lang/Object;
.source "ProjectNameInputDialog.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 2

    .line 182
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 183
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 p3, -0x1

    const/4 p4, 0x0

    if-gtz p2, :cond_0

    .line 184
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fputmIsClearedByUser(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Z)V

    .line 185
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$mnotifyError(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)V

    .line 186
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    invoke-static {p0, p4, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$mupdateEnableButton(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;ZLandroid/widget/Button;)V

    return-void

    .line 190
    :cond_0
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p2, p4}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fputmIsClearedByUser(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Z)V

    .line 191
    iget-object p2, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p2, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$misInvalidInput(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 192
    iget-object p4, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p4, p2}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$mnotifyError(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)V

    .line 193
    iget-object p4, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getDialog()Landroid/app/Dialog;

    move-result-object v1

    check-cast v1, Landroid/app/AlertDialog;

    .line 194
    invoke-virtual {v1, p3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p3

    .line 193
    invoke-static {p4, v0, p3}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$mupdateEnableButton(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;ZLandroid/widget/Button;)V

    if-eqz p2, :cond_1

    return-void

    .line 198
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$1;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fputmResult(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)V

    return-void
.end method
