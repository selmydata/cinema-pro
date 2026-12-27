.class public Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;
.super Ljava/lang/Object;
.source "TutorialController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;,
        Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;,
        Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;,
        Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$DisplayTrigger;
    }
.end annotation


# static fields
.field private static final TRACE:Z = true


# instance fields
.field private mButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

.field private mContainer:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;

.field private final mContext:Landroid/content/Context;

.field private mIsOpened:Z

.field private final mRootView:Landroid/view/ViewGroup;

.field private final mTutorialFactory:Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;

.field private mViewFlipper:Landroid/widget/ViewFlipper;


# direct methods
.method static bridge synthetic -$$Nest$fgetmButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

    return-object p0
.end method

.method public constructor <init>(Landroid/view/ViewGroup;)V
    .locals 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mIsOpened:Z

    .line 72
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mRootView:Landroid/view/ViewGroup;

    .line 73
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mContext:Landroid/content/Context;

    .line 74
    new-instance p1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mTutorialFactory:Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;

    .line 76
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->prepareTutorial()V

    return-void
.end method

.method private addContent(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)V
    .locals 3

    .line 148
    new-instance v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;-><init>(Landroid/content/Context;)V

    .line 149
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v2, 0x800003

    .line 151
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 152
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-virtual {p0, v0}, Landroid/widget/ViewFlipper;->addView(Landroid/view/View;)V

    .line 156
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->setContent(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;)Z

    .line 157
    invoke-virtual {v0, p2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->setOnClickCloseButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)V

    return-void
.end method

.method private getTutorialCount()I
    .locals 0

    .line 189
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mViewFlipper:Landroid/widget/ViewFlipper;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/widget/ViewFlipper;->getChildCount()I

    move-result p0

    :goto_0
    return p0
.end method

.method private prepareTutorial()V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mRootView:Landroid/view/ViewGroup;

    const v1, 0x7f090249

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    .line 84
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09024a

    .line 85
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mContainer:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;

    .line 87
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;->getViewFlipper()Landroid/widget/ViewFlipper;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mViewFlipper:Landroid/widget/ViewFlipper;

    if-nez v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mContainer:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;

    const v1, 0x7f0900ec

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ViewFlipper;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mViewFlipper:Landroid/widget/ViewFlipper;

    :cond_0
    return-void
.end method

.method private setContentToView(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)Z
    .locals 6

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 119
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 123
    iget-object v2, p1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;->tutorialTypes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;

    .line 124
    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mTutorialFactory:Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;

    invoke-virtual {v4, v3}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;->create(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    move-result-object v4

    .line 126
    iget-boolean v5, p1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;->isReadMore:Z

    if-eqz v5, :cond_0

    .line 128
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 133
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_2

    const/4 p0, 0x0

    return p0

    .line 137
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_4

    .line 138
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mTutorialFactory:Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;

    .line 139
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialFactory;->create(Ljava/util/List;Ljava/util/List;)Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    move-result-object p1

    if-nez p2, :cond_3

    .line 141
    new-instance p2, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;

    invoke-direct {p2, p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickCloseButtonListenerImpl;-><init>(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;)V

    .line 140
    :cond_3
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->addContent(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)V

    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method private show()V
    .locals 1

    .line 173
    const-string v0, "show()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 175
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mContainer:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public backToPreviousPage()Z
    .locals 1

    .line 278
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mViewFlipper:Landroid/widget/ViewFlipper;

    if-eqz p0, :cond_0

    const v0, 0x7f090182

    .line 280
    invoke-virtual {p0, v0}, Landroid/widget/ViewFlipper;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    .line 281
    invoke-virtual {p0}, Landroid/widget/ImageView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 282
    invoke-virtual {p0}, Landroid/widget/ImageView;->callOnClick()Z

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public close()V
    .locals 2

    .line 165
    const-string v0, "close()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mContainer:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;->setVisibility(I)V

    const/4 v0, 0x0

    .line 168
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mIsOpened:Z

    return-void
.end method

.method public doNextAction(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)V
    .locals 1

    .line 202
    const-string v0, "doNextAction()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 205
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->hasNext(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 206
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-virtual {p0}, Landroid/widget/ViewFlipper;->showNext()V

    goto :goto_0

    .line 208
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->close()V

    :goto_0
    return-void
.end method

.method public hasNext(Lcom/sonymobile/cinemapro/view/tutorial/TutorialType;)Z
    .locals 2

    .line 218
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mViewFlipper:Landroid/widget/ViewFlipper;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->getTutorialCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 219
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mViewFlipper:Landroid/widget/ViewFlipper;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->getTutorialCount()I

    move-result p0

    sub-int/2addr p0, v1

    invoke-virtual {v0, p0}, Landroid/widget/ViewFlipper;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;

    .line 220
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->getContent()Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    move-result-object p0

    .line 221
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;->getTutorialTypes()Ljava/util/List;

    move-result-object p0

    .line 222
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    return v1
.end method

.method public isOpened()Z
    .locals 0

    .line 182
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mIsOpened:Z

    return p0
.end method

.method public open(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)Z
    .locals 2

    .line 94
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->isOpened()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 96
    const-string p0, "open()  :  is already accepted.In the middle of starting to open tutorial..."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return v1

    .line 102
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->setContentToView(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OpenType;Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)Z

    move-result p1

    if-nez p1, :cond_1

    return v1

    .line 106
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->getTutorialCount()I

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_2

    .line 108
    const-string p1, "open()  :  is requested."

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 110
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mIsOpened:Z

    .line 111
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->show()V

    :cond_2
    return p2
.end method

.method public setOnClickTutorialButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialController;->mButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialController$OnClickButtonListener;

    return-void
.end method
