.class Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;
.super Landroid/widget/ArrayAdapter;
.source "SingleChoiceDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SingleChoiceListAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Landroid/util/Pair<",
        "Ljava/lang/String;",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# instance fields
.field private mIndicatorVisibility:Z

.field private mInflater:Landroid/view/LayoutInflater;


# direct methods
.method private constructor <init>(Landroid/content/Context;ZLjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Z",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 222
    invoke-direct {p0, p1, v0, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 224
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 226
    iput-boolean p2, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;->mIndicatorVisibility:Z

    return-void
.end method

.method public static create(Landroid/content/Context;[Ljava/lang/String;[IZ)Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;
    .locals 6

    .line 203
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 205
    array-length v1, p1

    array-length v2, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 208
    array-length v3, p1

    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x0

    if-lt v3, v2, :cond_0

    aget-object v3, p1, v2

    goto :goto_1

    :cond_0
    move-object v3, v4

    .line 209
    :goto_1
    array-length v5, p2

    add-int/lit8 v5, v5, -0x1

    if-lt v5, v2, :cond_1

    aget v4, p2, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 210
    :cond_1
    invoke-static {v3, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 213
    :cond_2
    new-instance p1, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;

    invoke-direct {p1, p0, p3, v0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;-><init>(Landroid/content/Context;ZLjava/util/List;)V

    return-object p1
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 234
    iget-object p2, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;->mInflater:Landroid/view/LayoutInflater;

    sget v0, Lcom/sonymobile/album/cinema/R$layout;->common_dialog_single_choice:I

    const/4 v1, 0x0

    .line 235
    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 238
    :cond_0
    move-object p3, p2

    check-cast p3, Landroid/widget/CheckedTextView;

    .line 240
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/util/Pair;

    if-eqz p1, :cond_1

    .line 243
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p3, v0}, Landroid/widget/CheckedTextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    :cond_1
    iget-boolean v0, p0, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;->mIndicatorVisibility:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 247
    invoke-virtual {p3, v1}, Landroid/widget/CheckedTextView;->setCheckMarkDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    if-eqz p1, :cond_3

    .line 250
    iget-object v0, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v0, :cond_3

    .line 251
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/dialog/SingleChoiceDialogFragment$SingleChoiceListAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 253
    invoke-virtual {p3, p0, v1, v1, v1}, Landroid/widget/CheckedTextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 255
    invoke-virtual {p3}, Landroid/widget/CheckedTextView;->getPaddingStart()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/CheckedTextView;->setCompoundDrawablePadding(I)V

    :cond_3
    return-object p2
.end method
