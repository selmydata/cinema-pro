.class public Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;
.super Ljava/lang/Object;
.source "GenieSyncLyric.java"

# interfaces
.implements Lcom/sonyericsson/mediaproxy/content/lyrics/Lyric;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;
    }
.end annotation


# instance fields
.field private mIsInitialized:Z

.field private final mLyricLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;",
            ">;"
        }
    .end annotation
.end field

.field private mStatus:I

.field private final mSyncLyric:Lcom/sony/walkman/mediadb/SyncLyric;


# direct methods
.method public constructor <init>(Lcom/sony/walkman/mediadb/SyncLyric;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mLyricLines:Ljava/util/List;

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mStatus:I

    if-eqz p1, :cond_0

    .line 37
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mSyncLyric:Lcom/sony/walkman/mediadb/SyncLyric;

    return-void

    .line 34
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "SyncLyric not allowed to be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getIndex(I)I
    .locals 2

    .line 91
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mLyricLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_1

    .line 92
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mLyricLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 93
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mLyricLines:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;

    .line 94
    invoke-virtual {v1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;->getPlayTime()I

    move-result v1

    if-gt v1, p1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_1
    return v0
.end method

.method public getLines()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 71
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mLyricLines:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;

    .line 72
    invoke-virtual {v1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;->getLyricLine()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getStatus()I
    .locals 0

    .line 65
    iget p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mStatus:I

    return p0
.end method

.method public getTime(I)I
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mLyricLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 84
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mLyricLines:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;

    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;->getPlayTime()I

    move-result p0

    return p0

    .line 81
    :cond_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    const-string p1, "Index exceeds Lyrics line size."

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isSynchronous()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public setup()V
    .locals 8

    .line 42
    iget-boolean v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mIsInitialized:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 44
    :try_start_0
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mSyncLyric:Lcom/sony/walkman/mediadb/SyncLyric;

    invoke-interface {v1}, Lcom/sony/walkman/mediadb/SyncLyric;->getSyncLyricLineIterator()Ljava/util/Iterator;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 46
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 47
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sony/walkman/mediadb/SyncLyric$SyncLyricLine;

    .line 48
    iget-object v3, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mLyricLines:Ljava/util/List;

    new-instance v4, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;

    invoke-interface {v2}, Lcom/sony/walkman/mediadb/SyncLyric$SyncLyricLine;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2}, Lcom/sony/walkman/mediadb/SyncLyric$SyncLyricLine;->getTime()J

    move-result-wide v6

    long-to-int v2, v6

    invoke-direct {v4, v5, v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;-><init>(Ljava/lang/String;I)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 51
    :cond_0
    iput v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mStatus:I
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/Lyric$InvalidLicenseException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/sony/walkman/mediadb/Lyric$InvalidDataException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v1, 0x3

    .line 56
    iput v1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mStatus:I

    goto :goto_1

    :catch_1
    const/4 v1, 0x2

    .line 54
    iput v1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mStatus:I

    .line 59
    :goto_1
    iput-boolean v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;->mIsInitialized:Z

    :cond_1
    return-void
.end method
