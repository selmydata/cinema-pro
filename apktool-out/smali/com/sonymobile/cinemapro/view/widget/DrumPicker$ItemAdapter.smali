.class Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "DrumPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/DrumPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ItemAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private mCenterPosition:I

.field private mContentDescriptionItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mDisplayItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mDrumPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

.field private mEnabled:Z

.field private mEnabledItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mInflater:Landroid/view/LayoutInflater;

.field private mMarkedPosition:I

.field private final mOnClickListener:Landroid/view/View$OnClickListener;

.field private mRowCount:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmCenterPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mCenterPosition:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mDrumPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEnabledItemList(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mEnabledItemList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRowCount(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mRowCount:I

    return p0
.end method

.method constructor <init>(Landroid/content/Context;Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 571
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x0

    .line 565
    iput v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mMarkedPosition:I

    .line 568
    iput v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mCenterPosition:I

    .line 572
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 573
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method getEnabledItemList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 682
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mEnabledItemList:Ljava/util/List;

    return-object p0
.end method

.method public getItemCount()I
    .locals 0

    .line 651
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mDisplayItems:Ljava/util/List;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_0
    return p0
.end method

.method getMarkedItemPosition()I
    .locals 0

    .line 678
    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mMarkedPosition:I

    return p0
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 578
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 579
    instance-of v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    if-eqz v0, :cond_0

    .line 580
    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mDrumPicker:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    :cond_0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 557
    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->onBindViewHolder(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;I)V
    .locals 3

    .line 594
    iget-object v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->itemView:Landroid/view/View;

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mEnabled:Z

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 595
    iget-object v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 596
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mCenterPosition:I

    if-ne p2, v0, :cond_0

    iget-object v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 598
    :cond_0
    iget-object v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 599
    iget-object v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->text:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mDisplayItems:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 600
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mContentDescriptionItems:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 601
    iget-object v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->itemView:Landroid/view/View;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mContentDescriptionItems:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 603
    :cond_1
    iget-object v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->indicator:Landroid/widget/ImageView;

    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mMarkedPosition:I

    const/4 v2, 0x0

    if-ne p2, v1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    const/4 v1, 0x4

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 604
    iget v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mCenterPosition:I

    if-ne p2, v0, :cond_3

    const/4 v2, 0x1

    :cond_3
    iput-boolean v2, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->isSelected:Z

    .line 605
    iget-object p1, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->itemView:Landroid/view/View;

    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;

    invoke-direct {v0, p0, p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 557
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;
    .locals 2

    .line 587
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c007d

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 588
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result p1

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mRowCount:I

    div-int/2addr p1, p0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 589
    new-instance p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;

    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;-><init>(Landroid/view/View;)V

    return-object p0
.end method

.method public bridge synthetic onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 557
    check-cast p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->onViewAttachedToWindow(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;)V

    return-void
.end method

.method public onViewAttachedToWindow(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;)V
    .locals 1

    .line 643
    iget-boolean v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->isSelected:Z

    if-eqz v0, :cond_0

    .line 644
    iget-object v0, p1, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 646
    :cond_0
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    return-void
.end method

.method setCenterPosition(I)V
    .locals 0

    .line 674
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mCenterPosition:I

    return-void
.end method

.method setEnabled(Z)V
    .locals 1

    .line 660
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mEnabled:Z

    const/4 p1, 0x0

    .line 661
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->getItemCount()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->notifyItemRangeChanged(II)V

    return-void
.end method

.method setItems(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;I)V"
        }
    .end annotation

    .line 666
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mDisplayItems:Ljava/util/List;

    .line 667
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mContentDescriptionItems:Ljava/util/List;

    .line 668
    iput p4, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mMarkedPosition:I

    .line 669
    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mEnabledItemList:Ljava/util/List;

    .line 670
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method setRowCount(I)V
    .locals 0

    .line 655
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->mRowCount:I

    .line 656
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->notifyDataSetChanged()V

    return-void
.end method
