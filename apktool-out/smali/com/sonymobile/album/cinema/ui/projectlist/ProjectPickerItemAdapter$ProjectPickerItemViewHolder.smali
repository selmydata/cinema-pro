.class public Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ProjectPickerItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ProjectPickerItemViewHolder"
.end annotation


# instance fields
.field public final new_project_layout:Landroid/view/View;

.field public final number_of_clips:Landroid/widget/TextView;

.field public final project_layout:Landroid/view/View;

.field public final project_name:Landroid/widget/TextView;

.field public final thumbnail:Landroid/widget/ImageView;

.field private thumbnailLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;)Lcom/sonymobile/album/cinema/common/app/LazyLoader;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->thumbnailLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputthumbnailLoader(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->thumbnailLoader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    return-void
.end method

.method private constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 218
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 220
    sget v0, Lcom/sonymobile/album/cinema/R$id;->img_thumbnail:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 221
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_project_name:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->project_name:Landroid/widget/TextView;

    .line 222
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_number_of_clips:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->number_of_clips:Landroid/widget/TextView;

    .line 223
    sget v0, Lcom/sonymobile/album/cinema/R$id;->project_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->project_layout:Landroid/view/View;

    .line 224
    sget v0, Lcom/sonymobile/album/cinema/R$id;->new_project_layout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->new_project_layout:Landroid/view/View;

    return-void
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;
    .locals 3

    .line 213
    new-instance v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;

    sget v1, Lcom/sonymobile/album/cinema/R$layout;->list_item_project_picker:I

    const/4 v2, 0x0

    .line 214
    invoke-virtual {p0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method


# virtual methods
.method public onBindListener(Landroid/view/View$OnTouchListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 232
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onUnbindListener()V
    .locals 1

    .line 238
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectPickerItemAdapter$ProjectPickerItemViewHolder;->itemView:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
