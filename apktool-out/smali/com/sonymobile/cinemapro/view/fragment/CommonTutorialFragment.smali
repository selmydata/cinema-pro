.class public Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;
.super Landroidx/fragment/app/Fragment;
.source "CommonTutorialFragment.java"


# instance fields
.field private final mOnClickTutorialButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

.field private mRootView:Landroid/view/ViewGroup;

.field private mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

.field private mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;


# direct methods
.method static bridge synthetic -$$Nest$fgetmTutorial(Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mRootView:Landroid/view/ViewGroup;

    .line 29
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    .line 30
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 69
    new-instance v0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment$1;-><init>(Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mOnClickTutorialButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

    return-void
.end method

.method public static newInstance(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;
    .locals 3

    .line 33
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 35
    new-instance v1, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;

    invoke-direct {v1}, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;-><init>()V

    .line 36
    const-string v2, "key_tutorial_type"

    invoke-virtual {v0, v2, p0}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 37
    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v1
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 2

    .line 60
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 62
    new-instance p1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mRootView:Landroid/view/ViewGroup;

    invoke-direct {p1, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;-><init>(Landroid/view/ViewGroup;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    .line 63
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mOnClickTutorialButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->setOnClickTutorialButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;)V

    .line 64
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 65
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mTutorial:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;

    new-instance v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;-><init>(Ljava/util/List;Z)V

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->open(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)Z

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    const p3, 0x7f0c00b3

    const/4 v0, 0x0

    .line 44
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090251

    .line 45
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mRootView:Landroid/view/ViewGroup;

    .line 47
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 48
    check-cast p2, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 49
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/sonymobile/cinemapro/view/LayoutDependencyResolver;->getNavigationBarMargin(Landroid/content/Context;)I

    move-result p3

    .line 50
    iget v0, p2, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v1, p2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget v2, p2, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {p2, v0, v1, p3, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 51
    iget-object p3, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mRootView:Landroid/view/ViewGroup;

    invoke-virtual {p3, p2}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 53
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "key_tutorial_type"

    const-class v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    invoke-virtual {p2, p3, v0}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/fragment/CommonTutorialFragment;->mTutorialType:Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    return-object p1
.end method
