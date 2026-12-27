.class Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$2;
.super Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;
.source "WhiteBalanceSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-direct {p0}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;-><init>()V

    return-void
.end method


# virtual methods
.method public onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 64
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;->onFragmentDetached(Landroidx/fragment/app/FragmentManager;Landroidx/fragment/app/Fragment;)V

    .line 65
    instance-of p1, p2, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    if-eqz p1, :cond_0

    .line 66
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const p1, 0x7f09023c

    .line 68
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    :cond_0
    return-void
.end method
