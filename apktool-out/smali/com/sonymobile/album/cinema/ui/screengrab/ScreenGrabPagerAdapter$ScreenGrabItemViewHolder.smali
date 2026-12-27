.class public Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ScreenGrabPagerAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ScreenGrabItemViewHolder"
.end annotation


# instance fields
.field public final thumbnail:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;


# direct methods
.method private constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 66
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 68
    sget v0, Lcom/sonymobile/album/cinema/R$id;->img_thumbnail:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;->thumbnail:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    return-void
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;
    .locals 3

    .line 72
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;

    sget v1, Lcom/sonymobile/album/cinema/R$layout;->pager_item_screen_grab:I

    const/4 v2, 0x0

    .line 73
    invoke-virtual {p0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method


# virtual methods
.method public onBindListener(Landroid/view/View$OnTouchListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;->thumbnail:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onUnbindListener()V
    .locals 1

    .line 84
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;->thumbnail:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
