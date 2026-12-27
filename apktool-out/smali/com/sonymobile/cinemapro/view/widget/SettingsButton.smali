.class public Lcom/sonymobile/cinemapro/view/widget/SettingsButton;
.super Landroid/widget/FrameLayout;
.source "SettingsButton.java"


# static fields
.field private static final STYLE_ONE_LINE:I = 0x0

.field private static final STYLE_TWO_LINE:I = 0x1


# instance fields
.field private mStyle:I

.field private mTitle:Ljava/lang/String;

.field private mTitleTextView:Landroid/widget/TextView;

.field private mValue:Ljava/lang/String;

.field private mValueId:I

.field private mValueTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 35
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 50
    sget-object v0, Lcom/sonymobile/cinemapro/R$styleable;->SettingsButton:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x1

    .line 51
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mTitle:Ljava/lang/String;

    const/4 p2, 0x2

    .line 52
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mValue:Ljava/lang/String;

    const/4 p2, 0x0

    .line 53
    invoke-virtual {p1, p2, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mStyle:I

    const/4 v0, 0x3

    .line 54
    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mValueId:I

    .line 55
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method protected onFinishInflate()V
    .locals 2

    .line 60
    invoke-super {p0}, Landroid/widget/FrameLayout;->onFinishInflate()V

    .line 61
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mStyle:I

    if-nez v0, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c00c3

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_0

    .line 64
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c00c4

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    :goto_0
    const v0, 0x7f09022e

    .line 66
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mTitleTextView:Landroid/widget/TextView;

    const v0, 0x7f090267

    .line 67
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mValueTextView:Landroid/widget/TextView;

    .line 68
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mValueId:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setId(I)V

    .line 70
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mTitleTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mValueTextView:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mValue:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTextColorEnabled(Z)V
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mValueTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 90
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz p1, :cond_0

    const p1, 0x7f06004a

    goto :goto_0

    :cond_0
    const p1, 0x7f06004b

    .line 93
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    .line 90
    invoke-virtual {v1, p1, p0}, Landroid/content/res/Resources;->getColorStateList(ILandroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_1
    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mTitle:Ljava/lang/String;

    .line 76
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mTitleTextView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 77
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mValue:Ljava/lang/String;

    .line 83
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SettingsButton;->mValueTextView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    .line 84
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
