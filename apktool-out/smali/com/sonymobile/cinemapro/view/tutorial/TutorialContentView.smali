.class public abstract Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;
.super Landroid/widget/RelativeLayout;
.source "TutorialContentView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;,
        Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;,
        Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialPageInfo;
    }
.end annotation


# instance fields
.field protected mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

.field private mOnClickCloseButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method protected notifyOnDoneClicked(Landroid/view/View;)V
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->mOnClickCloseButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;

    if-eqz p0, :cond_0

    .line 77
    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;->onClickCloseButton(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 68
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->notifyOnDoneClicked(Landroid/view/View;)V

    return-void
.end method

.method protected abstract onUpdateViewContent()V
.end method

.method protected final setContent(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->mContent:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$TutorialContent;

    .line 49
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->onUpdateViewContent()V

    return-void
.end method

.method protected final setOnClickCloseButtonListener(Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView;->mOnClickCloseButtonListener:Lcom/sonymobile/cinemapro/view/tutorial/TutorialContentView$OnClickCloseButtonListener;

    return-void
.end method
