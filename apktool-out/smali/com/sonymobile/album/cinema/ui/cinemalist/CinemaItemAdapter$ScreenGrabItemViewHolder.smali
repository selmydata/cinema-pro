.class public Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;
.super Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;
.source "CinemaItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ScreenGrabItemViewHolder"
.end annotation


# instance fields
.field public final number_of_items:Landroid/widget/TextView;

.field public final thumbnail:Landroid/widget/ImageView;


# direct methods
.method private constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 329
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;-><init>(Landroid/view/View;)V

    .line 331
    sget v0, Lcom/sonymobile/album/cinema/R$id;->img_thumbnail:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 332
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_number_of_items:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->number_of_items:Landroid/widget/TextView;

    return-void
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;
    .locals 3

    .line 324
    new-instance v0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;

    sget v1, Lcom/sonymobile/album/cinema/R$layout;->list_item_cinema_screen_grab:I

    const/4 v2, 0x0

    .line 325
    invoke-virtual {p0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method


# virtual methods
.method public onBindListener(Landroid/view/View$OnTouchListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 340
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onUnbindListener()V
    .locals 1

    .line 346
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$ScreenGrabItemViewHolder;->itemView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
