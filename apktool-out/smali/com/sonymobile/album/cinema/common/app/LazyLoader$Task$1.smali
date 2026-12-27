.class Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task$1;
.super Ljava/lang/Object;
.source "LazyLoader.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "TR;>;"
    }
.end annotation


# instance fields
.field final synthetic val$this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 170
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task$1;->val$this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    .line 174
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task$1;->val$this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->-$$Nest$monDoInBackground(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
