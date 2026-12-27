.class Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask$1;
.super Ljava/lang/Object;
.source "CinemaListTopItemTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;

.field final synthetic val$topItem:Lcom/sonymobile/album/cinema/ui/TopItem;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;Lcom/sonymobile/album/cinema/ui/TopItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 35
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask$1;->val$topItem:Lcom/sonymobile/album/cinema/ui/TopItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->-$$Nest$fgetmTaskListener(Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;)Lcom/sonymobile/album/cinema/ui/TaskListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 39
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->-$$Nest$fgetmTaskListener(Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;)Lcom/sonymobile/album/cinema/ui/TaskListener;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask$1;->val$topItem:Lcom/sonymobile/album/cinema/ui/TopItem;

    invoke-interface {v0, p0}, Lcom/sonymobile/album/cinema/ui/TaskListener;->onSuccess(Lcom/sonymobile/album/cinema/ui/TopItem;)V

    :cond_0
    return-void
.end method
