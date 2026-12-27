.class Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$4;
.super Ljava/lang/Object;
.source "FocusSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;)V
    .locals 0

    .line 207
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 210
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/FocusSettingDialog;->onClickOk()V

    return-void
.end method
