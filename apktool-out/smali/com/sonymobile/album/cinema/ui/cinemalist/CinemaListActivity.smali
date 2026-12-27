.class public Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;
.super Lcom/sonymobile/album/cinema/ui/common/BaseActivity;
.source "CinemaListActivity.java"


# direct methods
.method static bridge synthetic -$$Nest$mreloadListItems(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->reloadListItems()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStorageType(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    .line 31
    sput-object p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method static synthetic access$100()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 1

    .line 31
    sget-object v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object v0
.end method

.method static synthetic access$200()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 1

    .line 31
    sget-object v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object v0
.end method

.method private getFragment()Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;
    .locals 1

    .line 134
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$id;->fragment_cinema_list:I

    .line 135
    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    return-object p0
.end method

.method private reloadListItems()V
    .locals 0

    .line 139
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->getFragment()Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 141
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->reloadListItems()V

    :cond_0
    return-void
.end method

.method private setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    .line 146
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->getFragment()Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 148
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaGridFragment;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x18

    if-eq p1, v0, :cond_0

    .line 110
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    goto :goto_1

    :cond_0
    const/4 p1, 0x0

    .line 98
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->setAccessPermissionRequesting(Z)V

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 100
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sput-object p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    goto :goto_0

    .line 102
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sput-object p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 104
    :goto_0
    sget p1, Lcom/sonymobile/album/cinema/R$id;->storage_selector_tab:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/tabs/TabLayout;

    .line 105
    sget-object p2, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->getTabIndex()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout$Tab;->select()V

    .line 106
    sget-object p1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 107
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->reloadListItems()V

    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 35
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 37
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->FINAL_FILM_LIST:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->setScreenName(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    .line 39
    sget p1, Lcom/sonymobile/album/cinema/R$layout;->activity_cinema_list:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->setContentView(I)V

    .line 40
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/ActivityExtensionsKt;->getActivityRootView(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/ViewExtensionsKt;->reserveSystemBarMargin(Landroid/view/View;)V

    .line 42
    sget p1, Lcom/sonymobile/album/cinema/R$id;->app_bar:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 43
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/app/ActionBar;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 44
    sget p1, Lcom/sonymobile/album/cinema/R$id;->action_bar:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->setActionModeBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 46
    sget p1, Lcom/sonymobile/album/cinema/R$id;->storage_selector_tab:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/tabs/TabLayout;

    .line 47
    invoke-static {}, Lcom/sonymobile/album/cinema/util/PlatformUtils;->isSdCardFeatureSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_rec_tab_internal_storage_txt:I

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 49
    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout$Tab;->setTag(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    .line 48
    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V

    .line 50
    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_rec_tab_sd_card_txt:I

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 51
    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout$Tab;->setTag(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    .line 50
    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V

    .line 52
    sget-object v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->getTabIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout$Tab;->select()V

    .line 53
    sget-object v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 55
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity$1;-><init>(Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V

    goto :goto_0

    :cond_0
    const/16 p0, 0x8

    .line 78
    invoke-virtual {p1, p0}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 84
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onStart()V

    .line 86
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_0

    .line 88
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->needRequestStorageAccessPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 89
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->startStorageAccessPermissionActivity()V

    :cond_0
    return-void
.end method

.method public onStorageMounted()V
    .locals 2

    .line 124
    sget-object v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_1

    .line 125
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->needRequestStorageAccessPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->startStorageAccessPermissionActivity()V

    return-void

    .line 129
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->reloadListItems()V

    :cond_1
    return-void
.end method

.method public onStorageUnmounted()V
    .locals 2

    .line 117
    sget-object v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_0

    .line 118
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;->reloadListItems()V

    :cond_0
    return-void
.end method
