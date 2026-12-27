.class Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "PickerSettingDialog.java"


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

    .line 359
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    .line 363
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 364
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->-$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;)Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 368
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->-$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;)Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;)I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x2

    if-ne p2, p1, :cond_0

    .line 371
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->-$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;)Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    if-eqz p2, :cond_1

    const/4 p1, 0x1

    if-ne p2, p1, :cond_2

    .line 377
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-direct {v0, v1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;I)V

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->-$$Nest$fputmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;)V

    .line 378
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$3;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;->-$$Nest$fgetmNotifyScrollStateChangedTask(Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;)Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog$NotifyScrollStateChangedTask;

    move-result-object p0

    const-wide/16 v0, 0x64

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method
