.class public Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;
.super Landroid/widget/LinearLayout;
.source "ClipBillboardView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;,
        Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;,
        Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;,
        Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;,
        Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;,
        Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;
    }
.end annotation


# static fields
.field private static final IMAGE_SELECTION:Ljava/lang/String; = "(mime_type=\'image/jpeg\' AND media_type=1 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? )"

.field private static final MAX_NUMBER_OF_VIEWS:I = 0x5

.field public static final ORDER:Ljava/lang/String; = "IFNULL(datetaken,date_modified*1000) DESC "

.field private static final PROJECTION:[Ljava/lang/String;

.field private static final SELECTION:Ljava/lang/String; = "(mime_type=\'video/mp4\' AND media_type=3 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? ) OR (mime_type=\'image/jpeg\' AND media_type=1 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? )"

.field private static final URI:Landroid/net/Uri;

.field private static final VIDEO_SELECTION:Ljava/lang/String; = "(mime_type=\'video/mp4\' AND media_type=3 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? )"


# instance fields
.field private final MANDATORY_PERMISSIONS:[Ljava/lang/String;

.field private mAllClips:Landroid/widget/TextView;

.field private mBillboardClickListener:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;

.field private mBillboardLoadExecutor:Ljava/util/concurrent/ExecutorService;

.field private mContentMetadataLoadExecutor:Ljava/util/concurrent/ExecutorService;

.field private mProjectName:Ljava/lang/String;

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field private mThumbnailContainer:Landroid/widget/LinearLayout;

.field private final mThumbnails:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final mUriDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmBillboardClickListener(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mBillboardClickListener:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProjectName(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mProjectName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmThumbnails(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Landroid/util/LruCache;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mThumbnails:Landroid/util/LruCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mbindItemView(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Landroid/view/View;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->bindItemView(Landroid/view/View;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclear(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->clear()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mputAll(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Ljava/util/Collection;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->putAll(Ljava/util/Collection;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetPROJECTION()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->PROJECTION:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetURI()Landroid/net/Uri;
    .locals 1

    sget-object v0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->URI:Landroid/net/Uri;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 86
    const-string v0, "external"

    invoke-static {v0}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->URI:Landroid/net/Uri;

    .line 88
    const-string v5, "_display_name"

    const-string v6, "orientation"

    const-string v1, "_id"

    const-string v2, "media_type"

    const-string v3, "mime_type"

    const-string v4, "relative_path"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 132
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 136
    invoke-direct {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 141
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 146
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 111
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->getStartupPermissions()[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->MANDATORY_PERMISSIONS:[Ljava/lang/String;

    .line 113
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mUriDataList:Ljava/util/List;

    .line 115
    new-instance p2, Landroid/util/LruCache;

    const/4 p3, 0x5

    invoke-direct {p2, p3}, Landroid/util/LruCache;-><init>(I)V

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mThumbnails:Landroid/util/LruCache;

    .line 147
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private bindItemView(Landroid/view/View;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 2

    const v0, 0x7f09019f

    .line 300
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f090229

    .line 302
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-nez p3, :cond_0

    const p3, 0x7f0800e4

    .line 304
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 306
    :cond_0
    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 307
    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmMediaType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)I

    move-result p3

    const/4 v0, 0x1

    if-ne p3, v0, :cond_1

    const p3, 0x7f0901c2

    .line 308
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 312
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mContentMetadataLoadExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz p0, :cond_2

    .line 313
    new-instance p3, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;

    invoke-direct {p3, p1, p2, p4, p5}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;-><init>(Landroid/view/View;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    invoke-interface {p0, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method private clear()V
    .locals 0

    .line 324
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->removeClips()V

    .line 325
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mUriDataList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private containsUriData(Landroid/net/Uri;)Z
    .locals 1

    .line 290
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mUriDataList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    .line 291
    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmUri(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private getStartupPermissions()[Ljava/lang/String;
    .locals 1

    .line 585
    const-string p0, "android.permission.READ_MEDIA_IMAGES"

    const-string v0, "android.permission.READ_MEDIA_VIDEO"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initView(Landroid/content/Context;)V
    .locals 2

    .line 231
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c00bf

    const/4 v1, 0x1

    .line 232
    invoke-virtual {p1, v0, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f09022a

    .line 233
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mThumbnailContainer:Landroid/widget/LinearLayout;

    const v0, 0x7f09005a

    .line 234
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mAllClips:Landroid/widget/TextView;

    .line 235
    new-instance v0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initialize()V
    .locals 1

    .line 329
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mBillboardLoadExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_0

    .line 330
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mBillboardLoadExecutor:Ljava/util/concurrent/ExecutorService;

    .line 333
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mContentMetadataLoadExecutor:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 334
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mContentMetadataLoadExecutor:Ljava/util/concurrent/ExecutorService;

    :cond_1
    return-void
.end method

.method private prepareView(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 11

    .line 262
    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmUri(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Landroid/net/Uri;

    move-result-object v0

    .line 263
    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmMimeType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Ljava/lang/String;

    move-result-object v1

    .line 265
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0c00be

    const/4 v4, 0x0

    .line 266
    invoke-virtual {v2, v3, p0, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 267
    new-instance v2, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;

    invoke-direct {v2, p0, v0, v1, p3}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;-><init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mThumbnailContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 279
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mThumbnails:Landroid/util/LruCache;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->getThumbnailKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/graphics/Bitmap;

    if-eqz v8, :cond_0

    move-object v5, p0

    move-object v6, v7

    move-object v7, p1

    move-object v9, p2

    move-object v10, p3

    .line 281
    invoke-direct/range {v5 .. v10}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->bindItemView(Landroid/view/View;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    goto :goto_0

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mBillboardLoadExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    const v0, 0x7f09019f

    .line 283
    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 284
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mBillboardLoadExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;

    move-object v5, v1

    move-object v6, p0

    move-object v8, p1

    move-object v9, p2

    move-object v10, p3

    invoke-direct/range {v5 .. v10}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;-><init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Landroid/view/View;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private putAll(Ljava/util/Collection;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;",
            ">;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 247
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mAllClips:Landroid/widget/TextView;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 248
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    .line 249
    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmUri(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->containsUriData(Landroid/net/Uri;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    .line 252
    :cond_1
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mUriDataList:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 254
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mUriDataList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x5

    if-le v2, v3, :cond_0

    .line 255
    invoke-direct {p0, v1, p2, p3}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->prepareView(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private release()V
    .locals 2

    .line 339
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mBillboardLoadExecutor:Ljava/util/concurrent/ExecutorService;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 340
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 341
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mBillboardLoadExecutor:Ljava/util/concurrent/ExecutorService;

    .line 344
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mContentMetadataLoadExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_1

    .line 345
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 346
    iput-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mContentMetadataLoadExecutor:Ljava/util/concurrent/ExecutorService;

    :cond_1
    return-void
.end method

.method private removeClips()V
    .locals 1

    .line 319
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mThumbnailContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 320
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mAllClips:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method public createPlayUriList(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 215
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 216
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mUriDataList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    .line 217
    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmMimeType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 218
    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmUri(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public load(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 3

    .line 184
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->MANDATORY_PERMISSIONS:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/sonyericsson/cameracommon/utility/PermissionsUtil;->arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 188
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageMounted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 189
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->clear()V

    return-void

    .line 193
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mProjectName:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 194
    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-eq v0, p1, :cond_2

    .line 195
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->clear()V

    .line 197
    :cond_2
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mProjectName:Ljava/lang/String;

    .line 198
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 199
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mBillboardLoadExecutor:Ljava/util/concurrent/ExecutorService;

    if-eqz v0, :cond_3

    .line 200
    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;

    .line 201
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p0, p1, p2}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    .line 200
    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_3
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 164
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    .line 165
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->initialize()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 170
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 171
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->release()V

    return-void
.end method

.method protected onFinishInflate()V
    .locals 0

    .line 158
    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    .line 159
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->initialize()V

    return-void
.end method

.method public reset()V
    .locals 1

    .line 225
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->clear()V

    const/4 v0, 0x0

    .line 226
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mProjectName:Ljava/lang/String;

    .line 227
    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method

.method public setClickable(Z)V
    .locals 2

    const/4 v0, 0x0

    .line 151
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mThumbnailContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 152
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mThumbnailContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->setClickable(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setOnClickListener(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->mBillboardClickListener:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;

    return-void
.end method
