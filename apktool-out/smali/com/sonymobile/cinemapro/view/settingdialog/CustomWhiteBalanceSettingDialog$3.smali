.class Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$3;
.super Ljava/lang/Object;
.source "CustomWhiteBalanceSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->-$$Nest$mcloseCustomWbDialog(Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;I)V

    return-void
.end method
