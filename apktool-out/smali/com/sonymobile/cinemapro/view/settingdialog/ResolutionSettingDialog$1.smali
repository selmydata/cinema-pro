.class Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog$1;
.super Ljava/lang/Object;
.source "ResolutionSettingDialog.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCaptureRequested()V
    .locals 1

    .line 24
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog$1;->this$0:Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/settingdialog/ResolutionSettingDialog;->changeEnabled(Z)V

    return-void
.end method
