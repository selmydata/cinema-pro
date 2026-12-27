.class public Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;
.super Landroid/os/AsyncTask;
.source "SubtitleDecodeTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask$OnDecodeCompleteListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Lcom/sonyericsson/album/video/player/subtitle/SubtitleData;",
        ">;"
    }
.end annotation


# instance fields
.field private mDecoder:Lcom/sonyericsson/album/video/player/subtitle/ISubtitleDecoder;

.field private final mHeight:I

.field private final mListener:Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask$OnDecodeCompleteListener;

.field private final mStartOffset:J

.field private final mSubtitleData:Lcom/sonyericsson/mediaproxy/player/SubtitleData;

.field private final mWidth:I


# direct methods
.method public constructor <init>(Lcom/sonyericsson/mediaproxy/player/SubtitleData;IIJLcom/sonyericsson/album/video/player/subtitle/ISubtitleDecoder;Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask$OnDecodeCompleteListener;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    if-eqz p1, :cond_0

    if-eqz p7, :cond_0

    .line 36
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mSubtitleData:Lcom/sonyericsson/mediaproxy/player/SubtitleData;

    .line 37
    iput p2, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mWidth:I

    .line 38
    iput p3, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mHeight:I

    .line 39
    iput-object p6, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mDecoder:Lcom/sonyericsson/album/video/player/subtitle/ISubtitleDecoder;

    .line 40
    iput-object p7, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mListener:Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask$OnDecodeCompleteListener;

    .line 41
    iput-wide p4, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mStartOffset:J

    return-void

    .line 34
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Arguments are not allowed to be null!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Lcom/sonyericsson/album/video/player/subtitle/SubtitleData;
    .locals 14

    .line 46
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mSubtitleData:Lcom/sonyericsson/mediaproxy/player/SubtitleData;

    invoke-virtual {p1}, Lcom/sonyericsson/mediaproxy/player/SubtitleData;->getStartTimeUs()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long v6, v0, v2

    .line 47
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mSubtitleData:Lcom/sonyericsson/mediaproxy/player/SubtitleData;

    invoke-virtual {p1}, Lcom/sonyericsson/mediaproxy/player/SubtitleData;->getDurationUs()J

    move-result-wide v0

    div-long v8, v0, v2

    .line 49
    iget-object v4, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mDecoder:Lcom/sonyericsson/album/video/player/subtitle/ISubtitleDecoder;

    iget-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mSubtitleData:Lcom/sonyericsson/mediaproxy/player/SubtitleData;

    invoke-virtual {p1}, Lcom/sonyericsson/mediaproxy/player/SubtitleData;->getData()[B

    move-result-object v5

    iget-wide v10, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mStartOffset:J

    iget v12, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mWidth:I

    iget v13, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mHeight:I

    invoke-interface/range {v4 .. v13}, Lcom/sonyericsson/album/video/player/subtitle/ISubtitleDecoder;->decode([BJJJII)Lcom/sonyericsson/album/video/player/subtitle/SubtitleData;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 14
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->doInBackground([Ljava/lang/Void;)Lcom/sonyericsson/album/video/player/subtitle/SubtitleData;

    move-result-object p0

    return-object p0
.end method

.method protected onPostExecute(Lcom/sonyericsson/album/video/player/subtitle/SubtitleData;)V
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->mListener:Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask$OnDecodeCompleteListener;

    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask$OnDecodeCompleteListener;->onDecodeComplete(Lcom/sonyericsson/album/video/player/subtitle/SubtitleData;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 14
    check-cast p1, Lcom/sonyericsson/album/video/player/subtitle/SubtitleData;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleDecodeTask;->onPostExecute(Lcom/sonyericsson/album/video/player/subtitle/SubtitleData;)V

    return-void
.end method
