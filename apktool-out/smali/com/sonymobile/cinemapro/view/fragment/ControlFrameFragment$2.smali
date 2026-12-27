.class Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;
.super Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;
.source "ControlFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)V
    .locals 0

    .line 278
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$OnClickListenerImpl-IA;)V

    return-void
.end method


# virtual methods
.method public onClickEvent(Landroid/view/View;)V
    .locals 1

    .line 281
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    .line 282
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 283
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$misInternalProject(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    .line 284
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 289
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mcanChangeProjectSettings(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 290
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object p0

    .line 291
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    .line 290
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->newInstance(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowSettingDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Landroidx/fragment/app/Fragment;)V

    goto :goto_0

    .line 293
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_PROJECT_SETTING_DUE_TO_AFTER_REC:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowMessageDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    :goto_0
    return-void

    .line 285
    :cond_3
    :goto_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$2;->this$0:Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNAVAILABLE_CHANGE_SETTINGS_DUE_TO_UNMOUNTED_SD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;->-$$Nest$mshowMessageDialog(Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)V

    return-void
.end method
