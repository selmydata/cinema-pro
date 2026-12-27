.class Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$4;
.super Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$OnSeekBarChangeListener;
.source "WhiteBalanceSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->onResume()V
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

    .line 183
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$OnSeekBarChangeListener;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$OnSeekBarChangeListener-IA;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 186
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 187
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F

    move-result-object p1

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmIsAbGmFloatSupported(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)Z

    move-result p3

    .line 188
    invoke-static {p2, p3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertProgressToGm(IZ)F

    move-result p2

    const/4 p3, 0x1

    aput p2, p1, p3

    .line 189
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F

    move-result-object p2

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$msetAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;[F)V

    .line 190
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F

    move-result-object p1

    aget p1, p1, p3

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$msetGmValueText(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;F)V

    .line 191
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setChangeAbGm()V

    return-void
.end method
