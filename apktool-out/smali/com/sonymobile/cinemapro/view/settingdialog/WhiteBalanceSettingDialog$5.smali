.class Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;
.super Ljava/lang/Object;
.source "WhiteBalanceSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 197
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 200
    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_AB_GM_VALUE:[F

    const/4 v0, 0x0

    aget p1, p1, v0

    .line 201
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INITIAL_AB_GM_VALUE:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    .line 202
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    iget-object v3, v3, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 203
    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 204
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceCustom()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 205
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->mUserSettings:Lcom/sonymobile/cinemapro/setting/UserSettings;

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 206
    invoke-interface {v1, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 207
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getCustomGm(Ljava/lang/String;)F

    move-result v1

    .line 209
    :cond_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbRangeSlider(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {v4}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmIsAbGmFloatSupported(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)Z

    move-result v4

    .line 210
    invoke-static {p1, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertAbToProgress(FZ)I

    move-result v4

    .line 209
    invoke-virtual {v3, v4}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 211
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmGmRangeSlider(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)Lcom/sonymobile/cinemapro/view/widget/SliderView;

    move-result-object v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {v4}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmIsAbGmFloatSupported(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)Z

    move-result v4

    .line 212
    invoke-static {v1, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->convertGmToProgress(FZ)I

    move-result v4

    .line 211
    invoke-virtual {v3, v4}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 213
    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F

    move-result-object v3

    aput p1, v3, v0

    .line 214
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F

    move-result-object v0

    aput v1, v0, v2

    .line 215
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$msetAbValueText(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;F)V

    .line 216
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p1, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$msetGmValueText(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;F)V

    .line 217
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog$5;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$fgetmAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;)[F

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;->-$$Nest$msetAbGmValues(Lcom/sonymobile/cinemapro/view/settingdialog/WhiteBalanceSettingDialog;[F)V

    .line 218
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendResetAbGmEvent()V

    return-void
.end method
