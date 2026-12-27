.class public Lcom/sonyericsson/album/video/widget/CombinationActionbarView;
.super Landroid/view/ViewGroup;
.source "CombinationActionbarView.java"


# instance fields
.field private final mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

.field private final mMainImageView:Landroid/widget/ImageView;

.field private final mMainLayout:Landroid/widget/FrameLayout;

.field private final mRootLayout:Landroid/widget/LinearLayout;

.field private final mSubImageView:Landroid/widget/ImageView;

.field private final mSubLayout:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, p1, v0}, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, p2, v0}, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 47
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    if-eqz p1, :cond_0

    .line 52
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    .line 53
    sget p3, Lcom/sonyericsson/album/video/R$layout;->combination_actionbar_view:I

    const/4 v0, 0x1

    invoke-virtual {p2, p3, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    .line 55
    sget p2, Lcom/sonyericsson/album/video/R$id;->combination_action_bar_root:I

    invoke-virtual {p0, p2}, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mRootLayout:Landroid/widget/LinearLayout;

    .line 57
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/sonyericsson/album/video/R$drawable;->combination_actionbar_border:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    .line 60
    sget p1, Lcom/sonyericsson/album/video/R$id;->sub_button:I

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mSubLayout:Landroid/widget/FrameLayout;

    .line 61
    sget p2, Lcom/sonyericsson/album/video/R$id;->sub_button_image:I

    .line 62
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mSubImageView:Landroid/widget/ImageView;

    .line 64
    sget p1, Lcom/sonyericsson/album/video/R$id;->main_button:I

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mMainLayout:Landroid/widget/FrameLayout;

    .line 65
    sget p2, Lcom/sonyericsson/album/video/R$id;->main_button_image:I

    .line 66
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mMainImageView:Landroid/widget/ImageView;

    return-void

    .line 49
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "context cannot be null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mRootLayout:Landroid/widget/LinearLayout;

    sub-int/2addr p4, p2

    sub-int/2addr p5, p3

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1, p4, p5}, Landroid/widget/LinearLayout;->layout(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mRootLayout:Landroid/widget/LinearLayout;

    .line 72
    iget-object v1, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mSubLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    .line 73
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 76
    :cond_0
    invoke-virtual {p0, v0, p1, p2}, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->measureChild(Landroid/view/View;II)V

    .line 77
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->setMeasuredDimension(II)V

    return-void
.end method

.method public setBackgroundEnable(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 130
    iget-object p1, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mRootLayout:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mBackgroundDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 132
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mRootLayout:Landroid/widget/LinearLayout;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method

.method public setLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 107
    iget-object v0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mMainLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 108
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mSubLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_0
    return-void
.end method

.method public setMainClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 101
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mMainLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setMainDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mMainImageView:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setMainVisibility(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 122
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mMainLayout:Landroid/widget/FrameLayout;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    .line 124
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mMainLayout:Landroid/widget/FrameLayout;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public setSubClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 95
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mSubLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method

.method public setSubDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mSubImageView:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setSubVisibility(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 114
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mSubLayout:Landroid/widget/FrameLayout;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    goto :goto_0

    .line 116
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/CombinationActionbarView;->mSubLayout:Landroid/widget/FrameLayout;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method
