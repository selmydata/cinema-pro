.class public Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "CinemaProFirstBootActivity.java"


# static fields
.field public static final EXTRA_FIRST_BOOT:Ljava/lang/String; = "extra_first_boot"

.field private static final NOTIFICATION_PERMISSION:[Ljava/lang/String;

.field private static final REQUEST_CODE_FOR_PERMISSION:I = 0x100


# instance fields
.field private mIsFinishedPlaybackSplash:Z

.field private final mOnClickTutorialButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

.field private mRootView:Landroid/view/ViewGroup;

.field private mSplashScreen:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

.field private mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsFinishedPlaybackSplash(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mIsFinishedPlaybackSplash:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRootView(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mRootView:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTutorial(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsFinishedPlaybackSplash(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mIsFinishedPlaybackSplash:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenTutorial(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->openTutorial()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetupCompleted(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->setupCompleted()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetNOTIFICATION_PERMISSION()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->NOTIFICATION_PERMISSION:[Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 45
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->NOTIFICATION_PERMISSION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mRootView:Landroid/view/ViewGroup;

    .line 50
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    .line 51
    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mSplashScreen:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mIsFinishedPlaybackSplash:Z

    .line 171
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$3;-><init>(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mOnClickTutorialButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

    return-void
.end method

.method private openTutorial()V
    .locals 3

    .line 234
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    if-eqz v0, :cond_0

    .line 235
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 236
    sget-object v1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;->CINEMA_WIZARD:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 237
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    new-instance v1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;-><init>(Ljava/util/List;Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->open(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)Z

    :cond_0
    return-void
.end method

.method private setupCompleted()V
    .locals 4

    .line 223
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_TUTORIAL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 224
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->apply()V

    .line 225
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 226
    const-string v1, "extra_first_boot"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 227
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->startActivity(Landroid/content/Intent;)V

    .line 228
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 229
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->finish()V

    :cond_0
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    .line 198
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->backToPreviousPage()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 201
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 56
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 57
    const-string v0, "onCreate() E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 59
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_TUTORIAL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_1

    .line 62
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_CTA_PERMISSION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_1

    .line 63
    invoke-static {p0}, Lcom/sonyericsson/cameracommon/utility/CommonUtility;->isCtaPackageInstalled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 64
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/sonymobile/cinemapro/CtaDataConsentActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 65
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->startActivity(Landroid/content/Intent;)V

    .line 66
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->finish()V

    return-void

    .line 70
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x100

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 71
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x200

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f0c001e

    .line 73
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->setContentView(I)V

    const p1, 0x7f0901e2

    .line 75
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mRootView:Landroid/view/ViewGroup;

    .line 77
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 78
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 79
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver;->getNavigationBarMargin(Landroid/content/Context;)I

    move-result v0

    .line 80
    iget v1, p1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v3, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 81
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mRootView:Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    new-instance p1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mRootView:Landroid/view/ViewGroup;

    invoke-direct {p1, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;-><init>(Landroid/view/ViewGroup;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    .line 84
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mOnClickTutorialButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->setOnClickTutorialButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;)V

    .line 85
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_TUTORIAL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_2

    const p1, 0x7f0901f6

    .line 86
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mSplashScreen:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    .line 87
    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$1;-><init>(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->setOnFinishListener(Lcom/sonymobile/cinemapro/view/widget/SplashScreen$OnFinishListener;)V

    .line 97
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mSplashScreen:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->show(Z)V

    .line 98
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mRootView:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    new-instance v0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity$2;-><init>(Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;)V

    .line 99
    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnWindowAttachListener(Landroid/view/ViewTreeObserver$OnWindowAttachListener;)V

    goto :goto_0

    .line 125
    :cond_2
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->openTutorial()V

    .line 127
    :goto_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_3

    .line 128
    const-string p0, "onCreate() X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/16 v0, 0x1b

    if-ne p1, v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 210
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/16 v0, 0x1b

    if-ne p1, v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 219
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method protected onPause()V
    .locals 1

    .line 158
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 159
    const-string v0, "onPause() E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mSplashScreen:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 162
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mSplashScreen:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->pause()V

    .line 164
    :cond_1
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 166
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    .line 167
    const-string p0, "onPause() X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 190
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x100

    if-ne p1, p2, :cond_0

    .line 192
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->setupCompleted()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 134
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 135
    const-string v0, "onResume() E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 139
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 141
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 142
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 146
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mSplashScreen:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 147
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProFirstBootActivity;->mSplashScreen:Lcom/sonymobile/cinemapro/view/widget/SplashScreen;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/SplashScreen;->resume()V

    .line 150
    :cond_2
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 151
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_3

    .line 152
    const-string p0, "onResume() X"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_3
    return-void
.end method
