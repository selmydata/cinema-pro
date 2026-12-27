.class Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;
.super Ljava/lang/Object;
.source "PickerSettingDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NotifyScrollStateChangedTask"
.end annotation


# instance fields
.field private final mState:I

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;


# direct methods
.method static bridge synthetic -$$Nest$fgetmState(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;->mState:I

    return p0
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;I)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput p2, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;->mState:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 66
    iget v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;->mState:I

    if-nez v0, :cond_0

    .line 67
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onPickerScrollEnd()V

    goto :goto_0

    .line 69
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->onPickerScrollStart()V

    :goto_0
    return-void
.end method
