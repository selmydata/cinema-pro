.class Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;
.super Ljava/lang/Object;
.source "TemperatureSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 178
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 181
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_AB_GM_VALUE:[F

    const/4 v0, 0x0

    aget p1, p1, v0

    .line 182
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_AB_GM_VALUE:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    .line 183
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$fgetmAbRangeSlider(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v3

    float-to-int v4, p1

    invoke-virtual {v3, v4}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 184
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$fgetmGmRangeSlider(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v3

    float-to-int v4, v1

    invoke-virtual {v3, v4}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 185
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)[F

    move-result-object v3

    aput p1, v3, v0

    .line 186
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)[F

    move-result-object v0

    aput v1, v0, v2

    .line 187
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$msetAbValueText(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;F)V

    .line 188
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {p1, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$msetGmValueText(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;F)V

    .line 189
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$4;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;)[F

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$msetAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;[F)V

    .line 190
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendResetAbGmEvent()V

    return-void
.end method
