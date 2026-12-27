.class Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$8;
.super Ljava/lang/Object;
.source "GlobalMenuDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V
    .locals 0

    .line 343
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 346
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$8;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    new-instance p1, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/DispCustomDialog;-><init>()V

    const-string v0, "setting_dialog"

    const/16 v1, 0x65

    invoke-virtual {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->showDialog(Landroidx/fragment/app/Fragment;Ljava/lang/String;I)V

    return-void
.end method
