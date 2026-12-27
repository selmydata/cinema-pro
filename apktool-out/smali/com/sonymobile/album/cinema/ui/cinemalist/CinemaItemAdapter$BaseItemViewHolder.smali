.class public abstract Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter$BaseItemViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "CinemaItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaItemAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x40c
    name = "BaseItemViewHolder"
.end annotation


# instance fields
.field public loader:Lcom/sonymobile/album/cinema/common/app/LazyLoader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
            "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 399
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    return-void
.end method
