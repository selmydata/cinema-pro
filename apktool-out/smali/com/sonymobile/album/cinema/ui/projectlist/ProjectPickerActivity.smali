.class public Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;
.super Lcom/sonymobile/album/cinema/ui/common/BaseActivity;
.source "ProjectPickerActivity.java"


# static fields
.field public static final ACTION_PICK_CINEMA_PROJECT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.PICK_CINEMA_PROJECT"

.field public static final EXTRA_PROJECT_NAME:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

.field public static final EXTRA_STORAGE_TYPE:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"


# direct methods
.method static bridge synthetic -$$Nest$mreloadListItems(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->reloadListItems()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStorageType(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$002(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    .line 32
    sput-object p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method static synthetic access$100()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 1

    .line 32
    sget-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object v0
.end method

.method static synthetic access$200()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 1

    .line 32
    sget-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object v0
.end method

.method private getFragment()Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;
    .locals 1

    .line 146
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$id;->fragment_project_picker:I

    .line 147
    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentById(I)Landroidx/fragment/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;

    return-object p0
.end method

.method private reloadListItems()V
    .locals 0

    .line 151
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->getFragment()Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 153
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->reloadListItems()V

    :cond_0
    return-void
.end method

.method private setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    .line 158
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->getFragment()Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 160
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerFragment;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x18

    if-eq p1, v0, :cond_0

    .line 122
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onActivityResult(IILandroid/content/Intent;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 113
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->setAccessPermissionRequesting(Z)V

    .line 114
    sget p1, Lcom/sonymobile/album/cinema/R$id;->storage_selector_tab:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/google/android/material/tabs/TabLayout;

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 116
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->getTabIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/android/material/tabs/TabLayout$Tab;->select()V

    goto :goto_0

    .line 118
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->getTabIndex()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/android/material/tabs/TabLayout$Tab;->select()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 43
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 45
    sget v0, Lcom/sonymobile/album/cinema/R$layout;->activity_project_picker:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->setContentView(I)V

    .line 46
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/ActivityExtensionsKt;->getActivityRootView(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/ViewExtensionsKt;->reserveSystemBarMargin(Landroid/view/View;)V

    .line 48
    sget v0, Lcom/sonymobile/album/cinema/R$id;->app_bar:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 49
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/app/ActionBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 51
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->PROJECT_PICKER:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->setScreenName(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    if-nez p1, :cond_1

    .line 53
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.action.PICK_CINEMA_PROJECT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 54
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->CAMERA:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {p1, v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->setLaunchedFrom(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    .line 57
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    const-class v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sput-object p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 61
    :cond_1
    sget p1, Lcom/sonymobile/album/cinema/R$id;->storage_selector_tab:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/tabs/TabLayout;

    .line 62
    invoke-static {}, Lcom/sonymobile/album/cinema/util/PlatformUtils;->isSdCardFeatureSupported()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 63
    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_rec_tab_internal_storage_txt:I

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 64
    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout$Tab;->setTag(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    .line 63
    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V

    .line 65
    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_rec_tab_sd_card_txt:I

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 66
    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout$Tab;->setTag(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    .line 65
    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V

    .line 67
    sget-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->getTabIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout$Tab;->select()V

    .line 68
    sget-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->setStorageType(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 70
    new-instance v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity$1;-><init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V

    goto :goto_0

    :cond_2
    const/16 p0, 0x8

    .line 93
    invoke-virtual {p1, p0}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 99
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onStart()V

    .line 101
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->INTERNAL:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_0

    .line 103
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->needRequestStorageAccessPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->startStorageAccessPermissionActivity()V

    :cond_0
    return-void
.end method

.method public onStorageMounted()V
    .locals 2

    .line 136
    sget-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_1

    .line 137
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->needRequestStorageAccessPermission()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 138
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->startStorageAccessPermissionActivity()V

    return-void

    .line 141
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->reloadListItems()V

    :cond_1
    return-void
.end method

.method public onStorageUnmounted()V
    .locals 2

    .line 129
    sget-object v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v1, :cond_0

    .line 130
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerActivity;->reloadListItems()V

    :cond_0
    return-void
.end method
