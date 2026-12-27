.class public Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;
.super Landroid/widget/FrameLayout;
.source "TouchAutoFocusView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;
    }
.end annotation


# static fields
.field private static final FOCUS_LOCK_TIME_MILLIS:I = 0x3e8


# instance fields
.field private mIsAf:Z

.field private mListener:Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;

.field private mPosition:Landroid/graphics/Rect;

.field private mPreviewHeight:I

.field private mPreviewWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 45
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 46
    sget-object v0, Lcom/sonymobile/cinemapro/R$styleable;->TouchAutoFocusView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    .line 47
    invoke-virtual {p1, p2, p2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mIsAf:Z

    .line 48
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private contains(II)Z
    .locals 1

    .line 154
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 155
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 156
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p0

    return p0
.end method

.method private getPosition(Landroid/view/MotionEvent;)Landroid/graphics/Rect;
    .locals 4

    .line 111
    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    .line 113
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mIsAf:Z

    if-eqz p1, :cond_3

    .line 114
    iget p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPreviewWidth:I

    div-int/lit8 p1, p1, 0x6

    div-int/lit8 p1, p1, 0x2

    .line 116
    iget v1, v0, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, p1

    if-gez v1, :cond_0

    .line 117
    iput p1, v0, Landroid/graphics/Point;->x:I

    .line 119
    :cond_0
    iget v1, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, p1

    if-gez v1, :cond_1

    .line 120
    iput p1, v0, Landroid/graphics/Point;->y:I

    .line 122
    :cond_1
    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPreviewWidth:I

    sub-int v3, v2, p1

    if-le v1, v3, :cond_2

    sub-int/2addr v2, p1

    .line 123
    iput v2, v0, Landroid/graphics/Point;->x:I

    .line 125
    :cond_2
    iget v1, v0, Landroid/graphics/Point;->y:I

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPreviewHeight:I

    sub-int v2, p0, p1

    if-le v1, v2, :cond_4

    sub-int/2addr p0, p1

    .line 126
    iput p0, v0, Landroid/graphics/Point;->y:I

    goto :goto_0

    .line 129
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f07018c

    .line 130
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    div-int/lit8 p1, p0, 0x2

    .line 132
    :cond_4
    :goto_0
    new-instance p0, Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, p1

    iget v2, v0, Landroid/graphics/Point;->y:I

    sub-int/2addr v2, p1

    iget v3, v0, Landroid/graphics/Point;->x:I

    add-int/2addr v3, p1

    iget v0, v0, Landroid/graphics/Point;->y:I

    add-int/2addr v0, p1

    invoke-direct {p0, v1, v2, v3, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method private setFocusImage(I)V
    .locals 5

    .line 137
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPosition:Landroid/graphics/Rect;

    if-nez v0, :cond_0

    return-void

    .line 140
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->removeChild()V

    .line 141
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 145
    :cond_1
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 146
    invoke-virtual {v0, p1}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 147
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 148
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPosition:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPosition:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPosition:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v3

    .line 149
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPosition:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v3, v4

    .line 148
    invoke-virtual {v1, p1, v0, v2, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 150
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 92
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mListener:Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eq v0, v1, :cond_0

    .line 93
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x6

    if-ne v0, v2, :cond_3

    .line 94
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-direct {p0, v0, v2}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 95
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mIsAf:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPosition:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x0

    .line 96
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPosition:Landroid/graphics/Rect;

    .line 97
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->removeChild()V

    .line 98
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mListener:Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;->onTouch(Landroid/graphics/Rect;)V

    goto :goto_1

    .line 100
    :cond_1
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->getPosition(Landroid/view/MotionEvent;)Landroid/graphics/Rect;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPosition:Landroid/graphics/Rect;

    .line 102
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mIsAf:Z

    if-eqz p1, :cond_2

    const p1, 0x7f0800a9

    goto :goto_0

    :cond_2
    const p1, 0x7f0800e7

    .line 101
    :goto_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setFocusImage(I)V

    .line 104
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mListener:Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPosition:Landroid/graphics/Rect;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;->onTouch(Landroid/graphics/Rect;)V

    :cond_3
    :goto_1
    return v1
.end method

.method public removeChild()V
    .locals 2

    const/4 v0, 0x0

    .line 84
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 85
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->removeViewAt(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setCallback(Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mListener:Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$PreviewTouchListener;

    return-void
.end method

.method public setLockFocusImage(Z)V
    .locals 2

    if-eqz p1, :cond_0

    const p1, 0x7f0800e8

    .line 67
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->setFocusImage(I)V

    .line 68
    new-instance p1, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$1;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;)V

    .line 74
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v0, 0x3e8

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 76
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->removeChild()V

    :goto_0
    return-void
.end method

.method public setPreviewSize(II)V
    .locals 0

    .line 163
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPreviewWidth:I

    .line 164
    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/TouchAutoFocusView;->mPreviewHeight:I

    return-void
.end method
