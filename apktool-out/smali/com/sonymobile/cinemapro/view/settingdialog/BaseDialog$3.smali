.class Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$3;
.super Ljava/lang/Object;
.source "BaseDialog.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V
    .locals 0

    .line 116
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 119
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 120
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->-$$Nest$mcloseDialog(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V

    :cond_0
    return p2
.end method
