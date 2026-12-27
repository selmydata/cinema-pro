.class Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$2;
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

    .line 92
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/CustomWhiteBalanceSettingDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->requestStartWbCustom()V

    .line 96
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendSetCwbEvent()V

    return-void
.end method
