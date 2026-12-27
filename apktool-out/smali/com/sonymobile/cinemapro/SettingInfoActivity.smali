.class public Lcom/sonymobile/cinemapro/SettingInfoActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SettingInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;
    }
.end annotation


# static fields
.field public static final KEY_TUTORIAL_TYPE:Ljava/lang/String; = "key_tutorial_type"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private hideSystemUi()V
    .locals 1

    .line 101
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 102
    invoke-virtual {p0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 104
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 105
    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v0

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v0, 0x2

    .line 106
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method private launchFragment(Landroidx/fragment/app/Fragment;)V
    .locals 3

    .line 64
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 65
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 66
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 67
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0900b8

    invoke-virtual {v0, v2, p1, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 68
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 69
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->executePendingTransactions()Z

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    .line 86
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    .line 87
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->finish()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 38
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPrepared()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 40
    invoke-static {p0}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const p1, 0x7f0c00b7

    .line 44
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->setContentView(I)V

    .line 46
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 47
    const-string v0, "key_tutorial_type"

    const-class v1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 48
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    if-nez p1, :cond_1

    .line 50
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->finish()V

    return-void

    .line 55
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->getLayoutType()Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;->INFO_PAGE_NO_IMAGE:Lcom/sonymobile/cinemapro/SettingInfoActivity$LayoutType;

    if-ne v0, v1, :cond_2

    .line 56
    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/NoImageTutorialFragment;->newInstance(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Landroidx/fragment/app/Fragment;

    move-result-object p1

    goto :goto_0

    .line 58
    :cond_2
    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->newInstance(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;

    move-result-object p1

    .line 60
    :goto_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->launchFragment(Landroidx/fragment/app/Fragment;)V

    return-void

    .line 41
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->finish()V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 80
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 81
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->finish()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 74
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 75
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->hideSystemUi()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 94
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 96
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/SettingInfoActivity;->hideSystemUi()V

    :cond_0
    return-void
.end method
