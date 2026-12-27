.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "UriData"
.end annotation


# instance fields
.field private final mDisplayName:Ljava/lang/String;

.field private final mId:J

.field private final mMediaType:I

.field private final mMimeType:Ljava/lang/String;

.field private final mOrientation:I

.field private final mUri:Landroid/net/Uri;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDisplayName(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mDisplayName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMediaType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mMediaType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMimeType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mMimeType:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUri(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Landroid/net/Uri;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mUri:Landroid/net/Uri;

    return-object p0
.end method

.method constructor <init>(Landroid/net/Uri;JILjava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 359
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 360
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mUri:Landroid/net/Uri;

    .line 361
    iput-wide p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mId:J

    .line 362
    iput p4, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mMediaType:I

    .line 363
    iput-object p5, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mMimeType:Ljava/lang/String;

    .line 364
    iput-object p6, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mDisplayName:Ljava/lang/String;

    .line 365
    iput p7, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mOrientation:I

    return-void
.end method


# virtual methods
.method getThumbnailKey()Ljava/lang/String;
    .locals 2

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mDisplayName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->mOrientation:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
