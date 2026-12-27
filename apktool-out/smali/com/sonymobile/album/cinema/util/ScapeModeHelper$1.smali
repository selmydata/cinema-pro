.class Lcom/sonymobile/album/cinema/util/ScapeModeHelper$1;
.super Ljava/lang/Object;
.source "ScapeModeHelper.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/util/ScapeModeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/util/ScapeModeHelper;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/sonymobile/album/cinema/util/ScapeModeHelper$1;->this$0:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .locals 0

    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 2

    .line 43
    iget-object p1, p0, Lcom/sonymobile/album/cinema/util/ScapeModeHelper$1;->this$0:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;->-$$Nest$fgetmActivity(Lcom/sonymobile/album/cinema/util/ScapeModeHelper;)Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display;->getRotation()I

    move-result p1

    .line 46
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/ScapeModeHelper$1;->this$0:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;->-$$Nest$fgetmDisplayOrientation(Lcom/sonymobile/album/cinema/util/ScapeModeHelper;)I

    move-result v0

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 50
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/album/cinema/util/ScapeModeHelper$1;->this$0:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-static {v1, p1}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;->-$$Nest$fputmDisplayOrientation(Lcom/sonymobile/album/cinema/util/ScapeModeHelper;I)V

    if-eqz v0, :cond_1

    .line 52
    iget-object p1, p0, Lcom/sonymobile/album/cinema/util/ScapeModeHelper$1;->this$0:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;->-$$Nest$fgetmScapeModeChangeListener(Lcom/sonymobile/album/cinema/util/ScapeModeHelper;)Lcom/sonymobile/album/cinema/util/ScapeModeHelper$ScapeModeChangeListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 53
    iget-object p0, p0, Lcom/sonymobile/album/cinema/util/ScapeModeHelper$1;->this$0:Lcom/sonymobile/album/cinema/util/ScapeModeHelper;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper;->-$$Nest$fgetmScapeModeChangeListener(Lcom/sonymobile/album/cinema/util/ScapeModeHelper;)Lcom/sonymobile/album/cinema/util/ScapeModeHelper$ScapeModeChangeListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/util/ScapeModeHelper$ScapeModeChangeListener;->onScapeModeChanged()V

    :cond_1
    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    return-void
.end method
