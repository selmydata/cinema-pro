.class Lcom/sonymobile/cinemapro/view/ViewBinder$9;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;->onFocusRangeChanged(IZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

.field final synthetic val$isSuccess:Z

.field final synthetic val$range:I


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;IZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 610
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$9;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    iput p2, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$9;->val$range:I

    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$9;->val$isSuccess:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 613
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$9;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->-$$Nest$fgetmFocusInfoCallbacks(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;

    .line 614
    iget v2, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$9;->val$range:I

    iget-boolean v3, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$9;->val$isSuccess:Z

    invoke-interface {v1, v2, v3}, Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;->onFocusRangeChanged(IZ)V

    goto :goto_0

    :cond_0
    return-void
.end method
