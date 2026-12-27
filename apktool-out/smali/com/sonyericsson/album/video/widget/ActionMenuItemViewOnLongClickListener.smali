.class public Lcom/sonyericsson/album/video/widget/ActionMenuItemViewOnLongClickListener;
.super Ljava/lang/Object;
.source "ActionMenuItemViewOnLongClickListener.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field private final mText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/sonyericsson/album/video/widget/ActionMenuItemViewOnLongClickListener;->mText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 9

    const/4 v0, 0x2

    .line 42
    new-array v1, v0, [I

    .line 43
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 44
    invoke-virtual {p1, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 45
    invoke-virtual {p1, v2}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 47
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 48
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    .line 49
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    const/4 v6, 0x1

    .line 50
    aget v7, v1, v6

    div-int/lit8 v8, v5, 0x2

    add-int/2addr v7, v8

    const/4 v8, 0x0

    .line 51
    aget v1, v1, v8

    div-int/2addr v4, v0

    add-int/2addr v1, v4

    .line 52
    invoke-virtual {p1}, Landroid/view/View;->getLayoutDirection()I

    move-result p1

    if-nez p1, :cond_0

    .line 53
    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int v1, p1, v1

    .line 56
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/widget/ActionMenuItemViewOnLongClickListener;->mText:Ljava/lang/String;

    invoke-static {v3, p0, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 57
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result p1

    if-ge v7, p1, :cond_1

    const p1, 0x800035

    .line 59
    invoke-virtual {p0, p1, v1, v5}, Landroid/widget/Toast;->setGravity(III)V

    goto :goto_0

    :cond_1
    const/16 p1, 0x51

    .line 62
    invoke-virtual {p0, p1, v8, v5}, Landroid/widget/Toast;->setGravity(III)V

    .line 64
    :goto_0
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return v6
.end method
