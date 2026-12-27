.class Lcom/sonymobile/cinemapro/view/widget/DrumPicker$2;
.super Ljava/lang/Object;
.source "DrumPicker.java"

# interfaces
.implements Landroid/view/View$OnKeyListener;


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

    .line 155
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/16 p1, 0x42

    if-ne p2, p1, :cond_0

    .line 159
    iget-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    const/high16 p2, 0x40000

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->setDescendantFocusability(I)V

    .line 160
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/DrumPicker$2;->this$0:Lcom/sonymobile/cinemapro/view/widget/DrumPicker;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->-$$Nest$fgetmCenterItemPosition(Lcom/sonymobile/cinemapro/view/widget/DrumPicker;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/widget/DrumPicker;->requestItemFocus(I)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
