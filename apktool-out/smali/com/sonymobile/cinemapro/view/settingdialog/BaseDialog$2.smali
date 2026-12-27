.class Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$2;
.super Ljava/lang/Object;
.source "BaseDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 109
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 112
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onClickOk()V

    return-void
.end method
