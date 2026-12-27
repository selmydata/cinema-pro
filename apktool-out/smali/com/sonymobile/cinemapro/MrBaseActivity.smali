.class public abstract Lcom/sonymobile/cinemapro/MrBaseActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MrBaseActivity.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/mr/MrUserOperationListener;


# static fields
.field public static final EXTRA_CURRENT_PROJECT_FPS:Ljava/lang/String; = "current_project_fps"

.field public static final EXTRA_CURRENT_RESOLUTION:Ljava/lang/String; = "current_resolution"

.field public static final EXTRA_IS_PROJECT_INFO_EXISTS:Ljava/lang/String; = "is_project_info_exists"

.field public static final EXTRA_KEY_CAMERA_SETTINGS:Ljava/lang/String; = "camera_settings"

.field public static final EXTRA_KEY_COMMON_SETTINGS:Ljava/lang/String; = "common_settings"

.field public static final EXTRA_KEY_RESULT_NO_ACTION:I = 0x0

.field public static final EXTRA_KEY_RESULT_TYPE:Ljava/lang/String; = "mr_result"

.field public static final EXTRA_KEY_SLOT_NUM:Ljava/lang/String; = "saved_or_loaded_slot_number"

.field public static final RESULT_LOAD_SETTING_FAILED:I = 0x3

.field public static final RESULT_LOAD_SETTING_SUCCESS:I = 0x2

.field public static final RESULT_OVERWRITE_SUCCESS:I = 0x1

.field private static final STATE_IS_SAVED:Ljava/lang/String; = "is_saved"

.field private static final STATE_LAST_SELECTED_SLOT_ITEM_KEY:Ljava/lang/String; = "last_camera_slot_item"


# instance fields
.field protected mLastSelectedSlotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

.field protected mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

.field protected resultIntent:Landroid/content/Intent;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 71
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->resultIntent:Landroid/content/Intent;

    return-void
.end method

.method private hideSystemUi()V
    .locals 1

    .line 198
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 199
    invoke-virtual {p0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 201
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v0, 0x2

    .line 202
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method private launchMrSlotListFragment(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;",
            ">;)V"
        }
    .end annotation

    .line 185
    invoke-static {p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSlotListFragment;->newInstance(Ljava/util/List;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    .line 186
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 187
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 188
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0900b8

    invoke-virtual {v0, v2, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 189
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 190
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->executePendingTransactions()Z

    return-void
.end method


# virtual methods
.method public isSaveSettings()Z
    .locals 0

    .line 194
    instance-of p0, p0, Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;

    return p0
.end method

.method protected launchMrSettingDetailFragment(Ljava/lang/String;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)V
    .locals 2

    .line 174
    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingDetailFragment;->newInstance(Ljava/lang/String;Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    .line 176
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 177
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p2

    .line 178
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 179
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0900b8

    invoke-virtual {p2, v1, p1, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 180
    invoke-virtual {p2}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 181
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->executePendingTransactions()Z

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 130
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onBackPressed invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 131
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    if-nez v0, :cond_1

    .line 132
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->apply()V

    const/4 v0, -0x1

    .line 133
    iget-object v1, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->resultIntent:Landroid/content/Intent;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/MrBaseActivity;->setResult(ILandroid/content/Intent;)V

    .line 136
    :cond_1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 75
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onCreate invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 76
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 77
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 78
    invoke-static {p0}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const v0, 0x7f0c0023

    .line 82
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->setContentView(I)V

    .line 84
    new-instance v0, Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/mr/setting/MrManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    .line 87
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->resultIntent:Landroid/content/Intent;

    const-string v1, "mr_result"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 88
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->resultIntent:Landroid/content/Intent;

    invoke-virtual {p0, v2, v0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->setResult(ILandroid/content/Intent;)V

    if-eqz p1, :cond_2

    .line 92
    const-string v0, "is_saved"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 93
    const-string v1, "last_camera_slot_item"

    const-class v2, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->mLastSelectedSlotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    if-nez v0, :cond_3

    .line 98
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/mr/fragment/MrSettingItemBuilder;->createMrSlotItems(Landroid/content/Context;Lcom/sonymobile/cinemapro/mr/setting/MrManager;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/MrBaseActivity;->launchMrSlotListFragment(Ljava/util/List;)V

    :cond_3
    return-void

    .line 79
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->finish()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 120
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onPause invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 121
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 123
    iget-object v0, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 124
    iput-object v0, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    :cond_1
    return-void
.end method

.method public onLoadSettings()V
    .locals 0

    return-void
.end method

.method public onOverWriteSettings()V
    .locals 0

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 112
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onPause invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 113
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 115
    iget-object p0, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->mMrManager:Lcom/sonymobile/cinemapro/mr/setting/MrManager;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrManager;->apply()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 104
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onResume invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 105
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 107
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->hideSystemUi()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 151
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onSaveInstanceState invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 152
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 154
    const-string v0, "is_saved"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 155
    iget-object p0, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->mLastSelectedSlotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    if-eqz p0, :cond_1

    .line 156
    const-string v0, "last_camera_slot_item"

    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    :cond_1
    return-void
.end method

.method public onSlotItemSelected(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcom/sonymobile/cinemapro/MrBaseActivity;->mLastSelectedSlotItem:Lcom/sonymobile/cinemapro/mr/setting/SlotItem;

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 141
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "onWindowFocusChanged invoked"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 142
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_1

    .line 145
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/MrBaseActivity;->hideSystemUi()V

    :cond_1
    return-void
.end method
