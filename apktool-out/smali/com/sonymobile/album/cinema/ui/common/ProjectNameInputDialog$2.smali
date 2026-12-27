.class Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;
.super Ljava/lang/Object;
.source "ProjectNameInputDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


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

.field final synthetic val$textWatcher:Landroid/text/TextWatcher;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Landroid/text/TextWatcher;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->val$textWatcher:Landroid/text/TextWatcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShow(Landroid/content/DialogInterface;)V
    .locals 2

    .line 215
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fgetmEditText(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 216
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fgetmEditText(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fgetmDefaultProjectName(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 217
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fgetmEditText(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->selectAll()V

    .line 218
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fgetmDefaultProjectName(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$misInvalidInput(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fgetmDefaultProjectName(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Ljava/lang/String;

    move-result-object p1

    .line 219
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 223
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fgetmEditText(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fputmResult(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)V

    goto :goto_1

    .line 220
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    .line 221
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Landroid/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x0

    .line 220
    invoke-static {p1, v1, v0}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$mupdateEnableButton(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;ZLandroid/widget/Button;)V

    goto :goto_1

    .line 226
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fgetmEditText(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 227
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$misInvalidInput(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    .line 228
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fputmResult(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;Ljava/lang/String;)V

    .line 232
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->this$0:Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;->-$$Nest$fgetmEditText(Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog;)Landroid/widget/EditText;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/ProjectNameInputDialog$2;->val$textWatcher:Landroid/text/TextWatcher;

    invoke-virtual {p1, p0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method
