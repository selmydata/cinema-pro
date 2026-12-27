.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;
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
    name = "ContentMetadataLoaderTask"
.end annotation


# instance fields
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
.method static bridge synthetic -$$Nest$fgetmItemViewRef(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;)Ljava/lang/ref/WeakReference;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->mItemViewRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method constructor <init>(Landroid/view/View;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 1

    .line 544
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 545
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->mItemViewRef:Ljava/lang/ref/WeakReference;

    .line 546
    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->mUriData:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    .line 547
    iput-object p4, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->mProjectName:Ljava/lang/String;

    .line 548
    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 553
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->mItemViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 558
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 564
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->mProjectName:Ljava/lang/String;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->mUriData:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;->-$$Nest$fgetmDisplayName(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;)Ljava/lang/String;

    move-result-object v3

    .line 565
    invoke-static {v0, v1, v2, v3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;->isFlagged(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 566
    new-instance v1, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;

    invoke-direct {v1, v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;-><init>(Z)V

    .line 568
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask$1;

    invoke-direct {v2, p0, v1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
