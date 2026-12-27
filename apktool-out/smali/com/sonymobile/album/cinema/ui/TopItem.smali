.class Lcom/sonymobile/album/cinema/ui/TopItem;
.super Ljava/lang/Object;
.source "TopItem.java"


# instance fields
.field private mBitmap:Landroid/graphics/Bitmap;

.field private mCount:I

.field private mId:J

.field private mMimeType:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBitmap()Landroid/graphics/Bitmap;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/TopItem;->mBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public getCount()I
    .locals 0

    .line 21
    iget p0, p0, Lcom/sonymobile/album/cinema/ui/TopItem;->mCount:I

    return p0
.end method

.method public getId()J
    .locals 2

    .line 29
    iget-wide v0, p0, Lcom/sonymobile/album/cinema/ui/TopItem;->mId:J

    return-wide v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/TopItem;->mMimeType:Ljava/lang/String;

    return-object p0
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/TopItem;->mBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setCount(I)V
    .locals 0

    .line 25
    iput p1, p0, Lcom/sonymobile/album/cinema/ui/TopItem;->mCount:I

    return-void
.end method

.method public setId(J)V
    .locals 0

    .line 33
    iput-wide p1, p0, Lcom/sonymobile/album/cinema/ui/TopItem;->mId:J

    return-void
.end method

.method public setMimeType(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/TopItem;->mMimeType:Ljava/lang/String;

    return-void
.end method
