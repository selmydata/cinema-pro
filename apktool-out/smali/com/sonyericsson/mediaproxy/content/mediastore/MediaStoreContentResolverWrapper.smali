.class public Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;
.super Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;
.source "MediaStoreContentResolverWrapper.java"


# static fields
.field private static final ALBUM_ORDER_BY:Ljava/lang/String; = "_id"

.field private static final ALBUM_YOMI_ORDER_BY:Ljava/lang/String; = "album_id"

.field private static final ARTIST_ORDER_BY:Ljava/lang/String; = "_id"

.field private static final ARTIST_YOMI_ORDER_BY:Ljava/lang/String; = "artist_id"

.field private static final COLUMN_NAME_TITLE_YOMI:Ljava/lang/String; = "TITLE_YOMI"

.field private static final EXTENDED_MEDIA_STORE:Ljava/lang/String; = "com.sonyericsson.provider.SemcMediaStore$ExtendedAudio$ExtendedAudioColumns"

.field private static final PROJECTION_ALBUMART:[Ljava/lang/String;

.field private static final PROJECTION_ALBUM_YOMI:[Ljava/lang/String;

.field private static final PROJECTION_ARTISTIMAGE:[Ljava/lang/String;

.field private static final PROJECTION_ARTIST_YOMI:[Ljava/lang/String;

.field private static final URI_ALBUM_YOMI:Landroid/net/Uri;

.field private static final URI_ARTIST_YOMI:Landroid/net/Uri;

.field public static final URI_TYPE_ALBUM:I = 0x1

.field public static final URI_TYPE_ARTIST:I = 0x2

.field private static final USER_CREATED_PLAYLIST_DATA_PATH:Ljava/lang/String;

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mCapability:Lcom/sonyericsson/mediaproxy/content/Capability;

.field private final mContext:Landroid/content/Context;

.field private mIsArtistAlbumYomiSupported:Ljava/lang/Boolean;

.field private mIsTitleYomiSupported:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/Playlists/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->USER_CREATED_PLAYLIST_DATA_PATH:Ljava/lang/String;

    .line 57
    sget-object v0, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$AlbumYomi;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->URI_ALBUM_YOMI:Landroid/net/Uri;

    .line 59
    const-string v0, "album_id"

    const-string v1, "album_yomi"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->PROJECTION_ALBUM_YOMI:[Ljava/lang/String;

    .line 67
    sget-object v0, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistYomi;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->URI_ARTIST_YOMI:Landroid/net/Uri;

    .line 69
    const-string v0, "artist_id"

    const-string v1, "artist_yomi"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->PROJECTION_ARTIST_YOMI:[Ljava/lang/String;

    .line 77
    const-string v0, "album_art"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->PROJECTION_ALBUMART:[Ljava/lang/String;

    .line 81
    const-string v0, "_data"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->PROJECTION_ARTISTIMAGE:[Ljava/lang/String;

    .line 85
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->sUriMatcher:Landroid/content/UriMatcher;

    .line 87
    const-string v1, "*/audio/albums"

    const/4 v2, 0x1

    const-string v3, "media"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 88
    const-string v1, "*/audio/artists"

    const/4 v2, 0x2

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 100
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;-><init>(Landroid/content/ContentResolver;)V

    .line 102
    new-instance v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreCapability;

    invoke-direct {v0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreCapability;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mCapability:Lcom/sonyericsson/mediaproxy/content/Capability;

    .line 103
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getProjectionWithColumn([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 1

    .line 303
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 304
    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 307
    :cond_0
    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 308
    invoke-interface {p0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private isArtistAlbumYomiSupported()Z
    .locals 8

    .line 567
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsArtistAlbumYomiSupported:Ljava/lang/Boolean;

    if-nez v0, :cond_1

    .line 568
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 569
    sget-object v2, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->URI_ARTIST_YOMI:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x0

    invoke-virtual {v0, v1, v7}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 573
    :try_start_0
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v3, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->PROJECTION_ARTIST_YOMI:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 575
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    const/4 v0, 0x1

    .line 576
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsArtistAlbumYomiSupported:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 579
    :catch_0
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsArtistAlbumYomiSupported:Ljava/lang/Boolean;

    goto :goto_0

    .line 583
    :cond_0
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsArtistAlbumYomiSupported:Ljava/lang/Boolean;

    .line 587
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsArtistAlbumYomiSupported:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private isTitleYomiSupported()Z
    .locals 3

    .line 545
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsTitleYomiSupported:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 547
    :try_start_0
    const-string v1, "com.sonyericsson.provider.SemcMediaStore$ExtendedAudio$ExtendedAudioColumns"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 548
    const-string v2, "TITLE_YOMI"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    .line 549
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    .line 550
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsTitleYomiSupported:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 559
    :catch_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsTitleYomiSupported:Ljava/lang/Boolean;

    goto :goto_0

    .line 557
    :catch_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsTitleYomiSupported:Ljava/lang/Boolean;

    goto :goto_0

    .line 555
    :catch_2
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsTitleYomiSupported:Ljava/lang/Boolean;

    goto :goto_0

    .line 553
    :catch_3
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsTitleYomiSupported:Ljava/lang/Boolean;

    .line 563
    :cond_0
    :goto_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsTitleYomiSupported:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private queryAlbumWithYomiSort(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 13

    .line 285
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "_id"

    move-object v6, p0

    move-object v2, p2

    invoke-direct {p0, p2, v1}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getProjectionWithColumn([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const-string v5, "_id"

    move-object v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    if-nez v7, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 294
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->URI_ALBUM_YOMI:Landroid/net/Uri;

    sget-object v3, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->PROJECTION_ALBUM_YOMI:[Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "album_id"

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 297
    new-instance v0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;

    const-string v11, "album_yomi"

    const-string v12, "album"

    const-string v9, "_id"

    const-string v10, "album_id"

    move-object v6, v0

    invoke-direct/range {v6 .. v12}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;-><init>(Landroid/database/Cursor;Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private queryArtistWithYomiSort(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 13

    .line 314
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "_id"

    move-object v6, p0

    move-object v2, p2

    invoke-direct {p0, p2, v1}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getProjectionWithColumn([Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const-string v5, "_id"

    move-object v1, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    if-nez v7, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 323
    :cond_0
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->URI_ARTIST_YOMI:Landroid/net/Uri;

    sget-object v3, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->PROJECTION_ARTIST_YOMI:[Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "artist_id"

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 326
    new-instance v0, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;

    const-string v11, "artist_yomi"

    const-string v12, "artist"

    const-string v9, "_id"

    const-string v10, "artist_id"

    move-object v6, v0

    invoke-direct/range {v6 .. v12}, Lcom/sonyericsson/mediaproxy/content/mediastore/YomiSortCursor;-><init>(Landroid/database/Cursor;Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private removeTracksFromDatabase(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 527
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 531
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_id IN ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 534
    invoke-interface {p1, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 536
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    :goto_0
    if-ge v1, v2, :cond_1

    .line 538
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 540
    :cond_1
    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 541
    sget-object p1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public addAlbumArt([BJ)V
    .locals 0

    return-void
.end method

.method public addArtistImage(Ljava/lang/String;J)V
    .locals 0

    return-void
.end method

.method public addArtistImage([BJ)V
    .locals 0

    return-void
.end method

.method public addGenre(Ljava/lang/String;J)V
    .locals 0

    return-void
.end method

.method public addSmfmfData([BJ)V
    .locals 0

    return-void
.end method

.method public bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .locals 0

    .line 179
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result p0

    return p0
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    .line 171
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public getCapability()Lcom/sonyericsson/mediaproxy/content/Capability;
    .locals 0

    .line 108
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mCapability:Lcom/sonyericsson/mediaproxy/content/Capability;

    return-object p0
.end method

.method public getColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method

.method public getNeverPlayedPlaylistCursor(J[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    .line 445
    const-string v1, "audio_id"

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 446
    sget-object v0, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/members"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 449
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v5

    .line 453
    const-string v6, "is_music <> 0"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    .line 456
    :try_start_0
    invoke-virtual/range {v3 .. v8}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_0
    move-object p1, v2

    :goto_0
    if-eqz p1, :cond_4

    .line 466
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 467
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 469
    const-string v0, "is_music <> 0 AND "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 473
    const-string v1, "_id NOT IN ("

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 475
    :cond_1
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 476
    invoke-interface {p1}, Landroid/database/Cursor;->isLast()Z

    move-result v1

    if-nez v1, :cond_2

    .line 477
    const-string v1, ","

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    :cond_2
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_1

    .line 480
    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, p2

    .line 484
    :cond_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    throw p0

    :cond_4
    :goto_1
    move-object v3, v2

    .line 490
    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const/4 v4, 0x0

    const-string v5, "title"

    move-object v0, p0

    move-object v2, p3

    invoke-virtual/range {v0 .. v5}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method public getRawUri(Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0

    return-object p1
.end method

.method public getSyncLyrics(I)Lcom/sonyericsson/mediaproxy/content/lyrics/Lyric;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getTrackUri(I)Landroid/net/Uri;
    .locals 2

    .line 236
    sget-object p0, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    int-to-long v0, p1

    invoke-static {p0, v0, v1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 226
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasAlbumArt(J)Z
    .locals 6

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_id = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 378
    sget-object v1, Landroid/provider/MediaStore$Audio$Albums;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->PROJECTION_ALBUMART:[Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    .line 383
    :try_start_0
    const-string p2, "album_art"

    invoke-interface {p0, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    .line 385
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 386
    invoke-interface {p0, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 389
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public hasArtistImage(J)Z
    .locals 6

    .line 411
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_id = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 412
    sget-object v1, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$ArtistImageInfo;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    sget-object v2, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->PROJECTION_ARTISTIMAGE:[Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    .line 417
    :try_start_0
    const-string p2, "_data"

    invoke-interface {p0, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    .line 419
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 420
    invoke-interface {p0, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 423
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    .line 163
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public isArtistAlbumSortedByYomi()Z
    .locals 2

    .line 347
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 348
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 349
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsArtistAlbumYomiSupported:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->isArtistAlbumYomiSupported()Z

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isPlaylistUserCreated(J)Z
    .locals 8

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-lez v0, :cond_3

    .line 254
    sget-object v0, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 257
    const-string p1, "_data"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v4

    .line 261
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-nez p0, :cond_0

    return v1

    .line 267
    :cond_0
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 268
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    if-eqz p1, :cond_2

    .line 270
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-eqz p2, :cond_1

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->USER_CREATED_PLAYLIST_DATA_PATH:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    move v1, p1

    .line 277
    :cond_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_3
    :goto_0
    return v1
.end method

.method public isTitleSortedByYomi()Z
    .locals 2

    .line 335
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 336
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 337
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->mIsTitleYomiSupported:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->isTitleYomiSupported()Z

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public moveItem(JII)Z
    .locals 0

    .line 203
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2, p3, p4}, Landroid/provider/MediaStore$Audio$Playlists$Members;->moveItem(Landroid/content/ContentResolver;JII)Z

    move-result p0

    return p0
.end method

.method public notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    .locals 0

    .line 187
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    return-void
.end method

.method public openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 155
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    return-object p0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6

    .line 120
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    if-eqz p5, :cond_2

    .line 121
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->isArtistAlbumYomiSupported()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 123
    sget-object v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 126
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->queryAlbumWithYomiSort(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 129
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->queryArtistWithYomiSort(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_0

    .line 132
    :cond_1
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_0

    .line 137
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public queryWithSetCursorWindowWidth(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)Landroid/database/Cursor;
    .locals 0

    .line 147
    invoke-virtual/range {p0 .. p5}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method public registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    .locals 0

    .line 213
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method public removeTracks(Landroid/database/Cursor;Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;)V
    .locals 4

    if-eqz p1, :cond_5

    .line 500
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 502
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 504
    :cond_0
    const-string v1, "_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 505
    const-string v2, "_data"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_2

    .line 508
    invoke-interface {p2, v1}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;->filter(I)Z

    move-result v3

    if-eqz v3, :cond_1

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 509
    invoke-interface {p2, v1}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;->onDeleted(I)V

    .line 510
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 512
    :cond_1
    invoke-interface {p2, v1}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;->onFailed(I)V

    goto :goto_0

    .line 515
    :cond_2
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 516
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 519
    :cond_3
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 522
    :cond_4
    invoke-direct {p0, v0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->removeTracksFromDatabase(Ljava/util/List;)V

    return-void

    .line 497
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null tracks cursor is not allowed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setPlayed(J)V
    .locals 0

    return-void
.end method

.method public unregisterContentObserver(Landroid/database/ContentObserver;)V
    .locals 0

    .line 221
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    .line 195
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method
