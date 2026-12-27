.class public Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;
.super Landroidx/fragment/app/Fragment;
.source "RecordControlFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;,
        Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;
    }
.end annotation


# instance fields
.field private mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private final mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;

.field private mFocusOnRecordButtonAccessibility:I

.field private mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

.field private final mHandler:Landroid/os/Handler;

.field private final mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;

.field private mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

.field private final mRecordButtonTouchListener:Landroid/view/View$OnTouchListener;

.field private final mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;

.field private final mTouchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;


# direct methods
.method public static synthetic $r8$lambda$cJiqG6xmRiKgl-bH6V2k7piNEbo(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/widget/ImageView;)Lkotlin/Unit;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->lambda$focusOnRecordButton$0(Landroid/widget/ImageView;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mchangeRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->changeRecordButton(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfocusOnRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->focusOnRecordButton()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetRecordButton(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)Landroid/view/View;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getRecordButton()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleRecordButtonCanceled(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->handleRecordButtonCanceled(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRecordButtonPressed(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->handleRecordButtonPressed(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleRecordButtonReleased(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->handleRecordButtonReleased(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misButtonContainPoint(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/MotionEvent;Landroid/view/View;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->isButtonContainPoint(Landroid/view/MotionEvent;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misDialogOpened(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->isDialogOpened()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyKeyEvent(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->notifyKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateLayout(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->updateLayout(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 63
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mHandler:Landroid/os/Handler;

    .line 65
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;

    .line 68
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;

    .line 70
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;

    const/16 v0, 0x80

    .line 73
    iput v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mFocusOnRecordButtonAccessibility:I

    .line 75
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$1;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mTouchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

    .line 85
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$2;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mRecordButtonTouchListener:Landroid/view/View$OnTouchListener;

    .line 182
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$4;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$4;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    return-void
.end method

.method private changeRecordButton(Z)V
    .locals 2

    .line 312
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    const v1, 0x7f09009b

    .line 314
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    const v1, 0x7f0800e1

    goto :goto_0

    :cond_0
    const v1, 0x7f0800de

    .line 316
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    if-eqz p1, :cond_1

    const p1, 0x7f100204

    .line 319
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    const p1, 0x7f100203

    .line 320
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 319
    :goto_1
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method private consumeKeyBack(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 351
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 352
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getRecordButton()Landroid/view/View;

    move-result-object p1

    .line 353
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->canStopRecording()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 354
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->handleRecordButtonPressed(Landroid/view/View;)V

    .line 355
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->handleRecordButtonReleased(Landroid/view/View;)V

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private consumeKeyEnter(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 372
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getRecordButton()Landroid/view/View;

    move-result-object v0

    .line 373
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_0

    .line 374
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->handleRecordButtonPressed(Landroid/view/View;)V

    .line 375
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->handleRecordButtonReleased(Landroid/view/View;)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private consumeKeyRecording(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 363
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_0

    .line 364
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getRecordButton()Landroid/view/View;

    move-result-object p1

    .line 365
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->handleRecordButtonPressed(Landroid/view/View;)V

    .line 366
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->handleRecordButtonReleased(Landroid/view/View;)V

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private focusOnRecordButton()V
    .locals 4

    .line 327
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x7f09009b

    .line 331
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 332
    sget-object v2, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    new-instance v3, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$$ExternalSyntheticLambda0;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;Landroid/widget/ImageView;)V

    invoke-virtual {v2, v0, v3}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->watchFocused(Landroid/view/View;Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

.method private getRecordButton()Landroid/view/View;
    .locals 1

    .line 342
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const v0, 0x7f09009b

    .line 345
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private handleRecordButtonCanceled(Landroid/view/View;)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 294
    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    .line 296
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p0, :cond_1

    .line 297
    sget-object p1, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->CANCELED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->notifyRecordButtonState(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V

    :cond_1
    return-void
.end method

.method private handleRecordButtonPressed(Landroid/view/View;)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 273
    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    .line 275
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p0, :cond_1

    .line 276
    sget-object p1, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->PRESSED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->notifyRecordButtonState(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V

    :cond_1
    return-void
.end method

.method private handleRecordButtonReleased(Landroid/view/View;)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 283
    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    .line 285
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p0, :cond_1

    .line 286
    sget-object p1, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->RELEASED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/CameraAccessor;->notifyRecordButtonState(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V

    :cond_1
    return-void
.end method

.method private isButtonContainPoint(Landroid/view/MotionEvent;Landroid/view/View;)Z
    .locals 0

    .line 303
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0}, Landroid/graphics/Rect;-><init>()V

    .line 304
    invoke-virtual {p2, p0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 305
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p2, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private isDialogOpened()Z
    .locals 1

    .line 474
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    .line 475
    const-string v0, "setting_dialog"

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private synthetic lambda$focusOnRecordButton$0(Landroid/widget/ImageView;)Lkotlin/Unit;
    .locals 1

    .line 333
    iget v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mFocusOnRecordButtonAccessibility:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->sendAccessibilityEvent(I)V

    .line 334
    iget p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mFocusOnRecordButtonAccessibility:I

    const/16 v0, 0x80

    if-ne p1, v0, :cond_0

    const/16 p1, 0x8

    .line 335
    iput p1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mFocusOnRecordButtonAccessibility:I

    .line 337
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static newInstance()Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;
    .locals 1

    .line 128
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;-><init>()V

    return-object v0
.end method

.method private notifyKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 1

    .line 381
    sget-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$5;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 387
    :cond_0
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->consumeKeyEnter(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 385
    :cond_1
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->consumeKeyRecording(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 383
    :cond_2
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->consumeKeyBack(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method private updateLayout(Landroid/view/View;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const p0, 0x7f09009b

    .line 242
    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 244
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 247
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    .line 248
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 249
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$5;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const v1, 0x800035

    .line 258
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const v1, 0x7f0700ef

    .line 259
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    .line 261
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 262
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_0

    :cond_2
    const v1, 0x800055

    .line 251
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const v1, 0x7f0700ee

    .line 252
    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    .line 254
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 255
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 268
    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p2, 0x7f0c0067

    const/4 p3, 0x0

    .line 135
    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 136
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->updateLayout(Landroid/view/View;)V

    .line 138
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    .line 140
    instance-of p3, p2, Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz p3, :cond_0

    .line 141
    move-object p3, p2

    check-cast p3, Lcom/sonymobile/cinemapro/CameraAccessor;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 142
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

    .line 143
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;

    invoke-interface {p3, v0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V

    .line 145
    :cond_0
    instance-of p3, p2, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz p3, :cond_1

    .line 146
    check-cast p2, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    .line 147
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;

    invoke-virtual {p2, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

    .line 148
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;

    invoke-interface {p2, p3}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->registerKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    .line 150
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 151
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroidx/fragment/app/FragmentManager;->registerFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V

    :cond_2
    const p2, 0x7f09009b

    .line 155
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 156
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mRecordButtonTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 157
    new-instance p3, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$3;

    invoke-direct {p3, p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$3;-><init>(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mHandler:Landroid/os/Handler;

    .line 167
    invoke-virtual {p2, p3, p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->registerCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;Landroid/os/Handler;)V

    return-object p1
.end method

.method public onDestroyView()V
    .locals 3

    .line 217
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 219
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCinemaSettingChangedListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$CinemaSettingChangedListenerImpl;

    .line 220
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->unregisterCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;)V

    .line 222
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

    .line 223
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;)V

    .line 224
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 225
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mRecordingEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordingEventListenerImpl;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz v0, :cond_1

    .line 228
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$KeyEventListenerImpl;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->unregisterKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    .line 229
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    .line 231
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 232
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->unregisterFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;)V

    .line 234
    :cond_2
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 210
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    const/4 v0, 0x0

    .line 211
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->changeRecordButton(Z)V

    .line 212
    sget-object v0, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mTouchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 174
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    const/16 v0, 0x80

    .line 175
    iput v0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mFocusOnRecordButtonAccessibility:I

    .line 176
    sget-object v0, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->isTalkBackEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->focusOnRecordButton()V

    .line 179
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment;->mTouchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->register(Ljava/lang/Object;)V

    return-void
.end method
