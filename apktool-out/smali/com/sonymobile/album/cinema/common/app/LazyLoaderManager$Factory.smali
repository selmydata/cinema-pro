.class public final Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Factory;
.super Ljava/lang/Object;
.source "LazyLoaderManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newLoaderManager()Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;
    .locals 3

    .line 136
    new-instance v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;-><init>()V

    const/4 v1, 0x3

    .line 137
    iput v1, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->corePoolSize:I

    .line 138
    iput v1, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->maximumPoolSize:I

    const-wide/16 v1, 0x1388

    .line 139
    iput-wide v1, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->keepAlive:J

    const/16 v1, 0xa

    .line 140
    iput v1, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->capacity:I

    .line 141
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;

    invoke-direct {v1}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    iput-object v1, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->rejectionPolicy:Ljava/util/concurrent/RejectedExecutionHandler;

    .line 143
    new-instance v1, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-direct {v1, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;)V

    return-object v1
.end method

.method public static newLoaderManager(II)Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;
    .locals 3

    .line 124
    new-instance v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;-><init>()V

    const/4 v1, 0x3

    .line 125
    iput v1, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->corePoolSize:I

    .line 126
    iput p1, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->maximumPoolSize:I

    const-wide/16 v1, 0x1388

    .line 127
    iput-wide v1, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->keepAlive:J

    .line 128
    iput p0, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->capacity:I

    .line 129
    new-instance p0, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;

    invoke-direct {p0}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardOldestPolicy;-><init>()V

    iput-object p0, v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->rejectionPolicy:Ljava/util/concurrent/RejectedExecutionHandler;

    .line 131
    new-instance p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-direct {p0, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;)V

    return-object p0
.end method
