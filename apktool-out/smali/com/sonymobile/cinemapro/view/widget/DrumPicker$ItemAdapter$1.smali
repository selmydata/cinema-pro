.class Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;
.super Ljava/lang/Object;
.source "DrumPicker.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->onBindViewHolder(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 605
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    iput p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x1

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    return p1

    .line 621
    :pswitch_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_2

    .line 622
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 623
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p2

    iget p3, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->val$position:I

    invoke-static {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$misVisibleBottom(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 624
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$mblockFocus(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V

    return p1

    .line 627
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getSelectedItemPosition()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setPosition(I)V

    goto :goto_0

    .line 610
    :pswitch_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_2

    .line 611
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 612
    iget-object p2, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p2

    iget p3, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->val$position:I

    invoke-static {p2, p3}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$misVisibleTop(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 613
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$mblockFocus(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)V

    return p1

    .line 616
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter$1;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;->-$$Nest$fgetmDrumPicker(Lcom/sonymobile/cinemapro/view/widget/DrumPicker$ItemAdapter;)Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->getSelectedItemPosition()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setPosition(I)V

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
