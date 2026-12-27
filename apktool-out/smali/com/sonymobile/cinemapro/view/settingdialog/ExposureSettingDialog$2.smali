.class Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$2;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "ExposureSettingDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->setPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    .line 107
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 108
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->-$$Nest$fputmScrollState(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;I)V

    .line 109
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;->-$$Nest$mupdateTopButtonEnabled(Lcom/sonymobile/cinemapro/view/settingdialog/ExposureSettingDialog;)V

    return-void
.end method
