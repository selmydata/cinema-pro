.class Lcom/sonymobile/cinemapro/view/widget/SliderView$1;
.super Ljava/lang/Object;
.source "SliderView.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

    .line 216
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->-$$Nest$fgetmOnSeekBarChangeListener(Lcom/sonymobile/cinemapro/view/widget/SliderView;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 221
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->-$$Nest$fgetmOnSeekBarChangeListener(Lcom/sonymobile/cinemapro/view/widget/SliderView;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onProgressChanged(Landroid/widget/SeekBar;IZ)V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 227
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->-$$Nest$fgetmOnSeekBarChangeListener(Lcom/sonymobile/cinemapro/view/widget/SliderView;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 228
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->-$$Nest$fgetmOnSeekBarChangeListener(Lcom/sonymobile/cinemapro/view/widget/SliderView;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStartTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->-$$Nest$fgetmOnSeekBarChangeListener(Lcom/sonymobile/cinemapro/view/widget/SliderView;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 235
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/SliderView$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/SliderView;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/SliderView;->-$$Nest$fgetmOnSeekBarChangeListener(Lcom/sonymobile/cinemapro/view/widget/SliderView;)Landroid/widget/SeekBar$OnSeekBarChangeListener;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/widget/SeekBar$OnSeekBarChangeListener;->onStopTrackingTouch(Landroid/widget/SeekBar;)V

    :cond_0
    return-void
.end method
