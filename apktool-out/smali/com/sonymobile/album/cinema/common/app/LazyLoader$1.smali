.class Lcom/sonymobile/album/cinema/common/app/LazyLoader$1;
.super Ljava/lang/Object;
.source "LazyLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/common/app/LazyLoader;->postResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

.field final synthetic val$result:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$1;->this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$1;->val$result:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$1;->this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$1;->val$result:Ljava/lang/Object;

    invoke-static {v0, p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->-$$Nest$mfinish(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V

    return-void
.end method
