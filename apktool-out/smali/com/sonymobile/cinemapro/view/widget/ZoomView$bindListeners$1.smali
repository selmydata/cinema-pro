.class public final Lcom/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1;
.super Ljava/lang/Object;
.source "ZoomView.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/ZoomView;->bindListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1",
        "Landroid/widget/SeekBar$OnSeekBarChangeListener;",
        "onProgressChanged",
        "",
        "seekBar",
        "Landroid/widget/SeekBar;",
        "progress",
        "",
        "fromUser",
        "",
        "onStartTrackingTouch",
        "onStopTrackingTouch",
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
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    const-string v0, "seekBar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p3, :cond_2

    .line 122
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->access$getZoomController$p(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)Lcom/sonymobile/cinemapro/controller/ZoomController;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    .line 123
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->isZooming()Z

    move-result p3

    if-nez p3, :cond_0

    const/16 p3, 0x29

    if-gt p3, p2, :cond_0

    const/16 p3, 0x33

    if-ge p2, p3, :cond_0

    return-void

    .line 127
    :cond_0
    invoke-static {p0, p2}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->access$progressToZoomStep(Lcom/sonymobile/cinemapro/view/widget/ZoomView;I)I

    move-result p2

    .line 128
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->isZooming()Z

    move-result p3

    if-nez p3, :cond_1

    .line 129
    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->access$getCurrentZoomRatio(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)F

    move-result p3

    invoke-static {p0, p3}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->access$setZoomRatioWhenStartZoom$p(Lcom/sonymobile/cinemapro/view/widget/ZoomView;F)V

    const/4 p0, 0x0

    .line 130
    invoke-virtual {p1, p2, p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->startZoom(IZ)V

    goto :goto_0

    .line 132
    :cond_1
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setStepOfOneTick(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    const-string p0, "seekBar"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    const-string v0, "seekBar"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->access$getZoomController$p(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)Lcom/sonymobile/cinemapro/controller/ZoomController;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->stopZoom()V

    .line 140
    :cond_0
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/widget/SeekBar;->setProgress(IZ)V

    .line 142
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->ZOOM:Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/parameters/Event$Zoom;->toString()Ljava/lang/String;

    move-result-object v0

    .line 143
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->access$getZoomRatioWhenStartZoom$p(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)F

    move-result v1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ZoomView$bindListeners$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/ZoomView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/ZoomView;->access$getCurrentZoomRatio(Lcom/sonymobile/cinemapro/view/widget/ZoomView;)F

    move-result p0

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;->ZOOM_SLIDER:Lcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;

    .line 142
    invoke-virtual {p1, v0, v1, p0, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendZoomChangeEvent(Ljava/lang/String;FFLcom/sonymobile/cinemapro/research/parameters/Event$ChangeLocation;)V

    return-void
.end method
