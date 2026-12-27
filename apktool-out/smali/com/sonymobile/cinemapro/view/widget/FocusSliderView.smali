.class public Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;
.super Landroid/widget/FrameLayout;
.source "FocusSliderView.java"


# instance fields
.field private mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

.field private mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

.field private mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

.field private mFrame:Landroid/view/View;

.field private mImpl:Landroid/view/View;

.field private mLabelSeekBar1st:Landroid/widget/SeekBar;

.field private mLabelSeekBar2nd:Landroid/widget/SeekBar;

.field private mPullFocusButton1st:Landroid/widget/Button;

.field private mPullFocusButton2nd:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method


# virtual methods
.method public changeFocusRangeDisplay(ZZ)V
    .locals 4

    .line 118
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setEnabled(Z)V

    .line 120
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar1st:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 121
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar2nd:Landroid/widget/SeekBar;

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 123
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mPullFocusButton1st:Landroid/widget/Button;

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 124
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mPullFocusButton2nd:Landroid/widget/Button;

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    move p2, v1

    goto :goto_3

    :cond_3
    move p2, v2

    :goto_3
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setVisibility(I)V

    .line 125
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    if-eqz p1, :cond_4

    move v0, v1

    goto :goto_4

    :cond_4
    move v0, v2

    :goto_4
    invoke-virtual {p2, v0}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setVisibility(I)V

    .line 126
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    if-eqz p1, :cond_5

    goto :goto_5

    :cond_5
    move v1, v2

    :goto_5
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setVisibility(I)V

    return-void
.end method

.method public getFocusMax()I
    .locals 0

    .line 142
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMax()I

    move-result p0

    return p0
.end method

.method public getFocusMin()I
    .locals 0

    .line 138
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getMin()I

    move-result p0

    return p0
.end method

.method public getFocusProgress()I
    .locals 0

    .line 134
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result p0

    return p0
.end method

.method protected onFinishInflate()V
    .locals 5

    .line 61
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 62
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c00c1

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f090276

    .line 63
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFrame:Landroid/view/View;

    const v0, 0x7f090277

    .line 64
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mImpl:Landroid/view/View;

    const v0, 0x7f0901d4

    .line 65
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar1st:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    .line 66
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const v0, 0x7f0901d5

    .line 67
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar2nd:Landroid/widget/SeekBar;

    .line 68
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    const v0, 0x7f0901d3

    .line 69
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/SliderView;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    const v0, 0x7f0900f5

    .line 70
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mPullFocusButton1st:Landroid/widget/Button;

    .line 71
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 72
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10027d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const v3, 0x7f100201

    .line 71
    invoke-virtual {v1, v3, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    const v0, 0x7f0900f6

    .line 74
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mPullFocusButton2nd:Landroid/widget/Button;

    .line 75
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 76
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f10027e

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 75
    invoke-virtual {v1, v3, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    const v0, 0x7f090098

    .line 78
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    const v0, 0x7f090099

    .line 79
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/PressButton;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 84
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 85
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFrame:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    const/high16 p2, -0x80000000

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    .line 86
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFrame:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 87
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mImpl:Landroid/view/View;

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method public setFocusFarPressed(Ljava/lang/Boolean;)V
    .locals 0

    .line 166
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setPressed(Z)V

    return-void
.end method

.method public setFocusLabelPosition1st(I)V
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar1st:Landroid/widget/SeekBar;

    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method public setFocusLabelPosition2nd(I)V
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar2nd:Landroid/widget/SeekBar;

    invoke-virtual {p0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method public setFocusNearPressed(Ljava/lang/Boolean;)V
    .locals 0

    .line 170
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setPressed(Z)V

    return-void
.end method

.method public setFocusProgress(I)V
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    return-void
.end method

.method public setFocusRange(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;IZ)V
    .locals 4

    .line 99
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSelectable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v1

    .line 100
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setEnabled(Z)V

    .line 101
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    const/16 v2, 0x3e7

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setMax(I)V

    .line 102
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {v0, p2}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(I)V

    .line 104
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar1st:Landroid/widget/SeekBar;

    invoke-virtual {p2, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 105
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar1st:Landroid/widget/SeekBar;

    const/4 v0, 0x4

    if-eqz p1, :cond_1

    if-eqz p3, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v0

    :goto_1
    invoke-virtual {p2, v3}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 106
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar1st:Landroid/widget/SeekBar;

    invoke-virtual {p2, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 107
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar2nd:Landroid/widget/SeekBar;

    invoke-virtual {p2, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 108
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar2nd:Landroid/widget/SeekBar;

    if-eqz p1, :cond_2

    if-eqz p3, :cond_2

    move v3, v1

    goto :goto_2

    :cond_2
    move v3, v0

    :goto_2
    invoke-virtual {p2, v3}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 109
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mLabelSeekBar2nd:Landroid/widget/SeekBar;

    invoke-virtual {p2, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 111
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mPullFocusButton1st:Landroid/widget/Button;

    if-eqz p1, :cond_3

    if-eqz p3, :cond_3

    move v2, v1

    goto :goto_3

    :cond_3
    move v2, v0

    :goto_3
    invoke-virtual {p2, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 112
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mPullFocusButton2nd:Landroid/widget/Button;

    if-eqz p1, :cond_4

    if-eqz p3, :cond_4

    move p3, v1

    goto :goto_4

    :cond_4
    move p3, v0

    :goto_4
    invoke-virtual {p2, p3}, Landroid/widget/Button;->setVisibility(I)V

    .line 113
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    if-eqz p1, :cond_5

    move p3, v1

    goto :goto_5

    :cond_5
    move p3, v0

    :goto_5
    invoke-virtual {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setVisibility(I)V

    .line 114
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    if-eqz p1, :cond_6

    goto :goto_6

    :cond_6
    move v1, v0

    :goto_6
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setVisibility(I)V

    return-void
.end method

.method public setOnFocusFarPressListener(Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;)V
    .locals 0

    .line 158
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonFar:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setOnPressButtonEventListener(Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;)V

    return-void
.end method

.method public setOnFocusNearPressListener(Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;)V
    .locals 0

    .line 162
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusButtonNear:Lcom/sonymobile/cinemapro/view/widget/PressButton;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/PressButton;->setOnPressButtonEventListener(Lcom/sonymobile/cinemapro/view/widget/PressButton$OnPressButtonEventListener;)V

    return-void
.end method

.method public setOnPullFocus1stClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 150
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mPullFocusButton1st:Landroid/widget/Button;

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnPullFocus2ndClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mPullFocusButton2nd:Landroid/widget/Button;

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
    .locals 0

    .line 146
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/FocusSliderView;->mFocusSeekBar:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method
