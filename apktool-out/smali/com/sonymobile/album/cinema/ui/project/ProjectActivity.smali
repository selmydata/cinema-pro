.class public Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;
.super Lcom/sonymobile/album/cinema/ui/common/BaseActivity;
.source "ProjectActivity.java"


# static fields
.field public static final ACTION_VIEW_CINEMA_PROJECT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.VIEW_CINEMA_PROJECT"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;-><init>()V

    return-void
.end method

.method private startGoToTopAction()V
    .locals 3

    .line 99
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/sonymobile/album/cinema/ui/TopActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x4000000

    .line 100
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 101
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->name()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.sonymobile.album.cinema.intent.extra.SCREEN_FROM"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 102
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->startActivity(Landroid/content/Intent;)V

    .line 103
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->finish()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 36
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->setScreenName(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    .line 39
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.action.VIEW_CINEMA_PROJECT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CAMERA:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->setLaunchedFrom(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    .line 43
    :cond_0
    sget v0, Lcom/sonymobile/album/cinema/R$layout;->activity_project:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->setContentView(I)V

    .line 44
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/ActivityExtensionsKt;->getActivityRootView(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/ViewExtensionsKt;->reserveSystemBarMargin(Landroid/view/View;)V

    .line 46
    sget v0, Lcom/sonymobile/album/cinema/R$id;->app_bar:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 47
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/app/ActionBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 48
    sget v0, Lcom/sonymobile/album/cinema/R$id;->action_bar:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->setActionModeBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 50
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 53
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->finish()V

    return-void

    :cond_1
    if-nez p1, :cond_3

    .line 58
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    const-class v2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-eqz p1, :cond_2

    .line 61
    sput-object p1, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 64
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    sget p1, Lcom/sonymobile/album/cinema/R$id;->fragment_project:I

    sget-object v1, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 65
    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;->newInstance(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/project/ProjectFragment;

    move-result-object v0

    .line 64
    invoke-virtual {p0, p1, v0}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 65
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commitNow()V

    :cond_3
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 1

    .line 71
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    .line 72
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$menu;->activity_project:I

    invoke-virtual {p0, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p0, 0x1

    return p0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 78
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->action_go_to_top:I

    if-ne v0, v1, :cond_0

    .line 79
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->startGoToTopAction()V

    const/4 p0, 0x1

    return p0

    .line 82
    :cond_0
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public onStorageMounted()V
    .locals 0

    return-void
.end method

.method public onStorageUnmounted()V
    .locals 2

    .line 88
    sget-object v0, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/ProjectActivity;->finish()V

    :cond_0
    return-void
.end method
