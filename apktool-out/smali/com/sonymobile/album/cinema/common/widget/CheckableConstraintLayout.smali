.class public Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;
.super Landroidx/constraintlayout/widget/ConstraintLayout;
.source "CheckableConstraintLayout.java"

# interfaces
.implements Landroid/widget/Checkable;


# static fields
.field private static final STATE_CHECKED:[I


# instance fields
.field private mIsChecked:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x10100a0

    .line 20
    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->STATE_CHECKED:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->mIsChecked:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->mIsChecked:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 22
    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->mIsChecked:Z

    return-void
.end method


# virtual methods
.method public isChecked()Z
    .locals 0

    .line 65
    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->mIsChecked:Z

    return p0
.end method

.method protected onCreateDrawableState(I)[I
    .locals 0

    add-int/lit8 p1, p1, 0x1

    .line 40
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->onCreateDrawableState(I)[I

    move-result-object p1

    .line 41
    iget-boolean p0, p0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->mIsChecked:Z

    if-eqz p0, :cond_0

    .line 42
    sget-object p0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->STATE_CHECKED:[I

    invoke-static {p1, p0}, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->mergeDrawableStates([I[I)[I

    :cond_0
    return-object p1
.end method

.method public setChecked(Z)V
    .locals 1

    .line 50
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->mIsChecked:Z

    if-eq p1, v0, :cond_0

    .line 51
    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->mIsChecked:Z

    .line 52
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->refreshDrawableState()V

    :cond_0
    return-void
.end method

.method public toggle()V
    .locals 1

    .line 59
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->mIsChecked:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;->setChecked(Z)V

    return-void
.end method
