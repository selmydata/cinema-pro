.class Lcom/sonymobile/album/cinema/service/VideoCombineService$1;
.super Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;
.source "VideoCombineService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/service/VideoCombineService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/service/VideoCombineService;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public addListener(Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;)V
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {p1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmTag(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmProgress(Lcom/sonymobile/album/cinema/service/VideoCombineService;)I

    move-result v1

    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmTotal(Lcom/sonymobile/album/cinema/service/VideoCombineService;)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$mnotifyProgress(Lcom/sonymobile/album/cinema/service/VideoCombineService;Ljava/lang/String;II)V

    return-void
.end method

.method public cancel()V
    .locals 1

    .line 147
    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmCancelled(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public isCombining()Z
    .locals 0

    .line 152
    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmTaskTags(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public removeListener(Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;)V
    .locals 0

    .line 142
    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;->this$0:Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->-$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
