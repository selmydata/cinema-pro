.class public Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;
.super Ljava/lang/Object;
.source "GenieConvertUtil.java"


# static fields
.field public static final ALBUM_NAME:Ljava/lang/String; = "album_name"

.field public static final ARTIST_ALBUM_YOMI:Ljava/lang/String; = "yomi"

.field public static final ARTIST_NAME:Ljava/lang/String; = "artist_name"

.field private static final MEDIA_EXTRA_STORE_AUTHORITY:Ljava/lang/String; = "com.sonyericsson.mediaextra"

.field public static final PREFIX_REPLACE:Ljava/lang/String; = "replace("

.field public static final SMFMF_VERSIONS:Ljava/lang/String; = "smfmf_versions"

.field public static final TITLE_YOMI:Ljava/lang/String; = "title_yomi"

.field public static final URI_TYPE_ALBUM:I = 0x1

.field public static final URI_TYPE_ALBUMART:I = 0xc8

.field public static final URI_TYPE_ALBUM_ID:I = 0x8

.field public static final URI_TYPE_ARTIST:I = 0x2

.field public static final URI_TYPE_ARTISTALBUM:I = 0xdc

.field public static final URI_TYPE_ARTISTART:I = 0xd2

.field public static final URI_TYPE_ARTIST_ID:I = 0x9

.field public static final URI_TYPE_EXTRA_ALBUM_YOMI:I = 0x2712

.field public static final URI_TYPE_EXTRA_ARTIST_FACE_INFO_ID:I = 0x2714

.field public static final URI_TYPE_EXTRA_ARTIST_YOMI:I = 0x2713

.field public static final URI_TYPE_EXTRA_AUDIO_INFO:I = 0x2710

.field public static final URI_TYPE_EXTRA_AUDIO_INFO_ID:I = 0x2711

.field public static final URI_TYPE_EXTRA_SMFMF_INFO_ID:I = 0x2715

.field public static final URI_TYPE_FOLDER:I = 0x7

.field public static final URI_TYPE_GENRE:I = 0x3

.field public static final URI_TYPE_GENRE_TRACK_MEMBERS:I = 0x3ee

.field public static final URI_TYPE_PLAYLIST:I = 0x6

.field public static final URI_TYPE_PLAYLIST_ID:I = 0xa

.field public static final URI_TYPE_PLAYLIST_MEMBERS:I = 0x12c

.field public static final URI_TYPE_RECENTLY_ADDED:I = 0x5

.field public static final URI_TYPE_RELEASE_YEAR:I = 0x4

.field public static final URI_TYPE_TRACK:I = 0x0

.field public static final URI_TYPE_TRACK_ID:I = 0x64

.field public static final URI_TYPE_TRACK_ID_GENRES:I = 0x3ef

.field public static final URI_TYPE_VIDEO_TRACK:I = 0x3e8

.field public static final URI_TYPE_VIDEO_TRACK_INFO:I = 0x44c

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 82
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->sUriMatcher:Landroid/content/UriMatcher;

    .line 84
    const-string v1, "media"

    const-string v2, "*/audio/media"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 85
    const-string v2, "*/audio/media/#"

    const/16 v4, 0x64

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 86
    const-string v2, "*/audio/media/#/genres"

    const/16 v4, 0x3ef

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 87
    const-string v2, "*/audio/albums"

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 88
    const-string v2, "*/audio/albums/#"

    const/16 v4, 0x8

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 89
    const-string v2, "*/audio/artists/#/*"

    const/16 v4, 0xdc

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 90
    const-string v2, "*/audio/albumart/#"

    const/16 v4, 0xc8

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 91
    const-string v2, "*/audio/artists"

    const/4 v4, 0x2

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 92
    const-string v2, "*/audio/artists/#"

    const/16 v4, 0x9

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 93
    const-string v2, "*/audio/genres"

    const/4 v4, 0x3

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 94
    const-string v2, "*/audio/genres/#/members"

    const/16 v4, 0x3ee

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 95
    const-string v2, "*/audio/playlists"

    const/4 v4, 0x6

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 96
    const-string v2, "*/audio/playlists/#"

    const/16 v4, 0xa

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 97
    const-string v2, "*/audio/playlists/#/members"

    const/16 v4, 0x12c

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 99
    const-string v2, "*/audio/folder"

    const/4 v4, 0x7

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 100
    const-string v2, "*/video/media"

    const/16 v4, 0x3e8

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 101
    const-string v2, "*/video/media/#"

    const/16 v4, 0x44c

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 102
    const-string v2, "*/audioinfo"

    const/16 v4, 0x2710

    const-string v5, "com.sonyericsson.mediaextra"

    invoke-virtual {v0, v5, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 103
    const-string v2, "*/audioinfo/#"

    const/16 v4, 0x2711

    invoke-virtual {v0, v5, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 105
    const-string v2, "*/albumyomi"

    const/16 v4, 0x2712

    invoke-virtual {v0, v5, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 106
    const-string v2, "*/artistyomi"

    const/16 v4, 0x2713

    invoke-virtual {v0, v5, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 107
    const-string v2, "*/smfmfinfo/#"

    const/16 v4, 0x2715

    invoke-virtual {v0, v5, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 109
    const-string v2, "*/artistfaceinfo/#"

    const/16 v4, 0x2714

    invoke-virtual {v0, v5, v2, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 111
    const-string v2, "*/extended_file"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static convToAlbumsRawColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 274
    const-string v0, "_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 277
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 278
    const-string v0, "album_id"

    goto :goto_1

    .line 280
    :cond_1
    const-string v0, "album"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_1

    .line 283
    :cond_2
    const-string v1, "artist"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 284
    const-string v0, "album_rep_media_artist"

    goto :goto_1

    .line 286
    :cond_3
    const-string v1, "numsongs"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "number_of_medias"

    if-eqz v1, :cond_4

    :goto_0
    move-object v0, v2

    goto :goto_1

    .line 289
    :cond_4
    const-string v1, "numsongs_by_artist"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    .line 292
    :cond_5
    const-string v1, "album_art"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 293
    const-string v0, "album_rep_media_coverart"

    goto :goto_1

    .line 295
    :cond_6
    const-string v1, "album_name"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_1

    :cond_7
    if-eqz p0, :cond_8

    .line 298
    const-string v1, "replace(album"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_1

    .line 302
    :cond_8
    const-string v0, "yomi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 303
    const-string v0, "album_sortstr"

    goto :goto_1

    :cond_9
    const/4 v0, 0x0

    :goto_1
    return-object v0
.end method

.method private static convToArtistsRawColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 312
    const-string v0, "_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 315
    :cond_0
    const-string v0, "artist"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 318
    :cond_1
    const-string v1, "_count"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    :goto_0
    move-object v0, v1

    goto :goto_1

    .line 321
    :cond_2
    const-string v1, "number_of_albums"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 324
    :cond_3
    const-string v1, "number_of_tracks"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 325
    const-string v0, "number_of_medias"

    goto :goto_1

    .line 327
    :cond_4
    const-string v1, "artist_name"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    :cond_5
    if-eqz p0, :cond_6

    .line 330
    const-string v1, "replace(artist"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_1

    .line 334
    :cond_6
    const-string v0, "yomi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 335
    const-string v0, "artist_sortstr"

    goto :goto_1

    :cond_7
    const/4 v0, 0x0

    :goto_1
    return-object v0
.end method

.method public static convToExtraAlbumYomiColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 458
    const-string v0, "album_yomi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 459
    const-string p0, "album_sortstr"

    goto :goto_0

    .line 460
    :cond_0
    const-string v0, "album_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 461
    const-string p0, "_id"

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static convToExtraArtistFaceInfoColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 478
    const-string v0, "pos_x"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 479
    const-string p0, "artist_facex"

    goto :goto_0

    .line 481
    :cond_0
    const-string v0, "pos_y"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 482
    const-string p0, "artist_facey"

    goto :goto_0

    .line 484
    :cond_1
    const-string v0, "height"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 485
    const-string p0, "artist_faceh"

    goto :goto_0

    .line 487
    :cond_2
    const-string v0, "width"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 488
    const-string p0, "artist_facew"

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static convToExtraArtistYomiColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 468
    const-string v0, "artist_yomi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 469
    const-string p0, "artist_sortstr"

    goto :goto_0

    .line 470
    :cond_0
    const-string v0, "artist_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 471
    const-string p0, "_id"

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static convToExtraSmfmfInfoColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 497
    const-string v0, "version"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 498
    const-string p0, "smfmf_versions"

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static convToGenreRawColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 344
    const-string v0, "name"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 345
    const-string p0, "genre"

    goto :goto_0

    .line 347
    :cond_0
    const-string v0, "_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 348
    const-string p0, "genre_id"

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static convToMediaRawColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 192
    const-string v0, "_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    .line 195
    :cond_0
    const-string v0, "mime_type"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_3

    .line 198
    :cond_1
    const-string v0, "album_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_3

    .line 201
    :cond_2
    const-string v1, "title"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    :goto_0
    move-object v0, v1

    goto/16 :goto_3

    .line 204
    :cond_3
    const-string v1, "artist"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    .line 207
    :cond_4
    const-string v1, "artist_id"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_0

    .line 210
    :cond_5
    const-string v2, "album"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    :goto_1
    move-object v0, v2

    goto/16 :goto_3

    .line 213
    :cond_6
    const-string v2, "year"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_1

    .line 216
    :cond_7
    const-string v2, "duration"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    :goto_2
    goto :goto_1

    .line 219
    :cond_8
    const-string v2, "_data"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 220
    const-string v0, "filepath"

    goto/16 :goto_3

    .line 222
    :cond_9
    const-string v2, "track"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_1

    .line 225
    :cond_a
    const-string v2, "date_added"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    goto :goto_2

    .line 228
    :cond_b
    const-string v2, "date_modified"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    goto :goto_1

    .line 231
    :cond_c
    const-string v2, "title_yomi"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 232
    const-string v0, "title_sortstr"

    goto/16 :goto_3

    .line 234
    :cond_d
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 235
    const-string v0, "album_sortstr"

    goto/16 :goto_3

    .line 237
    :cond_e
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 238
    const-string v0, "artist_sortstr"

    goto :goto_3

    .line 240
    :cond_f
    const-string v0, "version"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 241
    const-string v0, "smfmf_versions"

    goto :goto_3

    .line 243
    :cond_10
    const-string v0, "cleanup_flag"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_3

    .line 246
    :cond_11
    const-string v0, "public_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 247
    const-string v0, "cleanup_publicid"

    goto :goto_3

    .line 249
    :cond_12
    const-string v0, "fingerprint"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_3

    .line 252
    :cond_13
    const-string v0, "pos_x"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 253
    const-string v0, "artist_facex"

    goto :goto_3

    .line 255
    :cond_14
    const-string v0, "pos_y"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 256
    const-string v0, "artist_facey"

    goto :goto_3

    .line 258
    :cond_15
    const-string v0, "height"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 259
    const-string v0, "artist_faceh"

    goto :goto_3

    .line 261
    :cond_16
    const-string v0, "width"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 262
    const-string v0, "artist_facew"

    goto :goto_3

    .line 264
    :cond_17
    const-string v0, "audio_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    .line 265
    const-string v0, "reference_id"

    goto :goto_3

    :cond_18
    const/4 v0, 0x0

    :goto_3
    return-object v0
.end method

.method private static convToPlaylistMemberRawColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 384
    const-string v0, "audio_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 385
    const-string p0, "reference_id"

    goto :goto_1

    .line 387
    :cond_0
    const-string v0, "_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :goto_0
    move-object p0, v0

    goto :goto_1

    .line 390
    :cond_1
    const-string v0, "_data"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 391
    const-string p0, "filepath"

    goto :goto_1

    .line 393
    :cond_2
    const-string v0, "title"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 396
    :cond_3
    const-string v0, "artist_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    .line 399
    :cond_4
    const-string v0, "artist"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    .line 402
    :cond_5
    const-string v0, "album_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_0

    .line 405
    :cond_6
    const-string v0, "album"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_0

    .line 408
    :cond_7
    const-string v0, "duration"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_0

    .line 411
    :cond_8
    const-string v0, "play_order"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 412
    const-string p0, "child_index"

    goto :goto_1

    :cond_9
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method private static convToPlaylistRawColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 369
    const-string v0, "_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 372
    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 375
    :cond_1
    const-string v0, "name"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 376
    const-string v0, "title"

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static convToRawColumnName(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x64

    if-eq p0, v0, :cond_4

    const/16 v0, 0xdc

    if-eq p0, v0, :cond_3

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_2

    const/16 v0, 0x3e8

    if-eq p0, v0, :cond_1

    const/16 v0, 0x44c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x3ee

    if-eq p0, v0, :cond_4

    const/16 v0, 0x3ef

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    packed-switch p0, :pswitch_data_2

    const/4 p0, 0x0

    goto :goto_0

    .line 182
    :pswitch_0
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToExtraSmfmfInfoColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 179
    :pswitch_1
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToExtraArtistFaceInfoColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 176
    :pswitch_2
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToExtraArtistYomiColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 173
    :pswitch_3
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToExtraAlbumYomiColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 163
    :pswitch_4
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToPlaylistRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 159
    :pswitch_5
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToReleaseYearRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 152
    :pswitch_6
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToArtistsRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 156
    :cond_0
    :pswitch_7
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToGenreRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 170
    :cond_1
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToVideoMediaRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 166
    :cond_2
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToPlaylistMemberRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 148
    :cond_3
    :pswitch_8
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToAlbumsRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 142
    :cond_4
    :pswitch_9
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToMediaRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_6
        :pswitch_7
        :pswitch_5
        :pswitch_8
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x8
        :pswitch_8
        :pswitch_6
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x2710
        :pswitch_9
        :pswitch_9
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static convToRawContentValuesMedia(Landroid/content/ContentValues;)Landroid/content/ContentValues;
    .locals 6

    .line 505
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 507
    invoke-virtual {p0}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 508
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 509
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 510
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 511
    invoke-static {v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToMediaRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 513
    const-string v4, "filepath"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 518
    :cond_0
    const-string v4, "year"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "track"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "cleanup_flag"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_2

    .line 524
    :cond_1
    const-string v4, "artist_id"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "album_id"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "play_count"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 531
    :cond_2
    invoke-virtual {p0, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 532
    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 527
    :cond_3
    :goto_1
    invoke-virtual {p0, v3}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 528
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    goto :goto_0

    .line 521
    :cond_4
    :goto_2
    invoke-virtual {p0, v3}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 522
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method public static convToRawContentValuesPlaylist(Landroid/content/ContentValues;)Landroid/content/ContentValues;
    .locals 6

    .line 541
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 543
    invoke-virtual {p0}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 544
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 545
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 546
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 547
    invoke-static {v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToPlaylistRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 549
    const-string v4, "_id"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 554
    :cond_1
    const-string v4, "title"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 555
    invoke-virtual {p0, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 556
    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 551
    :cond_2
    :goto_1
    invoke-virtual {p0, v3}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 552
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static convToRawContentValuesPlaylistMember(Landroid/content/ContentValues;)Landroid/content/ContentValues;
    .locals 6

    .line 564
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 566
    invoke-virtual {p0}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 567
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 568
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 569
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 570
    invoke-static {v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToPlaylistMemberRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 572
    const-string v4, "filepath"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 579
    :cond_1
    const-string v4, "child_index"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 581
    invoke-virtual {p0, v2}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 582
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static convToReleaseYearRawColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 358
    const-string v0, "_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method private static convToVideoMediaRawColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 421
    const-string v0, "_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 424
    :cond_0
    const-string v0, "_data"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 425
    const-string v0, "filepath"

    goto :goto_0

    .line 427
    :cond_1
    const-string v0, "_size"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 428
    const-string v0, "size"

    goto :goto_0

    .line 430
    :cond_2
    const-string v0, "title"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 433
    :cond_3
    const-string v1, "_display_name"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    .line 436
    :cond_4
    const-string v0, "date_modified"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    .line 439
    :cond_5
    const-string v0, "mime_type"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_0

    .line 442
    :cond_6
    const-string v0, "bookmark"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 444
    const-string v0, "broadcasting_station"

    goto :goto_0

    .line 445
    :cond_7
    const-string v0, "duration"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_0

    .line 448
    :cond_8
    const-string v0, "audio_id"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 449
    const-string v0, "reference_id"

    goto :goto_0

    :cond_9
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static uriMatch(Landroid/net/Uri;)I
    .locals 1

    .line 130
    sget-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p0}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p0

    return p0
.end method
