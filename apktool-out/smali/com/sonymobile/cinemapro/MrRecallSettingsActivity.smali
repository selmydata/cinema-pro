.class public final Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;
.super Lcom/sonymobile/cinemapro/MrBaseActivity;
.source "MrRecallSettingsActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0008\u001a\u00020\t2\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014J\u0008\u0010\u000c\u001a\u00020\tH\u0016J\u0010\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;",
        "Lcom/sonymobile/cinemapro/MrBaseActivity;",
        "()V",
        "currentProjectFps",
        "",
        "currentResolution",
        "isProjectInfoExists",
        "",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onLoadSettings",
        "onSlotItemSelected",
        "slotItem",
        "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private currentProjectFps:Ljava/lang/String;

.field private currentResolution:Ljava/lang/String;

.field private isProjectInfoExists:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 21
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/MrBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 23
    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 27
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const-string v1, "current_project_fps"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->currentProjectFps:Ljava/lang/String;

    .line 28
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v1, "current_resolution"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    move-object p1, v0

    :goto_1
    iput-object p1, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->currentResolution:Ljava/lang/String;

    .line 29
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_3

    const-string v0, "is_project_info_exists"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    :cond_3
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->isProjectInfoExists:Z

    :cond_4
    :goto_2
    return-void
.end method

.method public onLoadSettings()V
    .locals 8

    .line 33
    invoke-super {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->onLoadSettings()V

    .line 35
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->mLastSelectedSlotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    const-string v2, "mLastSelectedSlotItem"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->getMrSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    move-result-object v0

    .line 36
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getFps()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v1

    .line 37
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v2

    .line 39
    iget-boolean v3, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->isProjectInfoExists:Z

    const/4 v4, -0x1

    const-string v5, "mr_result"

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->currentProjectFps:Ljava/lang/String;

    const-string v6, "Required value was null."

    if-eqz v3, :cond_4

    const/4 v7, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->name()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v7

    :goto_0
    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 40
    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->currentResolution:Ljava/lang/String;

    if-eqz v1, :cond_2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->name()Ljava/lang/String;

    move-result-object v7

    :cond_1
    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 48
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->resultIntent:Landroid/content/Intent;

    const/4 v1, 0x3

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 49
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->resultIntent:Landroid/content/Intent;

    invoke-virtual {p0, v4, v0}, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->setResult(ILandroid/content/Intent;)V

    goto :goto_2

    .line 39
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 41
    :cond_5
    :goto_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->resultIntent:Landroid/content/Intent;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCameraSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v2

    check-cast v2, Ljava/io/Serializable;

    const-string v3, "camera_settings"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 42
    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->resultIntent:Landroid/content/Intent;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;->getCommonSettings()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object v0

    check-cast v0, Ljava/io/Serializable;

    const-string v2, "common_settings"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 43
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->resultIntent:Landroid/content/Intent;

    .line 44
    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->mLastSelectedSlotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->getSlotNumber()Ljava/lang/String;

    move-result-object v1

    .line 43
    const-string v2, "saved_or_loaded_slot_number"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 45
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->resultIntent:Landroid/content/Intent;

    const/4 v1, 0x2

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 46
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->resultIntent:Landroid/content/Intent;

    invoke-virtual {p0, v4, v0}, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->setResult(ILandroid/content/Intent;)V

    .line 52
    :goto_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->finish()V

    return-void
.end method

.method public onSlotItemSelected(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)V
    .locals 2

    const-string v0, "slotItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/MrBaseActivity;->onSlotItemSelected(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)V

    .line 59
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->getDefaultSlotName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    invoke-virtual {v1, p1}, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->getMrSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    move-result-object p1

    .line 58
    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;->launchMrSettingDetailFragment(Ljava/lang/String;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)V

    return-void
.end method
