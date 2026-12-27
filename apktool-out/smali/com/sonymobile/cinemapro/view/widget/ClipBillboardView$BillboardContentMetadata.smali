.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BillboardContentMetadata"
.end annotation


# instance fields
.field private final mIsFlagged:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsFlagged(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;->mIsFlagged:Z

    return p0
.end method

.method constructor <init>(Z)V
    .locals 0

    .line 529
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 530
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$BillboardContentMetadata;->mIsFlagged:Z

    return-void
.end method
