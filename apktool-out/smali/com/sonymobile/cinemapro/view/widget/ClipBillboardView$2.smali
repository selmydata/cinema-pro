.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->prepareView(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

.field final synthetic val$mimeType:Ljava/lang/String;

.field final synthetic val$projectName:Ljava/lang/String;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 267
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->val$mimeType:Ljava/lang/String;

    iput-object p4, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->val$projectName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 270
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$fgetmBillboardClickListener(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 271
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$fgetmBillboardClickListener(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->val$uri:Landroid/net/Uri;

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->val$mimeType:Ljava/lang/String;

    .line 272
    invoke-virtual {p1, v2}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->createPlayUriList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->val$projectName:Ljava/lang/String;

    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$fgetmStorageType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v4

    iget-object v5, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$2;->val$mimeType:Ljava/lang/String;

    invoke-interface/range {v0 .. v5}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardClickListener;->onClipClick(Landroid/net/Uri;Ljava/util/ArrayList;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
