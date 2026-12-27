.class Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;
.super Ljava/lang/Object;
.source "ProgressActionTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->publishProgress([Ljava/lang/Integer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

.field final synthetic val$values:[Ljava/lang/Integer;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;[Ljava/lang/Integer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->val$values:[Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 49
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->val$values:[Ljava/lang/Integer;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fputmProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;I)V

    .line 50
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->val$values:[Ljava/lang/Integer;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fputmMax(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;I)V

    .line 51
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fgetmProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 52
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fgetmProgressObserver(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;->RUNNING:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    invoke-static {v2}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fgetmProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)I

    move-result v2

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;->-$$Nest$fgetmMax(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask;)I

    move-result p0

    invoke-interface {v0, v1, v2, p0}, Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$ProgressObserver;->onProgress(Lcom/sonymobile/album/cinema/ui/action/ProgressActionTask$Status;II)V

    :cond_0
    return-void
.end method
