.class Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$3;
.super Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$OnSeekBarChangeListener;
.source "TemperatureSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$OnSeekBarChangeListener;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$OnSeekBarChangeListener-IA;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 165
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    .line 166
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)[F

    move-result-object p1

    const/4 p3, 0x1

    .line 167
    invoke-static {p2, p3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertProgressToGm(IZ)F

    move-result p2

    aput p2, p1, p3

    .line 168
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)[F

    move-result-object p2

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$msetAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;[F)V

    .line 169
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)[F

    move-result-object p1

    aget p1, p1, p3

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$msetGmValueText(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;F)V

    .line 170
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setChangeAbGm()V

    return-void
.end method
