.class public final Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;
.super Ljava/lang/Object;
.source "ZoomView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/ZoomView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "UpdateFocalLengthTask"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\t\u001a\u00020\nH\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;",
        "Ljava/lang/Runnable;",
        "(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V",
        "focalLength",
        "",
        "getFocalLength",
        "()I",
        "setFocalLength",
        "(I)V",
        "run",
        "",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private focalLength:I

.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 298
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getFocalLength()I
    .locals 0

    .line 299
    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->focalLength:I

    return p0
.end method

.method public run()V
    .locals 3

    .line 302
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    const v1, 0x7f0900ef

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 303
    iget v1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->focalLength:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 305
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    const v1, 0x7f0900ed

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 306
    iget p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->focalLength:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const v2, 0x7f1001fc

    .line 305
    invoke-virtual {v1, v2, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setFocalLength(I)V
    .locals 0

    .line 299
    iput p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$UpdateFocalLengthTask;->focalLength:I

    return-void
.end method
