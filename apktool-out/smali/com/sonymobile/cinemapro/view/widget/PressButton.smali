.class public Lcom/sonymobile/cinemapro/view/widget/PressButton;
.super Landroidx/appcompat/widget/AppCompatButton;
.source "PressButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;
    }
.end annotation


# instance fields
.field private mIsPressed:Z

.field private mOnPressButtonEventListener:Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 44
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/PressButton;->mIsPressed:Z

    return-void
.end method


# virtual methods
.method protected dispatchSetPressed(Z)V
    .locals 1

    .line 58
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatButton;->dispatchSetPressed(Z)V

    .line 60
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/PressButton;->mIsPressed:Z

    .line 62
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/PressButton;->mOnPressButtonEventListener:Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;

    if-eqz v0, :cond_0

    .line 63
    invoke-interface {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;->onPress(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method

.method public performClick()Z
    .locals 1

    .line 70
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/PressButton;->mIsPressed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/PressButton;->mOnPressButtonEventListener:Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;

    if-eqz v0, :cond_0

    .line 71
    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;->onClick(Landroid/view/View;)V

    .line 73
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatButton;->performClick()Z

    move-result p0

    return p0
.end method

.method public setOnPressButtonEventListener(Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/PressButton;->mOnPressButtonEventListener:Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 83
    :goto_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setClickable(Z)V

    return-void
.end method
