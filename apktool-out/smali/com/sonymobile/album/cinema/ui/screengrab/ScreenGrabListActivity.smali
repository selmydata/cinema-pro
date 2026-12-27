.class public Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;
.super Lcom/sonymobile/album/cinema/ui/common/BaseActivity;
.source "ScreenGrabListActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;-><init>()V

    return-void
.end method

.method private static startActivity(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V
    .locals 2

    .line 41
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 42
    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 43
    const-string p1, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 44
    const-string p1, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 45
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static startCinemaScreenGrabListActivity(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 30
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->FINAL_FILM_SCREEN_GRAB_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p0, p1, v0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->startActivity(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-void
.end method

.method public static startClipScreenGrabListActivity(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 35
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_SCREEN_GRAB_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-static {p0, p1, v0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->startActivity(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 50
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 52
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 54
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->setScreenName(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    .line 56
    sget v0, Lcom/sonymobile/album/cinema/R$layout;->activity_screengrab_list:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->setContentView(I)V

    .line 57
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/ActivityExtensionsKt;->getActivityRootView(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/ViewExtensionsKt;->reserveSystemBarMargin(Landroid/view/View;)V

    .line 59
    sget v0, Lcom/sonymobile/album/cinema/R$id;->app_bar:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 60
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/app/ActionBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 61
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_bar:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->setActionModeBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 63
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 66
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->finish()V

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 71
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$id;->fragment_screengrab_list:I

    sget-object v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 72
    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;->newInstance(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListFragment;

    move-result-object v0

    .line 71
    invoke-virtual {p0, p1, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 73
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commitNow()V

    :cond_1
    return-void
.end method

.method public onStorageMounted()V
    .locals 0

    return-void
.end method

.method public onStorageUnmounted()V
    .locals 2

    .line 79
    sget-object v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_0

    .line 80
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListActivity;->finish()V

    :cond_0
    return-void
.end method
