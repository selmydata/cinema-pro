.class public Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;
.super Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;
.source "ScreenGrabPagerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;",
        "Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private final mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;


# direct methods
.method public constructor <init>(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;)V
    .locals 1

    .line 34
    const-class v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;-><init>(Ljava/lang/Class;)V

    .line 35
    new-instance v0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemAdapterCallback;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItemAdapterCallback;-><init>()V

    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->setCallback(Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter$Callback;)V

    .line 37
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    return-void
.end method


# virtual methods
.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 26
    check-cast p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->onBindViewHolder(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;I)V
    .locals 1

    .line 53
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;

    .line 55
    iget-object v0, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;->thumbnail:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    iget-object p2, p2, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabItem;->uri:Landroid/net/Uri;

    invoke-virtual {v0, p2}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setImageUri(Landroid/net/Uri;)V

    .line 56
    iget-object p2, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;->thumbnail:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->mStateChangedListener:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;

    invoke-virtual {p2, p0}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->setOnStateChangedListener(Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView$OnStateChangedListener;)V

    .line 57
    iget-object p0, p1, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;->thumbnail:Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lcom/sonymobile/album/cinema/common/widget/ScreenGrabCustomImageView;->scrollTo(II)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 26
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;

    move-result-object p0

    return-object p0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/sonymobile/album/cinema/ui/screengrab/ScreenGrabPagerAdapter$ScreenGrabItemViewHolder;

    move-result-object p0

    return-object p0
.end method
