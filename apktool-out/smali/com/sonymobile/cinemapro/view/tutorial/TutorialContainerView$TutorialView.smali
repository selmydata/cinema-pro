.class public final Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;
.super Landroid/widget/RelativeLayout;
.source "TutorialContainerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TutorialView"
.end annotation


# instance fields
.field private mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

.field private mContentView:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

.field private mOnClickCloseButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 82
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private attachContentView(I)Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;
    .locals 2

    .line 161
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1, p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 162
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->getChildCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 164
    const-class v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 166
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->removeAllViews()V

    const/4 p0, 0x0

    return-object p0

    .line 169
    :cond_0
    check-cast p1, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

    return-object p1
.end method

.method private onLayoutToLandscape()V
    .locals 2

    .line 176
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    iget v0, v0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;->mLayoutId:I

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->attachContentView(I)Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContentView:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

    if-nez v0, :cond_0

    return-void

    .line 182
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->setContent(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;)V

    .line 183
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContentView:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mOnClickCloseButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->setOnClickCloseButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)V

    return-void
.end method


# virtual methods
.method protected getContent()Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;
    .locals 0

    .line 116
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    return-object p0
.end method

.method public getGlobalVisibleRect(Landroid/graphics/Rect;Landroid/graphics/Point;)Z
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContentView:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    .line 88
    invoke-virtual {p1, p0, p0, p0, p0}, Landroid/graphics/Rect;->set(IIII)V

    return p0

    .line 93
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->getGlobalVisibleRect(Landroid/graphics/Rect;Landroid/graphics/Point;)Z

    move-result p0

    return p0
.end method

.method protected release()V
    .locals 1

    .line 149
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->removeAllViews()V

    const/4 v0, 0x0

    .line 150
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContentView:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

    .line 151
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    return-void
.end method

.method protected setContent(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;)Z
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;->equalsWith(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 129
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    if-eqz p1, :cond_2

    .line 132
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->onLayoutToLandscape()V

    .line 134
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContentView:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

    if-nez p0, :cond_1

    return v1

    .line 138
    :cond_1
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->setVisibility(I)V

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method protected setOnClickCloseButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)V
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    if-nez v0, :cond_0

    return-void

    .line 108
    :cond_0
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mOnClickCloseButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;

    .line 110
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContainerView$TutorialView;->mContentView:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;

    if-eqz p0, :cond_1

    .line 111
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->setOnClickCloseButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)V

    :cond_1
    return-void
.end method
