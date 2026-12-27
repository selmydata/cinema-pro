.class public Lcom/sonymobile/album/cinema/ui/common/Thumbnail;
.super Landroid/graphics/drawable/DrawableWrapper;
.source "Thumbnail.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;


# instance fields
.field public final corrupted:Z

.field private final size:I


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable;IZ)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;-><init>(Landroid/graphics/drawable/Drawable;)V

    .line 27
    iput p2, p0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->size:I

    .line 28
    iput-boolean p3, p0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->corrupted:Z

    return-void
.end method


# virtual methods
.method public size()I
    .locals 0

    .line 33
    iget p0, p0, Lcom/sonymobile/album/cinema/ui/common/Thumbnail;->size:I

    return p0
.end method
