.class Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$3;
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

    .line 171
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$OnSeekBarChangeListener;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$OnSeekBarChangeListener-IA;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 174
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 175
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F

    move-result-object p1

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmIsAbGmFloatSupported(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)Z

    move-result p3

    .line 176
    invoke-static {p2, p3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertProgressToAb(IZ)F

    move-result p2

    const/4 p3, 0x0

    aput p2, p1, p3

    .line 177
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F

    move-result-object p2

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$msetAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;[F)V

    .line 178
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F

    move-result-object p1

    aget p1, p1, p3

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$msetAbValueText(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;F)V

    .line 179
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setChangeAbGm()V

    return-void
.end method
