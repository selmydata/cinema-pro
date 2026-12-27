.class Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper$1;
.super Ljava/lang/Object;
.source "RemoteControlClientWrapper.java"

# interfaces
.implements Landroid/media/RemoteControlClient$OnPlaybackPositionUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->setPlaybackPositionUpdateListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper$1;->this$0:Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackPositionUpdate(J)V
    .locals 4

    .line 128
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper$1;->this$0:Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;

    invoke-static {v0, p1, p2}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->-$$Nest$mseekTo(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;J)V

    .line 129
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper$1;->this$0:Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;

    long-to-int v1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x3

    invoke-static {v0, v3, v1, v2}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->-$$Nest$mupdatePlayState(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;IIF)V

    .line 130
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper$1;->this$0:Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->-$$Nest$fgetmCurrentPosition(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;)I

    move-result v0

    int-to-long v0, v0

    cmp-long p1, v0, p1

    if-gtz p1, :cond_0

    .line 131
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper$1;->this$0:Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;

    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->-$$Nest$mnotifyAction(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;I)V

    goto :goto_0

    .line 133
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper$1;->this$0:Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;

    const/4 p1, 0x7

    invoke-static {p0, p1}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->-$$Nest$mnotifyAction(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;I)V

    :goto_0
    return-void
.end method
