.class public final Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;
.super Lcom/sonymobile/cinemapro/MrBaseActivity;
.source "MrSaveSettingsActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0014J\u0008\u0010\t\u001a\u00020\u0006H\u0016J\u0010\u0010\n\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u000cH\u0016R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;",
        "Lcom/sonymobile/cinemapro/MrBaseActivity;",
        "()V",
        "mrSettingsToSave",
        "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onOverWriteSettings",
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
.field private mrSettingsToSave:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 25
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/MrBaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 26
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 27
    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 32
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const-string v1, "camera_settings"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    const-string v1, "null cannot be cast to non-null type com.sonymobile.cinemapro.mr.setting.MrCameraSettings"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    .line 34
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_2

    const-string v0, "common_settings"

    invoke-virtual {v1, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    :cond_2
    const-string v1, "null cannot be cast to non-null type com.sonymobile.cinemapro.mr.setting.MrCommonSettings"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    .line 36
    new-instance v1, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    invoke-direct {v1, p1, v0}, Lcom/sonymobile/cinemapro/mr/setting/MrSettings;-><init>(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->mrSettingsToSave:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    :cond_3
    :goto_1
    return-void
.end method

.method public onOverWriteSettings()V
    .locals 4

    .line 40
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->mLastSelectedSlotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    const-string v2, "mLastSelectedSlotItem"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->mrSettingsToSave:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    if-eqz v3, :cond_0

    invoke-virtual {v0, v1, v3}, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->setMrSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)V

    .line 41
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->mLastSelectedSlotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v2

    sget-object v3, Ljava/time/ZoneOffset;->UTC:Ljava/time/ZoneOffset;

    invoke-virtual {v2, v3}, Ljava/time/LocalDateTime;->toEpochSecond(Ljava/time/ZoneOffset;)J

    move-result-wide v2

    .line 41
    invoke-virtual {v0, v1, v2, v3}, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->setSavedTime(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;J)V

    .line 44
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->resultIntent:Landroid/content/Intent;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->mLastSelectedSlotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->getSlotNumber()Ljava/lang/String;

    move-result-object v1

    const-string v2, "saved_or_loaded_slot_number"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 45
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->resultIntent:Landroid/content/Intent;

    const-string v1, "mr_result"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v0, -0x1

    .line 46
    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->resultIntent:Landroid/content/Intent;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->setResult(ILandroid/content/Intent;)V

    .line 47
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->finish()V

    return-void

    .line 40
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Required value was null."

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public onSlotItemSelected(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)V
    .locals 1

    const-string v0, "slotItem"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/MrBaseActivity;->onSlotItemSelected(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)V

    .line 53
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->getDefaultSlotName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->mrSettingsToSave:Lcom/sonymobile/cinemapro/mr/setting/MrSettings;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;->launchMrSettingDetailFragment(Ljava/lang/String;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)V

    return-void
.end method
