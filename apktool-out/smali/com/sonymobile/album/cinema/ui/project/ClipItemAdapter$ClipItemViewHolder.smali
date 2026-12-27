.class public Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;
.super Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;
.source "ClipItemAdapter.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/widget/ItemClickHelper$Clickable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "ClipItemViewHolder"
.end annotation


# instance fields
.field public final capture_fps:Landroid/widget/TextView;

.field public final duration:Landroid/widget/TextView;

.field public final flag:Landroid/widget/ImageView;

.field public final frame:Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;

.field public final look:Landroid/widget/TextView;

.field public final selection_order:Landroid/widget/TextView;

.field public final taken_date:Landroid/widget/TextView;

.field public final thumbnail:Landroid/widget/ImageView;

.field public final title:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 472
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$BaseItemViewHolder;-><init>(Landroid/view/View;)V

    .line 474
    move-object v0, p1

    check-cast v0, Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->frame:Lcom/sonymobile/album/cinema/common/widget/CheckableConstraintLayout;

    .line 475
    sget v0, Lcom/sonymobile/album/cinema/R$id;->img_thumbnail:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->thumbnail:Landroid/widget/ImageView;

    .line 476
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_selection_order:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->selection_order:Landroid/widget/TextView;

    .line 477
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_title:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->title:Landroid/widget/TextView;

    .line 478
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_taken_date:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->taken_date:Landroid/widget/TextView;

    .line 479
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_duration:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->duration:Landroid/widget/TextView;

    .line 480
    sget v0, Lcom/sonymobile/album/cinema/R$id;->img_flag:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->flag:Landroid/widget/ImageView;

    .line 481
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_look:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->look:Landroid/widget/TextView;

    .line 482
    sget v0, Lcom/sonymobile/album/cinema/R$id;->txt_capture_fps:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->capture_fps:Landroid/widget/TextView;

    return-void
.end method

.method public static inflate(Landroid/content/Context;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;
    .locals 3

    .line 458
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 459
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 460
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->fontScale:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    .line 461
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->densityDpi:I

    .line 462
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    const/4 v2, 0x0

    if-gtz v1, :cond_1

    sget v1, Landroid/util/DisplayMetrics;->DENSITY_DEVICE_STABLE:I

    if-le p0, v1, :cond_0

    goto :goto_0

    .line 466
    :cond_0
    new-instance p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;

    sget v1, Lcom/sonymobile/album/cinema/R$layout;->list_item_clip:I

    .line 467
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;-><init>(Landroid/view/View;)V

    return-object p0

    .line 463
    :cond_1
    :goto_0
    new-instance p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;

    sget v1, Lcom/sonymobile/album/cinema/R$layout;->list_item_clip_for_large:I

    .line 464
    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;-><init>(Landroid/view/View;)V

    return-object p0
.end method


# virtual methods
.method public onBindListener(Landroid/view/View$OnTouchListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 489
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 490
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0, p3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public onUnbindListener()V
    .locals 2

    .line 495
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->itemView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 496
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemAdapter$ClipItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method
