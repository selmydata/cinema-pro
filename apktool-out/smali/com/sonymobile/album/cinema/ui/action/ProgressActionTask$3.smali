.class Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$3;
.super Ljava/lang/Object;
.source "ProgressActionTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$3;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 74
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$3;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fgetmProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$3;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fgetmProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->FINISHED:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$3;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    invoke-static {v2}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fgetmProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)I

    move-result v2

    iget-object v3, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$3;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    invoke-static {v3}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fgetmMax(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)I

    move-result v3

    invoke-interface {v0, v1, v2, v3}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;->onProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;II)V

    .line 76
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$3;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fputmProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;)V

    :cond_0
    return-void
.end method
