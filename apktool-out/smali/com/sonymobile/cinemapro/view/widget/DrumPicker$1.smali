.class Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;
.super Ljava/lang/Object;
.source "DrumPicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->onFinishInflate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getChildAdapterPosition(Landroid/view/View;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 142
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$fgetmCenterItemPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)I

    move-result v0

    if-eq p1, v0, :cond_0

    .line 143
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->smoothScrollToPosition(I)V

    goto :goto_0

    .line 144
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$fgetmCenterItemPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 145
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$fgetmOnCenterClickListener(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 146
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$fgetmOnCenterClickListener(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$OnCenterClickListener;->onCenterClick()V

    :cond_1
    :goto_0
    return-void
.end method
