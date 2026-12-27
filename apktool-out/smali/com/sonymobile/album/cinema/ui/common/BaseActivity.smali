.class public abstract Lcom/sonymobile/album/cinema/ui/common/BaseActivity;
.super Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;
.source "BaseActivity.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;
.implements Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate$Holder;


# static fields
.field public static final REQUEST_CONFIRM_PERMISSION_USAGE:Ljava/lang/String; = "REQUEST_CONFIRM_PERMISSION_USAGE"


# instance fields
.field private mActionBar:Landroidx/appcompat/widget/Toolbar;

.field private mAppBar:Landroidx/appcompat/widget/Toolbar;

.field public mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

.field private mIddScreenEventDelegate:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

.field private mReceiver:Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;-><init>()V

    .line 51
    new-instance v0, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mIddScreenEventDelegate:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    return-void
.end method


# virtual methods
.method public getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;
    .locals 0

    .line 256
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    return-object p0
.end method

.method public getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;
    .locals 0

    .line 261
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mIddScreenEventDelegate:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    return-object p0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 58
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "AlbumCinema[ IDD]"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->init(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 61
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->from(Landroidx/fragment/app/FragmentManager;)Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    .line 62
    invoke-virtual {v0, p0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->setOnDialogResultListener(Lcom/sonymobile/album/cinema/common/dialog/OnDialogResultListener;)V

    .line 63
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/common/BaseActivity$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity$1;-><init>(Lcom/sonymobile/album/cinema/ui/common/BaseActivity;)V

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;-><init>(Landroid/app/Activity;Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver$Listener;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mReceiver:Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;

    .line 74
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;->register()V

    .line 75
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mIddScreenEventDelegate:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 128
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onDestroy()V

    .line 129
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mReceiver:Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;

    if-eqz p0, :cond_0

    .line 130
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;->unregister()V

    :cond_0
    return-void
.end method

.method public onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 0

    .line 231
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string p3, "REQUEST_CONFIRM_PERMISSION_USAGE"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 234
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/util/AndroidIntents;->startAppSettingsActivity(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 236
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->finish()V

    :goto_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 137
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-eq v0, v1, :cond_0

    .line 151
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0

    .line 140
    :cond_0
    invoke-static {p0}, Landroidx/core/app/NavUtils;->getParentActivityIntent(Landroid/app/Activity;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_1

    .line 142
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->finish()V

    goto :goto_0

    :cond_1
    const/high16 v0, 0x4000000

    .line 144
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 145
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->startActivity(Landroid/content/Intent;)V

    .line 146
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->finish()V

    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method protected onPause()V
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mIddScreenEventDelegate:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onPause()V

    .line 115
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const/16 v0, 0x65

    if-eq p1, v0, :cond_0

    .line 181
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    goto :goto_0

    .line 163
    :cond_0
    array-length p1, p3

    if-gtz p1, :cond_1

    goto :goto_0

    .line 168
    :cond_1
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 169
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    const-string p2, "REQUEST_CONFIRM_PERMISSION_USAGE"

    invoke-virtual {p1, p2}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->isShowing(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 170
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object p1

    const-string p3, "android.permission.READ_EXTERNAL_STORAGE"

    sget v0, Lcom/sonymobile/album/cinema/R$string;->cine_arch_dialog_permission_message_2_txt:I

    .line 171
    invoke-static {p0, p3, v0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newPermissionDialog(Landroid/content/Context;Ljava/lang/String;I)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    .line 170
    invoke-virtual {p1, p0, p2}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 94
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onResume()V

    .line 96
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mIddScreenEventDelegate:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onResume()V

    .line 98
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object p0

    const-string v0, "REQUEST_CONFIRM_PERMISSION_USAGE"

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->dismissDialog(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 105
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 107
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mIddScreenEventDelegate:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 80
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onStart()V

    .line 82
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mIddScreenEventDelegate:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onStart()V

    .line 84
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mDialogManager:Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    const-string v1, "REQUEST_CONFIRM_PERMISSION_USAGE"

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->isShowing(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x65

    .line 86
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->requestStoragePermission(Landroid/app/Activity;I)V

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mIddScreenEventDelegate:Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onStop()V

    .line 123
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onStop()V

    return-void
.end method

.method public abstract onStorageMounted()V
.end method

.method public abstract onStorageUnmounted()V
.end method

.method public onSupportActionModeFinished(Landroidx/appcompat/view/ActionMode;)V
    .locals 3

    .line 214
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mActionBar:Landroidx/appcompat/widget/Toolbar;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 215
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setVisibility(I)V

    .line 216
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mAppBar:Landroidx/appcompat/widget/Toolbar;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/Toolbar;->setVisibility(I)V

    .line 218
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 220
    invoke-interface {v0, v2, v1}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 225
    :cond_0
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onSupportActionModeFinished(Landroidx/appcompat/view/ActionMode;)V

    return-void
.end method

.method public onSupportActionModeStarted(Landroidx/appcompat/view/ActionMode;)V
    .locals 1

    .line 198
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onSupportActionModeStarted(Landroidx/appcompat/view/ActionMode;)V

    .line 199
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mActionBar:Landroidx/appcompat/widget/Toolbar;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 200
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setVisibility(I)V

    .line 201
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mAppBar:Landroidx/appcompat/widget/Toolbar;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setVisibility(I)V

    .line 203
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_0

    const/16 p1, 0x8

    .line 205
    invoke-interface {p0, p1, p1}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    :cond_0
    return-void
.end method

.method public onWindowStartingSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mActionBar:Landroidx/appcompat/widget/Toolbar;

    if-eqz v0, :cond_0

    .line 190
    new-instance v0, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mActionBar:Landroidx/appcompat/widget/Toolbar;

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/album/cinema/common/view/ToolbarActionMode;-><init>(Landroidx/appcompat/widget/Toolbar;Landroidx/appcompat/view/ActionMode$Callback;)V

    return-object v0

    .line 192
    :cond_0
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onWindowStartingSupportActionMode(Landroidx/appcompat/view/ActionMode$Callback;)Landroidx/appcompat/view/ActionMode;

    move-result-object p0

    return-object p0
.end method

.method public setActionModeBar(Landroidx/appcompat/widget/Toolbar;)V
    .locals 0

    .line 252
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mActionBar:Landroidx/appcompat/widget/Toolbar;

    return-void
.end method

.method public setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V
    .locals 0

    .line 247
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 248
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->mAppBar:Landroidx/appcompat/widget/Toolbar;

    return-void
.end method
