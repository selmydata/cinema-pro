.class public Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;
.super Lcom/sonymobile/album/cinema/common/app/LazyLoader;
.source "VideoThumbnailLoader.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
        "Lcom/sonymobile/album/cinema/ui/common/Thumbnail;",
        ">;"
    }
.end annotation


# instance fields
.field private final mSize:I

.field private final mUri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/content/Context;JI)V
    .locals 1

    .line 32
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_VIDEOS:Landroid/net/Uri;

    invoke-static {v0, p2, p3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p0, p1, p2, p4}, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;-><init>(Landroid/content/Context;)V

    .line 38
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;->mUri:Landroid/net/Uri;

    .line 39
    iput p3, p0, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;->mSize:I

    return-void
.end method


# virtual methods
.method protected doInBackground()Lcom/sonymobile/album/cinema/ui/common/Thumbnail;
    .locals 3

    .line 46
    :try_start_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;->mUri:Landroid/net/Uri;

    iget v2, p0, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;->mSize:I

    invoke-static {v0, v1, v2}, Lcom/sonymobile/album/cinema/util/ThumbnailUtils;->getVideoThumbnail(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    .line 51
    new-instance v1, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v2, p0, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 52
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    move-result p0

    div-int/lit16 p0, p0, 0x400

    const/4 v0, 0x0

    invoke-direct {v1, v2, p0, v0}, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;-><init>(Landroid/graphics/drawable/Drawable;IZ)V

    return-object v1

    .line 54
    :cond_0
    new-instance v0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;->getContext()Landroid/content/Context;

    move-result-object p0

    sget v1, Lcom/sonymobile/album/cinema/R$drawable;->cine_arch_thumb_corrupted_icn:I

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, v1}, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;-><init>(Landroid/graphics/drawable/Drawable;IZ)V

    return-object v0
.end method

.method protected bridge synthetic doInBackground()Ljava/lang/Object;
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/common/VideoThumbnailLoader;->doInBackground()Lcom/sonymobile/album/cinema/ui/common/Thumbnail;

    move-result-object p0

    return-object p0
.end method
