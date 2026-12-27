.class public abstract Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;
.super Ljava/lang/Object;
.source "ContentResolverWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;
    }
.end annotation


# instance fields
.field private final mResolver:Landroid/content/ContentResolver;


# direct methods
.method public constructor <init>(Landroid/content/ContentResolver;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 34
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;->mResolver:Landroid/content/ContentResolver;

    return-void

    .line 31
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method


# virtual methods
.method public abstract addAlbumArt([BJ)V
.end method

.method public abstract addArtistImage(Ljava/lang/String;J)V
.end method

.method public abstract addArtistImage([BJ)V
.end method

.method public abstract addGenre(Ljava/lang/String;J)V
.end method

.method public abstract addSmfmfData([BJ)V
.end method

.method public abstract bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I
.end method

.method public abstract delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
.end method

.method public abstract getCapability()Lcom/sonyericsson/mediaproxy/content/Capability;
.end method

.method public abstract getColumnName(Ljava/lang/String;)Ljava/lang/String;
.end method

.method protected getContentResolver()Landroid/content/ContentResolver;
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;->mResolver:Landroid/content/ContentResolver;

    return-object p0
.end method

.method public abstract getNeverPlayedPlaylistCursor(J[Ljava/lang/String;)Landroid/database/Cursor;
.end method

.method public abstract getRawUri(Landroid/net/Uri;)Landroid/net/Uri;
.end method

.method public abstract getSyncLyrics(I)Lcom/sonyericsson/mediaproxy/content/lyrics/Lyric;
.end method

.method public abstract getTrackUri(I)Landroid/net/Uri;
.end method

.method public abstract getType(Landroid/net/Uri;)Ljava/lang/String;
.end method

.method public abstract hasAlbumArt(J)Z
.end method

.method public abstract hasArtistImage(J)Z
.end method

.method public abstract insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
.end method

.method public abstract isArtistAlbumSortedByYomi()Z
.end method

.method public abstract isPlaylistUserCreated(J)Z
.end method

.method public abstract isTitleSortedByYomi()Z
.end method

.method public abstract moveItem(JII)Z
.end method

.method public abstract notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
.end method

.method public abstract openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation
.end method

.method public abstract query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
.end method

.method public abstract queryWithSetCursorWindowWidth(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)Landroid/database/Cursor;
.end method

.method public abstract registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
.end method

.method public abstract removeTracks(Landroid/database/Cursor;Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;)V
.end method

.method public abstract setPlayed(J)V
.end method

.method public abstract unregisterContentObserver(Landroid/database/ContentObserver;)V
.end method

.method public abstract update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
.end method
