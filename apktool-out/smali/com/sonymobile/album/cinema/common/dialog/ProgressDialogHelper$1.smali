.class Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper$1;
.super Ljava/lang/Object;
.source "ProgressDialogHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->show(Ljava/lang/String;Ljava/lang/String;IZLandroid/content/DialogInterface$OnClickListener;ZLjava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper$1;->this$0:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper$1;->this$0:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->-$$Nest$fgetmProgressDialog(Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;)Landroid/app/ProgressDialog;

    move-result-object v0

    if-eq v0, p1, :cond_0

    return-void

    .line 122
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper$1;->this$0:Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;->-$$Nest$fputmProgressDialog(Lcom/sonymobile/album/cinema/common/dialog/ProgressDialogHelper;Landroid/app/ProgressDialog;)V

    return-void
.end method
