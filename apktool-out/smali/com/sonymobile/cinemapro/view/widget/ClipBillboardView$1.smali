.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$1;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->initView(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)V
    .locals 0

    .line 235
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 238
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$fgetmBillboardClickListener(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 239
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$fgetmBillboardClickListener(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$fgetmProjectName(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$fgetmStorageType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;->onAllClipsClick(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    :cond_0
    return-void
.end method
