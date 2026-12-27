.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;

.field final synthetic val$bitmap:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 487
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 490
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->-$$Nest$fgetmClipBillboardViewRef(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    if-nez v1, :cond_0

    return-void

    .line 495
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->val$bitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 496
    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$fgetmThumbnails(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Landroid/util/LruCache;

    move-result-object v0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->-$$Nest$fgetmUriData(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->getThumbnailKey()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->val$bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v2, v3}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 499
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->-$$Nest$fgetmItemViewRef(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    if-eqz v2, :cond_2

    .line 501
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->-$$Nest$fgetmUriData(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    move-result-object v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->val$bitmap:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->-$$Nest$fgetmStorageType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v5

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;->-$$Nest$fgetmProjectName(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ThumbnailLoaderTask;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v1 .. v6}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$mbindItemView(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Landroid/view/View;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    :cond_2
    return-void
.end method
