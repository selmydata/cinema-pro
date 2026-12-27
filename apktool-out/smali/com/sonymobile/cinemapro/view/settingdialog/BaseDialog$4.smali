.class Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$4;
.super Ljava/lang/Object;
.source "BaseDialog.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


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

    .line 128
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/16 p1, 0x3d

    if-ne p2, p1, :cond_0

    .line 131
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 132
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onClickBack()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
