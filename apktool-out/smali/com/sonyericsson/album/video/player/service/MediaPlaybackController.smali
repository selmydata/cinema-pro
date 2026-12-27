.class public abstract Lcom/sonyericsson/album/video/player/service/MediaPlaybackController;
.super Ljava/lang/Object;
.source "MediaPlaybackController.java"


# static fields
.field public static final STATE_BUFFERING:I = 0x6

.field public static final STATE_ERROR:I = 0x7

.field public static final STATE_FAST_FORWARDING:I = 0x4

.field public static final STATE_NONE:I = 0x0

.field public static final STATE_PAUSED:I = 0x2

.field public static final STATE_PLAYING:I = 0x3

.field public static final STATE_REWINDING:I = 0x5

.field public static final STATE_SKIPPING_TO_NEXT:I = 0xa

.field public static final STATE_SKIPPING_TO_PREVIOUS:I = 0x9

.field public static final STATE_STOPPED:I = 0x1


# instance fields
.field protected final mReceiverComponentName:Landroid/content/ComponentName;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 60
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lcom/sonyericsson/album/video/player/controller/MediaButtonEventReceiver;

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/service/MediaPlaybackController;->mReceiverComponentName:Landroid/content/ComponentName;

    return-void

    .line 58
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Context must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getController(Landroid/content/Context;Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;)Lcom/sonyericsson/album/video/player/service/MediaPlaybackController;
    .locals 1

    .line 77
    invoke-static {}, Lcom/sonyericsson/album/video/common/DeviceProperty;->isLollipopOrLater()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    new-instance v0, Lcom/sonyericsson/album/video/player/service/MediaSessionWrapper;

    invoke-direct {v0, p0, p1}, Lcom/sonyericsson/album/video/player/service/MediaSessionWrapper;-><init>(Landroid/content/Context;Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;)V

    return-object v0

    .line 80
    :cond_0
    new-instance v0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;

    invoke-direct {v0, p0, p1}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;-><init>(Landroid/content/Context;Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;)V

    return-object v0
.end method


# virtual methods
.method protected getMediaButtonReceiverIntent(Landroid/content/Context;)Landroid/app/PendingIntent;
    .locals 2

    .line 68
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MEDIA_BUTTON"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 69
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/MediaPlaybackController;->mReceiverComponentName:Landroid/content/ComponentName;

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 70
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 p1, 0x0

    const/high16 v1, 0xb000000

    invoke-static {p0, p1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public abstract register(Landroid/media/AudioManager;)V
.end method

.method public abstract release()V
.end method

.method public abstract setCurrentPosition(I)V
.end method

.method public abstract setPlaybackState(IIF)V
.end method

.method public abstract unregister(Landroid/media/AudioManager;)V
.end method

.method abstract updateCurrentPosition(I)V
.end method

.method updateMetadata(I)V
    .locals 0

    .line 64
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/service/MediaPlaybackController;->updateCurrentPosition(I)V

    return-void
.end method
