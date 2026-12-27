.class public Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;
.super Lcom/sonymobile/album/cinema/ui/common/BaseActivity;
.source "ScreenGrabPagerActivity.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/util/ScapeModeHelper$ScapeModeChangeListener;


# instance fields
.field private mScapeModeHelper:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;


# direct methods
.method static bridge synthetic -$$Nest$mupdateViewVisibility(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->updateViewVisibility()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;-><init>()V

    return-void
.end method

.method private static startActivity(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/util/ArrayList;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;",
            "Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;",
            ")V"
        }
    .end annotation

    .line 60
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 61
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 62
    const-string v1, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 63
    const-string p1, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 64
    const-string p1, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    invoke-virtual {v0, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 65
    const-string p1, "play_list"

    .line 66
    invoke-static {p2, p3}, Lcom/sonymobile/cinemapro/common/util/ArchiveIntents;->trimPlaylist(Landroid/net/Uri;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p2

    .line 65
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 67
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static startCinemaScreenGrabPlayerActivity(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/util/ArrayList;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 46
    sget-object v4, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->FINAL_FILM_SCREEN_GRAB_PLAYER:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->FINAL_FILM_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->startActivity(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/util/ArrayList;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-void
.end method

.method public static startClipScreenGrabPlayerActivity(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/util/ArrayList;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 53
    sget-object v4, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_SCREEN_GRAB_PLAYER:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    sget-object v5, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;->CLIP_SCREEN_GRAB:Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->startActivity(Landroid/content/Context;Ljava/lang/String;Landroid/net/Uri;Ljava/util/ArrayList;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)V

    return-void
.end method

.method private updateViewVisibility()V
    .locals 4

    .line 177
    sget v0, Lcom/sonymobile/album/cinema/R$id;->app_bar:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 179
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->mScapeModeHelper:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;->getCurrentDisplayOrientation()I

    move-result v1

    const/4 v2, 0x1

    const/16 v3, 0x8

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_0

    .line 191
    sget v1, Lcom/sonymobile/album/cinema/R$id;->view_navigation_bar_landscape:I

    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 192
    sget v1, Lcom/sonymobile/album/cinema/R$id;->view_navigation_bar_seascape:I

    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 193
    sget v1, Lcom/sonymobile/album/cinema/R$id;->view_navigation_bar_portrait:I

    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    .line 186
    :cond_0
    sget v1, Lcom/sonymobile/album/cinema/R$id;->view_navigation_bar_landscape:I

    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 187
    sget v1, Lcom/sonymobile/album/cinema/R$id;->view_navigation_bar_seascape:I

    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 188
    sget v2, Lcom/sonymobile/album/cinema/R$id;->view_navigation_bar_portrait:I

    invoke-virtual {p0, v2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 181
    :cond_1
    sget v1, Lcom/sonymobile/album/cinema/R$id;->view_navigation_bar_landscape:I

    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 182
    sget v2, Lcom/sonymobile/album/cinema/R$id;->view_navigation_bar_seascape:I

    invoke-virtual {p0, v2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 183
    sget v2, Lcom/sonymobile/album/cinema/R$id;->view_navigation_bar_portrait:I

    invoke-virtual {p0, v2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 197
    :goto_0
    const-string v2, "window"

    invoke-virtual {p0, v2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 198
    invoke-interface {p0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    .line 199
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result v2

    .line 200
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    invoke-virtual {p0, v3}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result p0

    if-nez v2, :cond_2

    if-nez p0, :cond_2

    const/4 p0, 0x4

    .line 202
    invoke-static {v0, p0}, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;->createFadeOutAnimator(Landroid/view/View;I)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 203
    invoke-static {v1, p0}, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;->createFadeOutAnimator(Landroid/view/View;I)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 205
    :cond_2
    invoke-static {v0}, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;->createFadeInAnimator(Landroid/view/View;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 206
    invoke-static {v1}, Lcom/sonymobile/album/cinema/util/ViewAnimatorUtils;->createFadeInAnimator(Landroid/view/View;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_1
    return-void
.end method


# virtual methods
.method public getContentType()Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;
    .locals 2

    .line 238
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string v0, "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE"

    const-class v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 241
    check-cast p0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 74
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 75
    new-instance v0, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->mScapeModeHelper:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    .line 77
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "com.sonymobile.album.cinema.intent.extra.SCREEN_NAME"

    const-class v2, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    if-nez v0, :cond_0

    .line 80
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CLIP_SCREEN_GRAB_PLAYER:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 82
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->setScreenName(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    .line 84
    sget v0, Lcom/sonymobile/album/cinema/R$layout;->activity_screengrab_pager:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->setContentView(I)V

    .line 86
    sget v0, Lcom/sonymobile/album/cinema/R$id;->app_bar:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 87
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/app/ActionBar;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 88
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/app/ActionBar;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    .line 90
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->updateViewVisibility()V

    .line 92
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x100

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 94
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 96
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 100
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity$1;-><init>(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    if-nez p1, :cond_6

    .line 110
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    .line 112
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->finish()V

    return-void

    .line 116
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_3

    .line 118
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->finish()V

    return-void

    .line 122
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    const-class v3, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 124
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "play_list"

    const-class v4, Landroid/net/Uri;

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v1, :cond_4

    .line 127
    sput-object v1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    :cond_4
    if-nez v2, :cond_5

    .line 130
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 133
    :cond_5
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    sget v1, Lcom/sonymobile/album/cinema/R$id;->fragment_screengrab_pager:I

    sget-object v3, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 134
    invoke-static {p1, v0, v2, v3}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;->newInstance(Ljava/lang/String;Landroid/net/Uri;Ljava/util/ArrayList;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerFragment;

    move-result-object p1

    .line 133
    invoke-virtual {p0, v1, p1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    .line 135
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commitNow()V

    :cond_6
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 158
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onDestroy()V

    .line 159
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->mScapeModeHelper:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;->destroy()V

    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 165
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->BACK_KEY:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    .line 166
    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->closedBy(Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;)Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getContentType()Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->contentType(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->send()V

    .line 168
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 224
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 226
    :cond_0
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->BACK_KEY:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    .line 227
    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->closedBy(Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;)Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    move-result-object v0

    .line 228
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->getContentType()Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->contentType(Lcom/sonymobile/cinemapro/common/util/idd/value/IddContentType;)Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;

    move-result-object v0

    .line 229
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/idd/event/IddPlayerClosedEvent;->send()V

    .line 234
    :goto_0
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method protected onResume()V
    .locals 0

    .line 147
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onResume()V

    return-void
.end method

.method public onScapeModeChanged()V
    .locals 0

    .line 173
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->updateViewVisibility()V

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 141
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onStart()V

    .line 142
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->mScapeModeHelper:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-virtual {v0, p0}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;->setScapeModeChangeListener(Lcom/sonymobile/album/cinema/util/ScapeModeHelper$ScapeModeChangeListener;)V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 152
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onStop()V

    .line 153
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->mScapeModeHelper:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;->setScapeModeChangeListener(Lcom/sonymobile/album/cinema/util/ScapeModeHelper$ScapeModeChangeListener;)V

    return-void
.end method

.method public onStorageMounted()V
    .locals 0

    return-void
.end method

.method public onStorageUnmounted()V
    .locals 2

    .line 212
    sget-object v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_0

    .line 213
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerActivity;->finish()V

    :cond_0
    return-void
.end method
