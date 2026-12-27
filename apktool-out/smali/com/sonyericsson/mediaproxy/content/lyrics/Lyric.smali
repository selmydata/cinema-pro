.class public interface abstract Lcom/sonyericsson/mediaproxy/content/lyrics/Lyric;
.super Ljava/lang/Object;
.source "Lyric.java"


# static fields
.field public static final INVALID_INDEX:I = -0x1

.field public static final LYRICS_STATUS_AVAILABLE:I = 0x1

.field public static final LYRICS_STATUS_INVALID_DATA:I = 0x3

.field public static final LYRICS_STATUS_INVALID_LICENSE:I = 0x2

.field public static final LYRICS_STATUS_NULL:I


# virtual methods
.method public abstract getIndex(I)I
.end method

.method public abstract getLines()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getStatus()I
.end method

.method public abstract getTime(I)I
.end method

.method public abstract isSynchronous()Z
.end method

.method public abstract setup()V
.end method
