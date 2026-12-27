.class Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$2;
.super Ljava/lang/Object;
.source "PickerSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->setPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;)V
    .locals 0

    .line 353
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCenterClick()V
    .locals 0

    .line 356
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onClickOk()V

    return-void
.end method
