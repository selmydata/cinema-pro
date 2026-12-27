.class public Lcom/sonymobile/album/cinema/ui/TopActivity;
.super Lcom/sonymobile/album/cinema/ui/common/BaseActivity;
.source "TopActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final EXTRA_SCREEN_FROM:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.SCREEN_FROM"

.field private static final EXTRA_SHORTCUT_WAKEUP:Ljava/lang/String; = "APP_SHORTCUT"

.field private static final EXTRA_SUGGEST_SHORTCUT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.SUGGEST_SHORTCUT"

.field private static final REQUEST_CONFIRM_CREATE_PIN_SHORTCUT:Ljava/lang/String; = "REQUEST_CONFIRM_CREATE_PIN_SHORTCUT"

.field private static final THREAD_NAME_IDD_EVENT:Ljava/lang/String; = "IddEventTask"

.field private static final THREAD_NAME_TOP_ITEM:Ljava/lang/String; = "TopItemTask"

.field public static final THUMBNAIL_SIZE:I = 0x300


# instance fields
.field private mCinemaListButtonImage:Landroid/widget/ImageView;

.field private mCinemaListButtonText:Landroid/widget/TextView;

.field private mIddEventExecutorService:Ljava/util/concurrent/ExecutorService;

.field private mProjectListButtonImage:Landroid/widget/ImageView;

.field private mProjectListButtonText:Landroid/widget/TextView;

.field private final mServiceClient:Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

.field private mTopItemExecutorService:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static bridge synthetic -$$Nest$mbindToCinemaListButton(Lcom/sonymobile/album/cinema/ui/TopActivity;Lcom/sonymobile/album/cinema/ui/TopItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/TopActivity;->bindToCinemaListButton(Lcom/sonymobile/album/cinema/ui/TopItem;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbindToProjectListButton(Lcom/sonymobile/album/cinema/ui/TopActivity;Lcom/sonymobile/album/cinema/ui/TopItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/TopActivity;->bindToProjectListButton(Lcom/sonymobile/album/cinema/ui/TopItem;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;-><init>()V

    .line 73
    new-instance v0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mServiceClient:Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

    return-void
.end method

.method private bindToCinemaListButton(Lcom/sonymobile/album/cinema/ui/TopItem;)V
    .locals 4

    if-nez p1, :cond_0

    .line 282
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mCinemaListButtonImage:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 283
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mCinemaListButtonText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$plurals;->cine_arch_panel_number_final_film_txt:I

    const/4 v1, 0x0

    .line 284
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 283
    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 288
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/TopItem;->getId()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_2

    .line 289
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/TopItem;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 291
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mCinemaListButtonImage:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 292
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mCinemaListButtonImage:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/TopItem;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 294
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mCinemaListButtonImage:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 295
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mCinemaListButtonImage:Landroid/widget/ImageView;

    sget v1, Lcom/sonymobile/album/cinema/R$drawable;->cine_arch_thumb_corrupted_icn:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 299
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/TopItem;->getCount()I

    move-result p1

    .line 300
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mCinemaListButtonText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lcom/sonymobile/album/cinema/R$plurals;->cine_arch_panel_number_final_film_txt:I

    .line 301
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 300
    invoke-virtual {p0, v1, p1, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private bindToProjectListButton(Lcom/sonymobile/album/cinema/ui/TopItem;)V
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 307
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonImage:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 308
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/sonymobile/album/cinema/R$plurals;->cine_arch_panel_number_project_txt:I

    const/4 v1, 0x0

    .line 309
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 308
    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 313
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/TopItem;->getId()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-eqz v1, :cond_2

    .line 314
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/TopItem;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 316
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonImage:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 317
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonImage:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/TopItem;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 319
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonImage:Landroid/widget/ImageView;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 320
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonImage:Landroid/widget/ImageView;

    sget v1, Lcom/sonymobile/album/cinema/R$drawable;->cine_arch_thumb_corrupted_icn:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 323
    :cond_2
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 326
    :goto_0
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/TopItem;->getCount()I

    move-result p1

    .line 327
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lcom/sonymobile/album/cinema/R$plurals;->cine_arch_panel_number_project_txt:I

    .line 328
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 327
    invoke-virtual {p0, v1, p1, v2}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private createPinShortcut()V
    .locals 5

    .line 242
    const-class v0, Landroid/content/pm/ShortcutManager;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ShortcutManager;

    .line 244
    invoke-virtual {v0}, Landroid/content/pm/ShortcutManager;->isRequestPinShortcutSupported()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 245
    new-instance v1, Landroid/content/pm/ShortcutInfo$Builder;

    const-string v2, "archive_top_screen"

    invoke-direct {v1, p0, v2}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 246
    invoke-virtual {v1}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object v1

    .line 247
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/sonymobile/album/cinema/receiver/PinShortcutReceiver;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v3, 0x28d

    const/high16 v4, 0xc000000

    .line 248
    invoke-static {p0, v3, v2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 251
    invoke-virtual {p0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/content/pm/ShortcutManager;->requestPinShortcut(Landroid/content/pm/ShortcutInfo;Landroid/content/IntentSender;)Z

    :cond_0
    return-void
.end method

.method private loadItem()V
    .locals 3

    .line 256
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 259
    new-instance v1, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;

    invoke-direct {v1, v0}, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;-><init>(Landroid/content/Context;)V

    .line 260
    new-instance v2, Lcom/sonymobile/album/cinema/ui/TopActivity$1;

    invoke-direct {v2, p0}, Lcom/sonymobile/album/cinema/ui/TopActivity$1;-><init>(Lcom/sonymobile/album/cinema/ui/TopActivity;)V

    invoke-virtual {v1, v2}, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->setTaskListener(Lcom/sonymobile/album/cinema/ui/TaskListener;)V

    .line 266
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mTopItemExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 269
    new-instance v1, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;

    invoke-direct {v1, v0}, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;-><init>(Landroid/content/Context;)V

    .line 270
    new-instance v0, Lcom/sonymobile/album/cinema/ui/TopActivity$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/TopActivity$2;-><init>(Lcom/sonymobile/album/cinema/ui/TopActivity;)V

    invoke-virtual {v1, v0}, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->setTaskListener(Lcom/sonymobile/album/cinema/ui/TaskListener;)V

    .line 276
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mTopItemExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showShortcutSuggestionDialogIfNeeded()V
    .locals 4

    .line 221
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 222
    const-string v1, "com.sonymobile.album.cinema.intent.extra.SUGGEST_SHORTCUT"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 225
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->getShouldSuggestShortcut(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 228
    :cond_1
    const-class v0, Landroid/content/pm/ShortcutManager;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ShortcutManager;

    .line 229
    invoke-virtual {v0}, Landroid/content/pm/ShortcutManager;->getPinnedShortcuts()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ShortcutInfo;

    .line 230
    invoke-virtual {v1}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v1

    const-string v3, "archive_top_screen"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 232
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 231
    invoke-static {p0, v2}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->setShouldSuggestShortcut(Landroid/content/Context;Z)V

    return-void

    .line 236
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getDialogManager()Lcom/sonymobile/album/cinema/common/dialog/DialogManager;

    move-result-object v0

    .line 237
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/common/CinemaDialogs;->newShortcutSuggestionDialog(Landroid/content/Context;)Landroidx/fragment/app/DialogFragment;

    move-result-object p0

    const-string v1, "REQUEST_CONFIRM_CREATE_PIN_SHORTCUT"

    .line 236
    invoke-virtual {v0, p0, v1}, Lcom/sonymobile/album/cinema/common/dialog/DialogManager;->showDialogForResult(Landroidx/fragment/app/DialogFragment;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 174
    invoke-static {}, Lcom/sonymobile/album/cinema/common/view/ClickTicker;->tick()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 179
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 180
    sget v0, Lcom/sonymobile/album/cinema/R$id;->btn_cinema_list:I

    if-ne p1, v0, :cond_1

    .line 181
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 182
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/TopActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 183
    :cond_1
    sget v0, Lcom/sonymobile/album/cinema/R$id;->btn_project_list:I

    if-ne p1, v0, :cond_2

    .line 184
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 185
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/TopActivity;->startActivity(Landroid/content/Intent;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 82
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 83
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->TOP:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->setScreenName(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    .line 85
    sget v0, Lcom/sonymobile/album/cinema/R$layout;->activity_top:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->setContentView(I)V

    .line 86
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/ActivityExtensionsKt;->getActivityRootView(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/ViewExtensionsKt;->reserveSystemBarMargin(Landroid/view/View;)V

    .line 88
    sget v0, Lcom/sonymobile/album/cinema/R$id;->app_bar:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 89
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/app/ActionBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    .line 90
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 92
    sget v0, Lcom/sonymobile/album/cinema/R$id;->btn_cinema_list:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 93
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    sget v1, Lcom/sonymobile/album/cinema/R$id;->txt_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    sget v2, Lcom/sonymobile/album/cinema/R$string;->cine_arch_panel_title_final_film_txt:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 96
    sget v1, Lcom/sonymobile/album/cinema/R$id;->txt_subtitle:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mCinemaListButtonText:Landroid/widget/TextView;

    .line 97
    sget v1, Lcom/sonymobile/album/cinema/R$id;->img_thumbnail:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mCinemaListButtonImage:Landroid/widget/ImageView;

    .line 99
    sget v0, Lcom/sonymobile/album/cinema/R$id;->btn_project_list:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 100
    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    sget v1, Lcom/sonymobile/album/cinema/R$id;->txt_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    sget v2, Lcom/sonymobile/album/cinema/R$string;->cine_arch_panel_title_project_txt:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 103
    sget v1, Lcom/sonymobile/album/cinema/R$id;->txt_subtitle:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonText:Landroid/widget/TextView;

    .line 104
    sget v1, Lcom/sonymobile/album/cinema/R$id;->img_thumbnail:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mProjectListButtonImage:Landroid/widget/ImageView;

    .line 105
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mIddEventExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_0

    .line 106
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "IddEventTask"

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mIddEventExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 110
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mTopItemExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 111
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "TopItemTask"

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mTopItemExecutorService:Ljava/util/concurrent/ExecutorService;

    :cond_1
    if-nez p1, :cond_5

    .line 116
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    const-class v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 118
    const-string v0, "com.sonymobile.album.cinema.intent.extra.SCREEN_FROM"

    if-eqz p1, :cond_2

    .line 120
    sput-object p1, Lcom/sonymobile/album/cinema/ui/TopActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    goto :goto_0

    .line 121
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 122
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "APP_SHORTCUT"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 124
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CinemaProPreferences;->getLastStorageType(Landroid/content/Context;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    sput-object p1, Lcom/sonymobile/album/cinema/ui/TopActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 127
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 129
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mIddEventExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;

    .line 130
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/album/cinema/ui/TopActivity;->currentStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    .line 131
    invoke-static {p1, v4}, Lcom/sonymobile/cinemapro/common/util/idd/value/IddValues;->valueOf(Ljava/lang/String;Ljava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-direct {v1, v2, v3, p1}, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V

    .line 129
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 133
    :cond_4
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->showShortcutSuggestionDialogIfNeeded()V

    :cond_5
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 160
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mIddEventExecutorService:Ljava/util/concurrent/ExecutorService;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 161
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 162
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mIddEventExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 164
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mTopItemExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    .line 165
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 166
    iput-object v1, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mTopItemExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 168
    :cond_1
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onDestroy()V

    return-void
.end method

.method public onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 1

    .line 191
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "REQUEST_CONFIRM_CREATE_PIN_SHORTCUT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 205
    invoke-super {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onDialogResult(Ljava/lang/String;ILandroid/content/Intent;)V

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    .line 197
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->createPinShortcut()V

    .line 199
    :cond_2
    sget-object p1, Lcom/sonymobile/album/cinema/common/dialog/AlertDialogFragment;->EXTRA_OPTIONAL_ACTION:Ljava/lang/String;

    const/4 p2, 0x0

    .line 200
    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    .line 202
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    xor-int/lit8 p1, p1, 0x1

    .line 201
    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/util/CinemaArchivePreferences;->setShouldSuggestShortcut(Landroid/content/Context;Z)V

    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 151
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onResume()V

    .line 153
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->loadItem()V

    .line 155
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->getIddScreenEventDelegate()Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/idd/event/IddScreenEventDelegate;->onContentShown(Ljava/lang/Integer;)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 139
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onStart()V

    .line 140
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mServiceClient:Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->startMigration()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/TopActivity;->mServiceClient:Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->stopMigration()V

    .line 146
    invoke-super {p0}, Lcom/sonymobile/album/cinema/ui/common/BaseActivity;->onStop()V

    return-void
.end method

.method public onStorageMounted()V
    .locals 0

    .line 217
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->loadItem()V

    return-void
.end method

.method public onStorageUnmounted()V
    .locals 0

    .line 212
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/TopActivity;->loadItem()V

    return-void
.end method
