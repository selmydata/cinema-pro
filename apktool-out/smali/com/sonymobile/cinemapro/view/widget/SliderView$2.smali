.class Lcom/sonymobile/cinemapro/view/widget/SliderView$2;
.super Ljava/lang/Object;
.source "SliderView.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/SliderView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/SliderView;)V
    .locals 0

    .line 240
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    const/16 p1, 0x15

    const/4 v0, 0x1

    if-eq p2, p1, :cond_2

    const/16 p1, 0x16

    if-eq p2, p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 250
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v0, :cond_1

    .line 251
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(IZ)V

    :cond_1
    return v0

    .line 245
    :cond_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v0, :cond_3

    .line 246
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->getProgress()I

    move-result p1

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->setProgress(IZ)V

    :cond_3
    return v0
.end method
