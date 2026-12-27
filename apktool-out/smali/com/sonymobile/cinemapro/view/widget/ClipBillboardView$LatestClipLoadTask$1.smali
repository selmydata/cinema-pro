.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;

.field final synthetic val$uriDataList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 394
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;->val$uriDataList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 397
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->-$$Nest$fgetmClipBillboardViewRef(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    .line 398
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;->val$uriDataList:Ljava/util/List;

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 399
    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$mclear(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)V

    .line 400
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;->val$uriDataList:Ljava/util/List;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->-$$Nest$fgetmStorageType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->-$$Nest$fgetmProjectName(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, v2, p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$mputAll(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Ljava/util/Collection;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
