.class public final Lcom/sonyericsson/album/video/player/engine/states/SemcMetaData;
.super Ljava/lang/Object;
.source "SemcMetaData.java"


# instance fields
.field private final mIsPauseAvailable:Z

.field private final mIsSeekAvailable:Z


# direct methods
.method public constructor <init>(ZZ)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/engine/states/SemcMetaData;->mIsSeekAvailable:Z

    .line 20
    iput-boolean p2, p0, Lcom/sonyericsson/album/video/player/engine/states/SemcMetaData;->mIsPauseAvailable:Z

    return-void
.end method


# virtual methods
.method public isPauseAvailable()Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/sonyericsson/album/video/player/engine/states/SemcMetaData;->mIsPauseAvailable:Z

    return p0
.end method

.method public isSeekAvailable()Z
    .locals 0

    .line 24
    iget-boolean p0, p0, Lcom/sonyericsson/album/video/player/engine/states/SemcMetaData;->mIsSeekAvailable:Z

    return p0
.end method
