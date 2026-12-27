.class Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$1;
.super Ljava/lang/Object;
.source "PickerSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnValueChangedListener;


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

    .line 347
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onValueChanged(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;II)V
    .locals 0

    .line 350
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-virtual {p0, p3}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onPickerValueChanged(I)V

    return-void
.end method
