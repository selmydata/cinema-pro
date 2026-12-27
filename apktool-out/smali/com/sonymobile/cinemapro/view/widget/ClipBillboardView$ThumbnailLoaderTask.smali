.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ThumbnailLoaderTask"
.end annotation


# instance fields
.field private final mClipBillboardViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;",
            ">;"
        }
    .end annotation
.end field

.field private final mItemViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final mProjectName:Ljava/lang/String;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field private final mUriData:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;


# direct methods
.method static bridge synthetic -$$Nest$fgetmClipBillboardViewRef(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Ljava/lang/ref/WeakReference;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mClipBillboardViewRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmItemViewRef(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Ljava/lang/ref/WeakReference;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mItemViewRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProjectName(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mProjectName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUriData(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mUriData:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    return-object p0
.end method

.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Landroid/view/View;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 1

    .line 465
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 466
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mClipBillboardViewRef:Ljava/lang/ref/WeakReference;

    .line 467
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mItemViewRef:Ljava/lang/ref/WeakReference;

    .line 468
    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mUriData:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    .line 469
    iput-object p4, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 470
    iput-object p5, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mProjectName:Ljava/lang/String;

    return-void
.end method

.method private static getThumbnail(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .locals 4

    .line 512
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 513
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070132

    .line 514
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 515
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v2, 0x7f070130

    .line 516
    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    const/4 v2, 0x0

    .line 518
    :try_start_0
    new-instance v3, Landroid/util/Size;

    invoke-direct {v3, v1, p0}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v0, p1, v3, v2}, Landroid/content/ContentResolver;->loadThumbnail(Landroid/net/Uri;Landroid/util/Size;Landroid/os/CancellationSignal;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 520
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "ClipBillboardView: Couldn\'t load the thumbnail: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-object v2
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 475
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mClipBillboardViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    if-nez v0, :cond_0

    return-void

    .line 479
    :cond_0
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 485
    :cond_1
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mUriData:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmUri(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->getThumbnail(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 487
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;

    invoke-direct {v2, p0, v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 507
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ClipBillboardView: Couldn\'t decode the thumbnail: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->mUriData:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmUri(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :goto_0
    return-void
.end method
