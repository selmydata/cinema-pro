.class Lcom/sonymobile/cinemapro/view/ViewBinder$24;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;->onStorageUnmounted()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;)V
    .locals 0

    .line 787
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$24;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 790
    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$24;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->-$$Nest$fgetmStorageStateChangedListener(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;

    .line 791
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;->onStorageUnmounted()V

    goto :goto_0

    :cond_0
    return-void
.end method
