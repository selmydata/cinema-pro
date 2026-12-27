.class public Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;
.super Landroidx/appcompat/widget/AppCompatImageButton;
.source "CheckableImageButton.java"

# interfaces
.implements Landroid/widget/Checkable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton$OnCheckedChangedListener;
    }
.end annotation


# static fields
.field private static final STATE_CHECKED:[I


# instance fields
.field private mIsChecked:Z

.field private mOnCheckedChangedListener:Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton$OnCheckedChangedListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x10100a0

    .line 34
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->STATE_CHECKED:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatImageButton;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 36
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mIsChecked:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 36
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mIsChecked:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 36
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mIsChecked:Z

    return-void
.end method


# virtual methods
.method public isChecked()Z
    .locals 0

    .line 91
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mIsChecked:Z

    return p0
.end method

.method public onCreateDrawableState(I)[I
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 63
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageButton;->onCreateDrawableState(I)[I

    move-result-object p1

    .line 64
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 65
    sget-object p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->STATE_CHECKED:[I

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mergeDrawableStates([I[I)[I

    :cond_0
    return-object p1
.end method

.method public performClick()Z
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->toggle()V

    .line 57
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageButton;->performClick()Z

    move-result p0

    return p0
.end method

.method public setChecked(Z)V
    .locals 1

    .line 73
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mIsChecked:Z

    if-eq p1, v0, :cond_0

    .line 74
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mIsChecked:Z

    .line 75
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->refreshDrawableState()V

    .line 76
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mOnCheckedChangedListener:Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton$OnCheckedChangedListener;

    if-eqz v0, :cond_0

    .line 77
    invoke-interface {v0, p0, p1}, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton$OnCheckedChangedListener;->onCheckedChanged(Landroid/widget/Checkable;Z)V

    :cond_0
    return-void
.end method

.method public setOnCheckedChangedListener(Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton$OnCheckedChangedListener;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mOnCheckedChangedListener:Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton$OnCheckedChangedListener;

    return-void
.end method

.method public toggle()V
    .locals 1

    .line 85
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->mIsChecked:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/CheckableImageButton;->setChecked(Z)V

    return-void
.end method
