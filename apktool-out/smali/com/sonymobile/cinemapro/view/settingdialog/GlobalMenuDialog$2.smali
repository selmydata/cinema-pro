.class Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$2;
.super Ljava/lang/Object;
.source "GlobalMenuDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 122
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog$2;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/GlobalMenuDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 123
    invoke-interface {p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    .line 122
    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->startTopActivity(Landroid/app/Activity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-void
.end method
