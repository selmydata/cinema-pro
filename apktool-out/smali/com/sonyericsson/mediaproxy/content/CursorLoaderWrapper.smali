.class public Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;
.super Landroid/content/CursorLoader;
.source "CursorLoaderWrapper.java"


# static fields
.field private static final DOLOGGING:Z = false


# instance fields
.field private final mCrw:Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;

.field private final mObserver:Landroid/content/Loader$ForceLoadContentObserver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/content/Loader<",
            "Landroid/database/Cursor;",
            ">.Force",
            "LoadContentObserver;"
        }
    .end annotation
.end field

.field private mPlayedPlaylistId:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;)V
    .locals 2

    .line 53
    invoke-direct {p0, p1}, Landroid/content/CursorLoader;-><init>(Landroid/content/Context;)V

    const-wide/16 v0, -0x1

    .line 39
    iput-wide v0, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mPlayedPlaylistId:J

    .line 54
    iput-object p2, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mCrw:Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;

    .line 55
    new-instance p1, Landroid/content/Loader$ForceLoadContentObserver;

    invoke-direct {p1, p0}, Landroid/content/Loader$ForceLoadContentObserver;-><init>(Landroid/content/Loader;)V

    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mObserver:Landroid/content/Loader$ForceLoadContentObserver;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    move-object v6, p7

    .line 44
    invoke-direct/range {v0 .. v6}, Landroid/content/CursorLoader;-><init>(Landroid/content/Context;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p3, -0x1

    .line 39
    iput-wide p3, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mPlayedPlaylistId:J

    if-eqz p2, :cond_0

    .line 48
    iput-object p2, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mCrw:Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;

    .line 49
    new-instance p1, Landroid/content/Loader$ForceLoadContentObserver;

    invoke-direct {p1, p0}, Landroid/content/Loader$ForceLoadContentObserver;-><init>(Landroid/content/Loader;)V

    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mObserver:Landroid/content/Loader$ForceLoadContentObserver;

    return-void

    .line 46
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Content resolver wrapper cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public loadInBackground()Landroid/database/Cursor;
    .locals 7

    .line 66
    iget-wide v0, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mPlayedPlaylistId:J

    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-eqz v2, :cond_0

    .line 67
    iget-object v2, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mCrw:Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;

    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->getProjection()[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v1, v3}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;->getNeverPlayedPlaylistCursor(J[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 69
    :cond_0
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mCrw:Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;

    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->getUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->getProjection()[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->getSelection()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->getSelectionArgs()[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->getSortOrder()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {v1 .. v6}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 74
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mObserver:Landroid/content/Loader$ForceLoadContentObserver;

    invoke-interface {v0, p0}, Landroid/database/Cursor;->registerContentObserver(Landroid/database/ContentObserver;)V

    :cond_1
    return-object v0
.end method

.method public bridge synthetic loadInBackground()Ljava/lang/Object;
    .locals 0

    .line 31
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->loadInBackground()Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method protected setPlayedPlaylist(J)V
    .locals 0

    .line 80
    iput-wide p1, p0, Lcom/sonyericsson/mediaproxy/content/CursorLoaderWrapper;->mPlayedPlaylistId:J

    return-void
.end method
