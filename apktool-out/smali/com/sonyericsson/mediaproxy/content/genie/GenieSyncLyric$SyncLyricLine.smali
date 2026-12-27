.class Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;
.super Ljava/lang/Object;
.source "GenieSyncLyric.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SyncLyricLine"
.end annotation


# instance fields
.field private final mLyricLine:Ljava/lang/String;

.field private final mPlayTime:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;->mLyricLine:Ljava/lang/String;

    .line 116
    iput p2, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;->mPlayTime:I

    return-void
.end method


# virtual methods
.method getLyricLine()Ljava/lang/String;
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;->mLyricLine:Ljava/lang/String;

    return-object p0
.end method

.method getPlayTime()I
    .locals 0

    .line 124
    iget p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric$SyncLyricLine;->mPlayTime:I

    return p0
.end method
