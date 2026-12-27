.class public Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ScreenGrabListAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ScreenGrabItemViewHolder"
.end annotation


# instance fields
.field public final flag:Landroid/widget/ImageView;

.field public final frame:Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;

.field private loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation
.end field

.field public final selection_order:Landroid/widget/TextView;

.field public final thumbnail:Landroid/widget/ImageView;


# direct methods
.method static bridge synthetic -$$Nest$fgetloader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputloader(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 168
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 170
    move-object v0, p1

    check-cast v0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->frame:Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;

    .line 171
    sget v0, Lcom/sonymobile/album/cinema/R$id;->img_thumbnail:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 172
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_selection_order:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->selection_order:Landroid/widget/TextView;

    .line 173
    sget v0, Lcom/sonymobile/album/cinema/R$id;->img_flag:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->flag:Landroid/widget/ImageView;

    return-void
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;
    .locals 3

    .line 177
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;

    sget v1, Lcom/sonymobile/album/cinema/R$layout;->list_item_screen_grab:I

    const/4 v2, 0x0

    .line 178
    invoke-virtual {p0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method


# virtual methods
.method public onBindListener(Landroid/view/View$OnTouchListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 186
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 187
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0, p3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public onUnbindListener()V
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->itemView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabListAdapter$ScreenGrabItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method
