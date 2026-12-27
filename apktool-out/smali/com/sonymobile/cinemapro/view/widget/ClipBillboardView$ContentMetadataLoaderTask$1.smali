.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask$1;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;

.field final synthetic val$metadata:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 568
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask$1;->val$metadata:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 571
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;->-$$Nest$fgetmItemViewRef(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 576
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$ContentMetadataLoaderTask$1;->val$metadata:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;->-$$Nest$fgetmIsFlagged(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;)Z

    move-result p0

    if-eqz p0, :cond_1

    const p0, 0x7f0900eb

    .line 577
    invoke-virtual {v0, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method
