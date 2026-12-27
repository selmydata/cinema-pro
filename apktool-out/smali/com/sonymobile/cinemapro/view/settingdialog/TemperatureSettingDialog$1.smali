.class Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$1;
.super Ljava/lang/Object;
.source "TemperatureSettingDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->showTemperatureTitle(Landroid/view/View;)V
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

    .line 113
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 116
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->-$$Nest$mcloseTemperatureWbDialog(Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;I)V

    .line 117
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/TemperatureSettingDialog;->onClickOk()V

    return-void
.end method
