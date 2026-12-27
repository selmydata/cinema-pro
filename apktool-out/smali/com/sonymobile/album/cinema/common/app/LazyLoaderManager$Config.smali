.class public Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;
.super Ljava/lang/Object;
.source "LazyLoaderManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Config"
.end annotation


# instance fields
.field public capacity:I

.field public corePoolSize:I

.field public keepAlive:J

.field public maximumPoolSize:I

.field public rejectionPolicy:Ljava/util/concurrent/RejectedExecutionHandler;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
