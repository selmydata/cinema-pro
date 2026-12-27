.class public final Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;
.super Lcom/sonymobile/album/cinema/common/app/LazyLoader;
.source "CaptureRateLoader.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
        "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0000\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0015\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0002\u00a2\u0006\u0002\u0010\u0006J\u0008\u0010\u0007\u001a\u00020\u0002H\u0014R\u000e\u0010\u0005\u001a\u00020\u0002X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;",
        "Lcom/sonymobile/album/cinema/common/app/LazyLoader;",
        "Lcom/sonymobile/album/cinema/ui/project/ClipItem;",
        "context",
        "Landroid/content/Context;",
        "item",
        "(Landroid/content/Context;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V",
        "doInBackground",
        "archive_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/album/cinema/ui/project/ClipItem;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;-><init>(Landroid/content/Context;)V

    .line 18
    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;->item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    return-void
.end method


# virtual methods
.method protected doInBackground()Lcom/sonymobile/album/cinema/ui/project/ClipItem;
    .locals 4

    .line 23
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 25
    :try_start_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;->item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    iget-object v2, v2, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 32
    const-string v2, "Given file is not video file."

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v2, v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    .line 28
    :catch_1
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_0

    .line 29
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;->item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    iget-object v1, v1, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->uri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Uri is invalid. [Path="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    :goto_0
    const/16 v1, 0x19

    .line 34
    invoke-virtual {v0, v1}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 35
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;->item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    iput-object v1, v2, Lcom/sonymobile/album/cinema/ui/project/ClipItem;->captureRate:Ljava/lang/String;

    .line 37
    :cond_1
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V

    .line 39
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;->item:Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    return-object p0
.end method

.method public bridge synthetic doInBackground()Ljava/lang/Object;
    .locals 0

    .line 18
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/project/CaptureRateLoader;->doInBackground()Lcom/sonymobile/album/cinema/ui/project/ClipItem;

    move-result-object p0

    return-object p0
.end method
