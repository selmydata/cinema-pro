.class public Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;
.super Landroidx/fragment/app/Fragment;
.source "BaseDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;
    }
.end annotation


# static fields
.field protected static final REQUEST_ID:I = 0x65

.field public static final TAG_SETTING_DIALOG:Ljava/lang/String; = "setting_dialog"


# instance fields
.field protected mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

.field private final mKeyEventListener:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;

.field private mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

.field protected mMessageable:Lcom/sonymobile/cinemapro/Messageable;

.field private mOpeningDialogNum:I

.field private final mTouchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmOpeningDialogNum(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mOpeningDialogNum:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTouchExplorationStateChangeListener(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mTouchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmOpeningDialogNum(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mOpeningDialogNum:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseDialog(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->closeDialog()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mOpeningDialogNum:I

    .line 54
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl-IA;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;

    .line 56
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$1;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mTouchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

    .line 154
    new-instance v0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$5;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$5;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    return-void
.end method

.method private closeDialog()V
    .locals 1

    .line 261
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onCloseDialog()V

    .line 263
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 265
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    :cond_0
    return-void
.end method


# virtual methods
.method protected changeEnabled(Z)V
    .locals 1

    .line 292
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const v0, 0x7f0900dc

    .line 294
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    :cond_0
    return-void
.end method

.method protected getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method protected getInitialFocusView()Landroid/view/View;
    .locals 1

    .line 283
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const v0, 0x7f09023f

    .line 285
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getPositiveButtonId()I
    .locals 0

    const p0, 0x7f100184

    return p0
.end method

.method protected getTitleId()I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public isEnabled()Z
    .locals 1

    .line 299
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const v0, 0x7f0900dc

    .line 303
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result p0

    return p0
.end method

.method public isRecordingEnabled()Z
    .locals 0

    .line 203
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->isEnabled()Z

    move-result p0

    return p0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 143
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 144
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->requestFocus()V

    return-void
.end method

.method protected onClickBack()Z
    .locals 0

    .line 241
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->closeDialog()V

    const/4 p0, 0x1

    return p0
.end method

.method protected onClickOk()V
    .locals 0

    .line 237
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->closeDialog()V

    return-void
.end method

.method protected onCloseDialog()V
    .locals 0

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    .line 77
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    .line 78
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    .line 79
    instance-of v0, p3, Lcom/sonymobile/cinemapro/CameraAccessor;

    if-eqz v0, :cond_0

    .line 80
    move-object v0, p3

    check-cast v0, Lcom/sonymobile/cinemapro/CameraAccessor;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mCameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 82
    :cond_0
    instance-of v0, p3, Lcom/sonymobile/cinemapro/Messageable;

    if-eqz v0, :cond_1

    .line 83
    move-object v0, p3

    check-cast v0, Lcom/sonymobile/cinemapro/Messageable;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mMessageable:Lcom/sonymobile/cinemapro/Messageable;

    .line 86
    :cond_1
    instance-of v0, p3, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz v0, :cond_2

    .line 87
    check-cast p3, Lcom/sonymobile/cinemapro/KeyEventNotifier;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    .line 88
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;

    invoke-virtual {p3, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V

    .line 89
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;

    invoke-interface {p3, v0}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->registerKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    .line 91
    :cond_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p3

    const/4 v0, 0x0

    if-eqz p3, :cond_3

    .line 92
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p3

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {p3, v1, v0}, Landroidx/fragment/app/FragmentManager;->registerFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;Z)V

    :cond_3
    const p3, 0x7f0c004a

    .line 95
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f0900c2

    .line 96
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getCustomView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 99
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getTitleId()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_4

    const v0, 0x7f09023f

    .line 101
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    :cond_4
    const p1, 0x7f090178

    .line 103
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 104
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getPositiveButtonId()I

    move-result v0

    if-eq v0, p2, :cond_5

    .line 106
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 109
    :cond_5
    new-instance p2, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$2;

    invoke-direct {p2, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$2;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900dc

    .line 115
    invoke-virtual {p3, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$3;

    invoke-direct {p2, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$3;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const/4 p1, 0x1

    .line 127
    invoke-virtual {p3, p1}, Landroid/view/View;->setFocusable(Z)V

    .line 128
    new-instance p1, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$4;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$4;-><init>(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V

    invoke-virtual {p3, p1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-object p3
.end method

.method public onDestroyView()V
    .locals 2

    .line 187
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    .line 188
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;->setFragment(Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;)V

    .line 189
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mKeyEventNotifier:Lcom/sonymobile/cinemapro/KeyEventNotifier;

    if-eqz v0, :cond_0

    .line 190
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mKeyEventListener:Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog$KeyEventListenerImpl;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/KeyEventNotifier;->unregisterKeyEventListener(Lcom/sonymobile/cinemapro/KeyEventNotifier$KeyEventListener;)V

    .line 192
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 193
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mFragmentLifecycleCallbacks:Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;

    invoke-virtual {v0, p0}, Landroidx/fragment/app/FragmentManager;->unregisterFragmentLifecycleCallbacks(Landroidx/fragment/app/FragmentManager$FragmentLifecycleCallbacks;)V

    :cond_1
    return-void
.end method

.method protected onKeyEvent(Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;Landroid/view/KeyEvent;)Z
    .locals 1

    .line 229
    sget-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->BACK:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    if-ne p1, v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 230
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->onClickBack()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onPause()V
    .locals 1

    .line 180
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 181
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->closeDialog()V

    .line 182
    sget-object v0, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mTouchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 149
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 150
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->requestFocus()V

    .line 151
    sget-object v0, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/AccessibilityUtil;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->mTouchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/util/AccessibilityUtil;->register(Ljava/lang/Object;)V

    return-void
.end method

.method protected requestFocus()V
    .locals 1

    .line 207
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getView()Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, 0x7f09023f

    .line 211
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x1

    .line 212
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 213
    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method protected showDialog(Landroidx/fragment/app/Fragment;Ljava/lang/String;I)V
    .locals 1

    .line 250
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/settingdialog/BaseDialog;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 254
    :cond_0
    invoke-virtual {p1, p0, p3}, Landroidx/fragment/app/Fragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 255
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    const p3, 0x7f0900dc

    .line 256
    invoke-virtual {p0, p3, p1, p2}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 257
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method
