.class public Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;
.super Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;
.source "GenieContentResolverWrapper.java"


# static fields
.field private static final AAD_FILE_PATH:Ljava/lang/String; = "/mnt/sdcard/OMGAUDIO"

.field private static final ALBUM_ART_RAW_PROJ:[Ljava/lang/String;

.field private static final ALBUM_ART_URI:Ljava/lang/String; = "content://media/external/audio/albumart"

.field private static final ARGS_EQUAL_REGEXP:Ljava/util/regex/Pattern;

.field private static final ARTIST_IMAGE_RAW_PROJ:[Ljava/lang/String;

.field private static final DESC_REGEXP:Ljava/util/regex/Pattern;

.field private static final DOLOGGING:Z = false

.field private static final EQUAL_ID_REGEXP:Ljava/util/regex/Pattern;

.field private static final EQUAL_STRING_REGEXP:Ljava/util/regex/Pattern;

.field private static final INVALID_CURSOR_WINDOW_WIDTH:I = -0x1

.field private static final INVALID_ID:I = -0x1

.field private static final IN_REGEXP:Ljava/util/regex/Pattern;

.field private static final LIMIT_REGEXP:Ljava/util/regex/Pattern;

.field private static final NEGATIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

.field private static final NOT_IN_REGEXP:Ljava/util/regex/Pattern;

.field private static final PLAYED:I = 0x1

.field private static final POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

.field private static final PROJECTION_FOR_TRACK_ID_IN_PLAYLIST:[Ljava/lang/String;

.field private static final PROJECTION_FOR_YOMI:[Ljava/lang/String;

.field private static final PROJECTION_ID:[Ljava/lang/String;

.field private static final UNKNOWN_REGEXP:Ljava/util/regex/Pattern;

.field private static final WHERE:Ljava/lang/String; = " = "


# instance fields
.field private mCapability:Lcom/sonyericsson/mediaproxy/content/Capability;

.field private mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 69
    const-string v0, "album_rep_media_coverart"

    const-string v1, "_id"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->ALBUM_ART_RAW_PROJ:[Ljava/lang/String;

    .line 73
    const-string v0, "artist_image"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->ARTIST_IMAGE_RAW_PROJ:[Ljava/lang/String;

    .line 77
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->PROJECTION_FOR_YOMI:[Ljava/lang/String;

    .line 81
    const-string v0, "reference_id"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->PROJECTION_FOR_TRACK_ID_IN_PLAYLIST:[Ljava/lang/String;

    .line 85
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->PROJECTION_ID:[Ljava/lang/String;

    .line 95
    const-string v0, "(?<!NOT)\\s+IN\\s+\\((.*)\\)"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->IN_REGEXP:Ljava/util/regex/Pattern;

    .line 98
    const-string v2, "\\s+NOT IN\\s+\\((.*)\\)"

    invoke-static {v2, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v2

    sput-object v2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->NOT_IN_REGEXP:Ljava/util/regex/Pattern;

    .line 101
    const-string v3, "\\s*\\w+\\s*=\\s*(\\d+)"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    sput-object v3, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->EQUAL_ID_REGEXP:Ljava/util/regex/Pattern;

    .line 103
    const-string v4, "\\s*\\w+\\s*=\\s*(\\D+)"

    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    sput-object v4, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->EQUAL_STRING_REGEXP:Ljava/util/regex/Pattern;

    .line 105
    const-string v5, "\\s*?=\\s*?\\?"

    invoke-static {v5}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v5

    sput-object v5, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->ARGS_EQUAL_REGEXP:Ljava/util/regex/Pattern;

    .line 107
    const-string v6, "\\s*(\\w+)\\s+DESC\\s*"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    sput-object v6, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->DESC_REGEXP:Ljava/util/regex/Pattern;

    .line 109
    const-string v6, "LIMIT\\s+(\\d+)"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    sput-object v6, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->LIMIT_REGEXP:Ljava/util/regex/Pattern;

    .line 111
    const-string v6, "replace\\((\\w+),\\s*\\\".+\\\",\\s*\\\"(.+)\\\"\\)"

    invoke-static {v6}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v6

    sput-object v6, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->UNKNOWN_REGEXP:Ljava/util/regex/Pattern;

    const/4 v6, 0x4

    .line 114
    new-array v6, v6, [Ljava/util/regex/Pattern;

    const/4 v7, 0x0

    aput-object v0, v6, v7

    const/4 v0, 0x1

    aput-object v5, v6, v0

    aput-object v3, v6, v1

    const/4 v1, 0x3

    aput-object v4, v6, v1

    sput-object v6, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    .line 118
    new-array v0, v0, [Ljava/util/regex/Pattern;

    aput-object v2, v0, v7

    sput-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->NEGATIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 127
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;-><init>(Landroid/content/ContentResolver;)V

    .line 129
    new-instance v0, Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-direct {v0, p1}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    .line 130
    new-instance p1, Lcom/sonyericsson/mediaproxy/content/genie/GenieCapability;

    invoke-direct {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieCapability;-><init>()V

    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mCapability:Lcom/sonyericsson/mediaproxy/content/Capability;

    return-void
.end method

.method private addFaceInfo(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;J)V
    .locals 4

    .line 1748
    invoke-direct {p0, p5, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getFirstMediaIdInArtist(J)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-eqz v0, :cond_4

    .line 1750
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    if-eqz p1, :cond_0

    .line 1752
    const-string v1, "artist_facex"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_0
    if-eqz p2, :cond_1

    .line 1755
    const-string p1, "artist_facey"

    invoke-virtual {v0, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_1
    if-eqz p3, :cond_2

    .line 1758
    const-string p1, "artist_facew"

    invoke-virtual {v0, p1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_2
    if-eqz p4, :cond_3

    .line 1761
    const-string p1, "artist_faceh"

    invoke-virtual {v0, p1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1764
    :cond_3
    invoke-direct {p0, p5, p6, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->update(JLandroid/content/ContentValues;)I

    :cond_4
    return-void
.end method

.method private clearPlaylistMembers(I)V
    .locals 4

    const/4 v0, 0x0

    .line 480
    new-array v0, v0, [J

    .line 481
    sget-object v1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v2, p1

    invoke-static {v1, v2, v3, v0}, Lcom/sony/walkman/mediadb/BaseConditionFactory;->createReplacePlaylistUpdateCondition(Lcom/sony/walkman/mediadb/Constant$Volume;J[J)Lcom/sony/walkman/mediadb/UpdateCondition;

    move-result-object p1

    .line 485
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 486
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1, v0}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->update(Lcom/sony/walkman/mediadb/UpdateCondition;Landroid/content/ContentValues;)I
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 488
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method private convToQueryCondition(ILandroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 6

    const/16 v0, 0x64

    .line 1023
    const-string v1, "/"

    const/4 v2, 0x0

    if-eq p1, v0, :cond_8

    const/16 v0, 0xdc

    if-eq p1, v0, :cond_7

    const/16 v0, 0x12c

    const-string v3, "/members"

    if-eq p1, v0, :cond_4

    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_3

    const/16 v0, 0x44c

    if-eq p1, v0, :cond_2

    const/16 v0, 0x3ee

    if-eq p1, v0, :cond_1

    const/16 v0, 0x3ef

    const-string v3, "_id"

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    const/4 p3, 0x3

    packed-switch p1, :pswitch_data_1

    packed-switch p1, :pswitch_data_2

    goto/16 :goto_1

    .line 1190
    :pswitch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SmfmfInfo;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 1192
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p2, p0

    invoke-static {p1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionMedia(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1184
    :pswitch_1
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioArtistMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1179
    :pswitch_2
    invoke-direct {p0, p2, p4, p5, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionArtistYomi(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1174
    :pswitch_3
    invoke-direct {p0, p2, p4, p5, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionAlbumYomi(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1165
    :pswitch_4
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    .line 1167
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$AudioInfo;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    int-to-long p1, p1

    .line 1169
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    move-object v2, p0

    goto/16 :goto_1

    .line 1160
    :pswitch_5
    invoke-direct {p0, p2, p4, p5, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionAudioInfo(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1116
    :pswitch_6
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioPlaylistList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    .line 1118
    invoke-virtual {p2}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p0

    invoke-interface {v2, p0}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    goto/16 :goto_1

    .line 1061
    :pswitch_7
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioArtistList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    .line 1063
    invoke-virtual {p2}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "artist_id"

    invoke-static {p1, p0}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p0

    invoke-interface {v2, p0}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    goto/16 :goto_1

    .line 1048
    :pswitch_8
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioAlbumList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    .line 1050
    invoke-virtual {p2}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "album_id"

    invoke-static {p1, p0}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p0

    invoke-interface {v2, p0}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    goto/16 :goto_1

    .line 1111
    :pswitch_9
    invoke-direct {p0, p2, p4, p5, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionPlaylist(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1105
    :pswitch_a
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    const-wide/16 p1, 0x0

    invoke-static {p0, p1, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioRecentAlbumList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1099
    :pswitch_b
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioYearList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1078
    :pswitch_c
    invoke-direct {p0, p2, p4, p5, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionGenre(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1056
    :pswitch_d
    invoke-direct {p0, p2, p4, p5, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionArtist(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1043
    :pswitch_e
    invoke-direct {p0, p2, p4, p5, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionAlbum(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    :pswitch_f
    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    .line 1025
    invoke-direct/range {v0 .. v5}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionTrack(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    if-eqz v2, :cond_9

    .line 1028
    invoke-direct {p0, p1, v2, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->setSortOrderDesc(ILcom/sony/walkman/mediadb/QueryCondition;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p2

    .line 1029
    invoke-direct {p0, p1, p2, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->setLimit(ILcom/sony/walkman/mediadb/QueryCondition;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1083
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "/genre"

    invoke-static {p2, p0, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 1085
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioGenreList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    .line 1086
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v3, p0}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p0

    invoke-interface {v2, p0}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    goto/16 :goto_1

    .line 1091
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Landroid/provider/MediaStore$Audio$Genres;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v3}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 1093
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p2, p0

    invoke-static {p1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioGenreMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1151
    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 1154
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p2, p0

    invoke-static {p1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionMedia(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1145
    :cond_3
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionVideoMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto/16 :goto_1

    .line 1123
    :cond_4
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3, v3}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 1125
    sget-object p3, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v0, p2

    invoke-static {p3, v0, v1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioPlaylistMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p2

    .line 1128
    const-string p3, "audio_id"

    sget-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, p3, p4, p5, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p3

    .line 1130
    array-length p4, p3

    const/4 p5, 0x0

    :goto_0
    if-ge p5, p4, :cond_6

    .line 1132
    aget v0, p3, p5

    const/4 v1, -0x1

    if-eq v0, v1, :cond_5

    .line 1133
    const-string v1, "reference_id"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object v0

    .line 1134
    invoke-interface {p2, v0}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    :cond_5
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    .line 1138
    :cond_6
    invoke-direct {p0, p1, p2, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->setSortOrderDesc(ILcom/sony/walkman/mediadb/QueryCondition;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p2

    .line 1139
    invoke-direct {p0, p1, p2, p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->setLimit(ILcom/sony/walkman/mediadb/QueryCondition;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto :goto_1

    .line 1069
    :cond_7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Landroid/provider/MediaStore$Audio$Artists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "/album"

    invoke-static {p2, p0, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 1072
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p2, p0

    invoke-static {p1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioArtistAlbumList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    goto :goto_1

    .line 1035
    :cond_8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 1037
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p2, p0

    invoke-static {p1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionMedia(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v2

    :cond_9
    :goto_1
    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x8
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x2710
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private convToQueryConditionAlbum(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 0

    if-nez p2, :cond_0

    .line 830
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioAlbumList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    goto :goto_0

    .line 832
    :cond_0
    const-string p1, "artist_id"

    sget-object p4, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p0

    const/4 p1, 0x0

    .line 835
    aget p0, p0, p1

    const/4 p1, -0x1

    if-eq p0, p1, :cond_1

    .line 837
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p2, p0

    invoke-static {p1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioAlbumMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    goto :goto_0

    .line 840
    :cond_1
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioAlbumList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private convToQueryConditionAlbumYomi(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 0

    if-nez p2, :cond_0

    .line 965
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioAlbumList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    goto :goto_0

    .line 968
    :cond_0
    const-string p0, "album_id = "

    const/4 p1, 0x0

    invoke-static {p2, p0, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    const/4 p2, -0x1

    if-eq p0, p2, :cond_1

    .line 971
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p2, p0

    invoke-static {p1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioAlbumMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, p1

    :goto_0
    return-object p0
.end method

.method private convToQueryConditionArtist(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 6

    .line 851
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioArtistList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    if-eqz p2, :cond_3

    .line 854
    const-string p4, "_id"

    sget-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, p4, p2, p3, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p4

    .line 856
    array-length v0, p4

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_1

    .line 859
    aget v4, p4, v2

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    .line 860
    const-string v3, "artist_id"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object v3

    .line 861
    invoke-interface {p1, v3}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    const/4 v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-nez v3, :cond_3

    .line 867
    sget-object p4, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    const-string v0, "artist"

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetStrings(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[Ljava/lang/String;

    move-result-object p0

    .line 869
    array-length p2, p0

    :goto_1
    if-ge v1, p2, :cond_3

    .line 871
    aget-object p3, p0, v1

    if-eqz p3, :cond_2

    .line 872
    invoke-static {v0, p3}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p3

    .line 873
    invoke-interface {p1, p3}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    return-object p1
.end method

.method private convToQueryConditionArtistYomi(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 0

    if-nez p2, :cond_0

    .line 984
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioArtistList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    goto :goto_0

    .line 987
    :cond_0
    const-string p0, "artist_id = "

    const/4 p1, 0x0

    invoke-static {p2, p0, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    const/4 p2, -0x1

    if-eq p0, p2, :cond_1

    .line 990
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p2, p0

    invoke-static {p1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioArtistMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, p1

    :goto_0
    return-object p0
.end method

.method private convToQueryConditionAudioInfo(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 5

    .line 937
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    if-eqz p2, :cond_1

    .line 940
    sget-object p4, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    const-string v0, "_id"

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object v1

    .line 942
    array-length v2, v1

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-lez v2, :cond_0

    aget v1, v1, v4

    if-eq v1, v3, :cond_0

    .line 944
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object v0

    .line 945
    invoke-interface {p1, v0}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    .line 948
    :cond_0
    const-string v0, "cleanup_flag"

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p0

    .line 950
    array-length p2, p0

    if-lez p2, :cond_1

    aget p0, p0, v4

    if-eq p0, v3, :cond_1

    .line 952
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p0

    .line 953
    invoke-interface {p1, p0}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    :cond_1
    return-object p1
.end method

.method private convToQueryConditionGenre(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 1

    .line 1000
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioGenreList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    if-nez p2, :cond_0

    return-object p1

    .line 1005
    :cond_0
    const-string p4, "name"

    sget-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, p4, p2, p3, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetStrings(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    .line 1006
    aget-object p0, p0, p2

    if-eqz p0, :cond_1

    .line 1008
    const-string p2, "genre"

    invoke-static {p2, p0}, Lcom/sony/walkman/mediadb/Selection;->like(Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    :cond_1
    return-object p1
.end method

.method private convToQueryConditionPlaylist(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 6

    .line 885
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioPlaylistList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    if-eqz p2, :cond_5

    .line 893
    sget-object p4, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    const-string v0, "_id"

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p4

    .line 895
    array-length v1, p4

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    .line 897
    aget v4, p4, v3

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    .line 898
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object v4

    invoke-interface {p1, v4}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 906
    :cond_1
    sget-object p4, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    const-string v0, "name"

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetStrings(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[Ljava/lang/String;

    move-result-object p4

    .line 908
    array-length v1, p4

    move v3, v2

    .line 909
    :goto_1
    const-string v4, "title"

    if-ge v3, v1, :cond_3

    .line 910
    aget-object v5, p4, v3

    if-eqz v5, :cond_2

    .line 911
    invoke-static {v4, v5}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object v4

    invoke-interface {p1, v4}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const/4 p4, 0x1

    .line 917
    new-array p4, p4, [Ljava/util/regex/Pattern;

    sget-object v1, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->NOT_IN_REGEXP:Ljava/util/regex/Pattern;

    aput-object v1, p4, v2

    invoke-direct {p0, v0, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetStrings(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[Ljava/lang/String;

    move-result-object p0

    .line 922
    array-length p2, p0

    :goto_2
    if-ge v2, p2, :cond_5

    .line 924
    aget-object p3, p0, v2

    if-eqz p3, :cond_4

    .line 925
    invoke-static {v4, p3}, Lcom/sony/walkman/mediadb/Selection;->ne(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p3

    invoke-interface {p1, p3}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    return-object p1
.end method

.method private convToQueryConditionTrack(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 1

    if-nez p3, :cond_0

    .line 781
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    return-object p0

    .line 785
    :cond_0
    sget-object p1, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    const-string p2, "artist_id"

    invoke-direct {p0, p2, p3, p4, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p2

    const/4 p5, 0x0

    .line 788
    aget p2, p2, p5

    const/4 v0, -0x1

    if-eq p2, v0, :cond_1

    .line 790
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p1, p2

    invoke-static {p0, p1, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioArtistMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    return-object p0

    .line 794
    :cond_1
    const-string p2, "album_id"

    invoke-direct {p0, p2, p3, p4, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p2

    .line 797
    aget p2, p2, p5

    if-eq p2, v0, :cond_2

    .line 799
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long p1, p2

    invoke-static {p0, p1, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioAlbumMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    return-object p0

    .line 803
    :cond_2
    const-string p2, "_data"

    invoke-direct {p0, p2, p3, p4, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetStrings(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[Ljava/lang/String;

    move-result-object p2

    .line 805
    aget-object p2, p2, p5

    if-eqz p2, :cond_3

    .line 807
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionMedia(Lcom/sony/walkman/mediadb/Constant$Volume;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    return-object p0

    .line 810
    :cond_3
    invoke-direct {p0, p3, p4, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionTrackWithTrackId(Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    if-eqz p1, :cond_4

    return-object p1

    .line 816
    :cond_4
    sget-object p1, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->NEGATIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, p3, p4, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryConditionTrackWithTrackId(Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    if-eqz p0, :cond_5

    return-object p0

    .line 822
    :cond_5
    sget-object p0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p0}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    return-object p0
.end method

.method private convToQueryConditionTrackWithTrackId(Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 2

    .line 762
    const-string v0, "_id"

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p0

    .line 765
    array-length p1, p0

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-ne p1, p2, :cond_1

    .line 766
    aget p2, p0, p3

    const/4 v1, -0x1

    if-eq p2, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_2

    .line 767
    :cond_1
    :goto_0
    sget-object p2, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p2

    :goto_1
    if-ge p3, p1, :cond_2

    .line 769
    aget v1, p0, p3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object v1

    .line 770
    invoke-interface {p2, v1}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_2
    move-object p0, p2

    :goto_2
    return-object p0
.end method

.method private convToRawProjection(I[Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    if-eqz p2, :cond_5

    .line 1206
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    .line 1208
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_2

    .line 1209
    aget-object v2, p2, v1

    invoke-static {p1, v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToRawColumnName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 1211
    const-string v3, "smfmf_versions"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1212
    const-string v3, "smfmf_12tonev1_state"

    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1213
    const-string v3, "smfmf_12tonev2_state"

    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1215
    :cond_0
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p2, 0x1

    if-ne p1, p2, :cond_3

    .line 1219
    const-string p2, "album"

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1220
    const-string p2, "album_sortstr"

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    const/4 p2, 0x2

    if-ne p1, p2, :cond_4

    .line 1223
    const-string p1, "artist"

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1224
    const-string p1, "artist_sortstr"

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1227
    :cond_4
    new-array p1, v0, [Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0

    .line 1203
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method private deleteId(I)I
    .locals 3

    .line 1606
    sget-object v0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createDeleteCondition(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/DeleteCondition;

    move-result-object p1

    .line 1609
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->delete(Lcom/sony/walkman/mediadb/DeleteCondition;)I

    move-result p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 1611
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private executeQuery(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)Landroid/database/Cursor;
    .locals 9

    if-eqz p1, :cond_3

    .line 1707
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_0

    .line 1711
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object v0, p0

    move v1, v7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    .line 1714
    invoke-direct/range {v0 .. v6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryCondition(ILandroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    if-eq p6, v8, :cond_1

    .line 1718
    invoke-interface {p1, p6}, Lcom/sony/walkman/mediadb/QueryCondition;->setWindowWidth(I)V

    .line 1721
    :cond_1
    invoke-direct {p0, v7, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToRawProjection(I[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 1733
    :try_start_0
    iget-object p4, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p4, p1, p3}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1735
    invoke-direct {p0, v7, p2, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getUnknownInfo(I[Ljava/lang/String;Landroid/database/Cursor;)Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;

    move-result-object p0

    .line 1736
    new-instance p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;

    invoke-direct {p2, v7, p1, p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor;-><init>(ILandroid/database/Cursor;Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;)V
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    move-object p0, p2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return-object p0

    .line 1739
    :catch_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "invalid parameter for query"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1700
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "uri cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getArtistImageBlob(J)[B
    .locals 1

    .line 1292
    sget-object v0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {v0, p1, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionArtist(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    .line 1297
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->ARTIST_IMAGE_RAW_PROJ:[Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    .line 1304
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1305
    const-string p1, "artist_image"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1308
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_1
    :goto_0
    return-object p1

    .line 1299
    :catch_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "invalid parameter for getArtistImageBlob"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getCoverArtBlob(J)[B
    .locals 1

    .line 1237
    sget-object v0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {v0, p1, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAlbum(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    .line 1242
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->ALBUM_ART_RAW_PROJ:[Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    .line 1249
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1250
    const-string p1, "album_rep_media_coverart"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1253
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_1
    :goto_0
    return-object p1

    .line 1244
    :catch_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "invalid parameter for getCoverArtBlob"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getCoverart(J)Lcom/sony/walkman/mediadb/CoverArt;
    .locals 0

    .line 1277
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getCoverArtBlob(J)[B

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1279
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    const-class p2, Lcom/sony/walkman/mediadb/CoverArt;

    invoke-virtual {p0, p1, p2}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->getRichMetadata([BLjava/lang/Class;)Lcom/sony/walkman/mediadb/RichMetadata;

    move-result-object p0

    check-cast p0, Lcom/sony/walkman/mediadb/CoverArt;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private getFirstMediaIdInArtist(J)J
    .locals 1

    .line 1635
    sget-object v0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {v0, p1, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioArtistMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    .line 1640
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->PROJECTION_ID:[Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    const-wide/16 p1, -0x1

    if-eqz p0, :cond_1

    .line 1647
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1648
    const-string p1, "_id"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1651
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_1
    :goto_1
    return-wide p1
.end method

.method private static getIdFromString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    if-eqz p1, :cond_0

    .line 1400
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p2, :cond_1

    .line 1401
    invoke-virtual {p0, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    .line 1403
    :goto_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1404
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    .line 1391
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 1392
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p2, :cond_1

    .line 1393
    invoke-virtual {p0, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    .line 1395
    :goto_1
    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1396
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I
    .locals 5

    const/4 p0, -0x1

    .line 660
    filled-new-array {p0}, [I

    move-result-object v0

    if-eqz p2, :cond_a

    .line 664
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a

    if-nez p4, :cond_0

    goto/16 :goto_7

    .line 669
    :cond_0
    array-length p1, p4

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_a

    .line 671
    aget-object v3, p4, v2

    invoke-virtual {v3, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 673
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 674
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->pattern()Ljava/util/regex/Pattern;

    move-result-object p1

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->EQUAL_ID_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 675
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->groupCount()I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    filled-new-array {p0}, [I

    move-result-object v0

    goto/16 :goto_6

    .line 678
    :cond_1
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->pattern()Ljava/util/regex/Pattern;

    move-result-object p1

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->ARGS_EQUAL_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    if-eqz p3, :cond_2

    array-length p1, p3

    if-lez p1, :cond_2

    .line 680
    aget-object p0, p3, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    filled-new-array {p0}, [I

    move-result-object v0

    goto :goto_6

    .line 683
    :cond_2
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->pattern()Ljava/util/regex/Pattern;

    move-result-object p1

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->IN_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->pattern()Ljava/util/regex/Pattern;

    move-result-object p1

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->NOT_IN_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 684
    :cond_3
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->groupCount()I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 685
    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 686
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    array-length p1, p2

    goto :goto_1

    :cond_4
    move p1, v1

    :goto_1
    if-eqz p3, :cond_5

    .line 687
    array-length p4, p3

    array-length v2, p2

    if-ne p4, v2, :cond_5

    const/4 p4, 0x1

    goto :goto_2

    :cond_5
    move p4, v1

    :goto_2
    if-lez p1, :cond_8

    .line 690
    new-array v0, p1, [I

    :goto_3
    if-ge v1, p1, :cond_8

    .line 692
    aget-object v2, p2, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 693
    const-string v3, "?"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    if-eqz p4, :cond_6

    .line 694
    aget-object v2, p3, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    goto :goto_4

    :cond_6
    move v2, p0

    :goto_4
    aput v2, v0, v1

    goto :goto_5

    .line 696
    :cond_7
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_8
    :goto_6
    return-object v0

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_a
    :goto_7
    return-object v0
.end method

.method private getTargetStrings(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[Ljava/lang/String;
    .locals 5

    const/4 p0, 0x0

    .line 710
    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v0

    if-eqz p2, :cond_a

    .line 714
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a

    if-nez p4, :cond_0

    goto/16 :goto_7

    .line 719
    :cond_0
    array-length p1, p4

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_a

    .line 721
    aget-object v3, p4, v2

    invoke-virtual {v3, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 723
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 724
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->pattern()Ljava/util/regex/Pattern;

    move-result-object p1

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->EQUAL_STRING_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 725
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->groupCount()I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6

    .line 728
    :cond_1
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->pattern()Ljava/util/regex/Pattern;

    move-result-object p1

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->ARGS_EQUAL_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    if-eqz p3, :cond_2

    array-length p1, p3

    if-lez p1, :cond_2

    .line 730
    aget-object p0, p3, v1

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 733
    :cond_2
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->pattern()Ljava/util/regex/Pattern;

    move-result-object p1

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->IN_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->pattern()Ljava/util/regex/Pattern;

    move-result-object p1

    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->NOT_IN_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 734
    :cond_3
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->groupCount()I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 735
    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 736
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    array-length p1, p2

    goto :goto_1

    :cond_4
    move p1, v1

    :goto_1
    if-eqz p3, :cond_5

    .line 737
    array-length p4, p3

    array-length v2, p2

    if-ne p4, v2, :cond_5

    const/4 p4, 0x1

    goto :goto_2

    :cond_5
    move p4, v1

    :goto_2
    if-lez p1, :cond_8

    .line 739
    new-array v0, p1, [Ljava/lang/String;

    :goto_3
    if-ge v1, p1, :cond_8

    .line 741
    aget-object v2, p2, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 742
    const-string v3, "?"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    if-eqz p4, :cond_6

    .line 743
    aget-object v2, p3, v1

    goto :goto_4

    :cond_6
    move-object v2, p0

    :goto_4
    aput-object v2, v0, v1

    goto :goto_5

    .line 745
    :cond_7
    aput-object v2, v0, v1

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_8
    :goto_6
    return-object v0

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_a
    :goto_7
    return-object v0
.end method

.method private getTrackIdInPlaylist(II)I
    .locals 5

    const/4 v0, -0x1

    if-eq p2, v0, :cond_2

    .line 1569
    sget-object v1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v2, p2

    invoke-static {v1, v2, v3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioPlaylistMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p2

    .line 1575
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v1, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->PROJECTION_FOR_TRACK_ID_IN_PLAYLIST:[Ljava/lang/String;

    invoke-virtual {p0, p2, v1}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_2

    .line 1582
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1583
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result p2

    if-nez p2, :cond_1

    .line 1584
    const-string p2, "reference_id"

    invoke-interface {p0, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p0, p2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    int-to-long v3, p1

    cmp-long p2, v1, v3

    if-nez p2, :cond_0

    .line 1587
    const-string p1, "_id"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    move v0, p1

    goto :goto_1

    .line 1591
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1595
    :cond_1
    :goto_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_2

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw p1

    .line 1577
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_2
    return v0
.end method

.method private getUnknownInfo(I[Ljava/lang/String;Landroid/database/Cursor;)Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;
    .locals 4

    .line 1834
    array-length p0, p2

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-ge v0, p0, :cond_1

    aget-object v2, p2, v0

    .line 1835
    sget-object v3, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->UNKNOWN_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 1836
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    .line 1837
    invoke-virtual {v2, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x2

    .line 1838
    invoke-virtual {v2, p2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move-object p0, v1

    move-object p2, p0

    :goto_1
    if-eqz p0, :cond_2

    if-eqz p2, :cond_2

    .line 1844
    invoke-static {p1, p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToRawColumnName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1845
    invoke-interface {p3, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    .line 1846
    new-instance v1, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;

    invoke-direct {v1, p2, p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieCursor$UnknownInfo;-><init>(Ljava/lang/String;I)V

    :cond_2
    return-object v1
.end method

.method private insertAlbumYomi(Landroid/content/ContentValues;)V
    .locals 3

    .line 215
    const-string v0, "album_id"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 216
    const-string v2, "album_yomi"

    invoke-virtual {p1, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 218
    sget-object v2, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {v2, v0, v1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioAlbumMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v0

    .line 221
    const-string v1, "album_sortstr"

    invoke-direct {p0, p1, v1, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->insertYomiInternal(Ljava/lang/String;Ljava/lang/String;Lcom/sony/walkman/mediadb/QueryCondition;)V

    return-void
.end method

.method private insertArtistYomi(Landroid/content/ContentValues;)V
    .locals 3

    .line 225
    const-string v0, "artist_id"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 226
    const-string v2, "artist_yomi"

    invoke-virtual {p1, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 228
    sget-object v2, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {v2, v0, v1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioArtistMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v0

    .line 231
    const-string v1, "artist_sortstr"

    invoke-direct {p0, p1, v1, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->insertYomiInternal(Ljava/lang/String;Ljava/lang/String;Lcom/sony/walkman/mediadb/QueryCondition;)V

    return-void
.end method

.method private insertYomiInternal(Ljava/lang/String;Ljava/lang/String;Lcom/sony/walkman/mediadb/QueryCondition;)V
    .locals 5

    .line 236
    const-string v0, "Database error"

    .line 238
    :try_start_0
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->PROJECTION_FOR_YOMI:[Ljava/lang/String;

    invoke-virtual {v1, p3, v2}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p3
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_1

    .line 243
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    if-eqz p3, :cond_1

    .line 246
    :try_start_1
    invoke-interface {p3}, Landroid/database/Cursor;->moveToFirst()Z

    .line 248
    :cond_0
    const-string v2, "_id"

    invoke-interface {p3, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p3, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 250
    sget-object v4, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {v4, v2, v3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createUpdateCondition(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/UpdateCondition;

    move-result-object v2

    .line 252
    invoke-virtual {v1}, Landroid/content/ContentValues;->clear()V

    .line 253
    invoke-virtual {v1, p2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 255
    :try_start_2
    iget-object v3, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {v3, v2, v1}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->update(Lcom/sony/walkman/mediadb/UpdateCondition;Landroid/content/ContentValues;)I
    :try_end_2
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 259
    :try_start_3
    invoke-interface {p3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v2, :cond_0

    .line 261
    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    goto :goto_0

    .line 257
    :catch_0
    :try_start_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception p0

    .line 261
    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    throw p0

    :cond_1
    :goto_0
    return-void

    .line 240
    :catch_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private removeTrack(JLjava/lang/String;)Z
    .locals 1

    .line 1814
    const-string v0, "/mnt/sdcard/OMGAUDIO"

    invoke-virtual {p3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p0, 0x0

    return p0

    .line 1818
    :cond_0
    sget-object p3, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p3, p1, p2}, Lcom/sony/walkman/mediadb/BaseConditionFactory;->createDeleteCondition(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/DeleteCondition;

    move-result-object p1

    .line 1820
    sget-object p2, Lcom/sony/walkman/mediadb/DeleteCondition$DeleteOption;->DBENTRY_AND_MEDIAFILE:Lcom/sony/walkman/mediadb/DeleteCondition$DeleteOption;

    invoke-interface {p1, p2}, Lcom/sony/walkman/mediadb/DeleteCondition;->setDeleteOption(Lcom/sony/walkman/mediadb/DeleteCondition$DeleteOption;)V

    .line 1822
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->delete(Lcom/sony/walkman/mediadb/DeleteCondition;)I
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    .line 1824
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "invalid parameter. "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sony/walkman/mediadb/MediaDatabaseException;->getError()Lcom/sony/walkman/mediadb/MediaDatabaseException$Error;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private setLimit(ILcom/sony/walkman/mediadb/QueryCondition;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 0

    .line 1681
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object p2

    .line 1685
    :cond_0
    sget-object p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->LIMIT_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 1686
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1687
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->groupCount()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 1689
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1690
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 1691
    invoke-interface {p2, p0}, Lcom/sony/walkman/mediadb/QueryCondition;->setLimit(I)V

    :cond_1
    return-object p2
.end method

.method private setSortOrderDesc(ILcom/sony/walkman/mediadb/QueryCondition;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;
    .locals 0

    .line 1659
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object p2

    .line 1663
    :cond_0
    sget-object p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->DESC_REGEXP:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 1665
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1666
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->groupCount()I

    move-result p3

    invoke-virtual {p0, p3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 1668
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_1

    .line 1669
    invoke-static {p1, p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToRawColumnName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1671
    new-instance p1, Lcom/sony/walkman/mediadb/SortOrder;

    invoke-direct {p1}, Lcom/sony/walkman/mediadb/SortOrder;-><init>()V

    .line 1672
    sget-object p3, Lcom/sony/walkman/mediadb/SortOrder$Order;->DESCEND:Lcom/sony/walkman/mediadb/SortOrder$Order;

    invoke-virtual {p1, p0, p3}, Lcom/sony/walkman/mediadb/SortOrder;->add(Ljava/lang/String;Lcom/sony/walkman/mediadb/SortOrder$Order;)Lcom/sony/walkman/mediadb/SortOrder;

    .line 1673
    invoke-interface {p2, p1}, Lcom/sony/walkman/mediadb/QueryCondition;->setSortOrder(Lcom/sony/walkman/mediadb/SortOrder;)V

    :cond_1
    return-object p2
.end method

.method private update(JLandroid/content/ContentValues;)I
    .locals 1

    .line 1620
    sget-object v0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {v0, p1, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createUpdateCondition(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/UpdateCondition;

    move-result-object p1

    .line 1624
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1, p3}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->update(Lcom/sony/walkman/mediadb/UpdateCondition;Landroid/content/ContentValues;)I

    move-result p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 1626
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private updatePlaylistMember(IILandroid/content/ContentValues;)I
    .locals 2

    .line 495
    invoke-direct {p0, p2, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTrackIdInPlaylist(II)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    return p2

    .line 501
    :cond_0
    invoke-static {p3}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToRawContentValuesPlaylistMember(Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object p2

    .line 502
    sget-object p3, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v0, p1

    invoke-static {p3, v0, v1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createUpdateCondition(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/UpdateCondition;

    move-result-object p1

    .line 506
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1, p2}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->update(Lcom/sony/walkman/mediadb/UpdateCondition;Landroid/content/ContentValues;)I

    move-result p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 508
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public addAlbumArt([BJ)V
    .locals 7

    .line 1453
    const-string v0, "Database error"

    sget-object v1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {v1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioAlbumMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p2

    .line 1456
    const-string p3, "_id"

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object v1

    .line 1462
    :try_start_0
    iget-object v2, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {v2, p2, v1}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz p1, :cond_0

    .line 1469
    invoke-static {p1}, Lcom/sony/walkman/mediadb/RichMetadataFactory;->createCoverArt([B)Lcom/sony/walkman/mediadb/CoverArt;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p2, :cond_2

    .line 1474
    :try_start_1
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1476
    :cond_1
    invoke-interface {p2, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p2, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1478
    :try_start_2
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v2, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    const-string v5, "coverart"

    move-object v6, p1

    invoke-virtual/range {v1 .. v6}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->setRichMetadata(Lcom/sony/walkman/mediadb/Constant$Volume;JLjava/lang/String;Lcom/sony/walkman/mediadb/RichMetadata;)I
    :try_end_2
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1483
    :try_start_3
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v1, :cond_1

    .line 1485
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    goto :goto_1

    .line 1481
    :catch_0
    :try_start_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception p0

    .line 1485
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    throw p0

    :cond_2
    :goto_1
    return-void

    .line 1464
    :catch_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public addArtistImage(Ljava/lang/String;J)V
    .locals 6

    .line 1553
    invoke-direct {p0, p2, p3}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getFirstMediaIdInArtist(J)J

    move-result-wide v2

    const-wide/16 p2, -0x1

    cmp-long p2, v2, p2

    if-eqz p2, :cond_0

    .line 1555
    invoke-static {p1}, Lcom/sony/walkman/mediadb/RichMetadataFactory;->createCoverArt(Ljava/lang/String;)Lcom/sony/walkman/mediadb/CoverArt;

    move-result-object v5

    .line 1557
    :try_start_0
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    const-string v4, "artist_image"

    invoke-virtual/range {v0 .. v5}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->setRichMetadata(Lcom/sony/walkman/mediadb/Constant$Volume;JLjava/lang/String;Lcom/sony/walkman/mediadb/RichMetadata;)I
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public addArtistImage([BJ)V
    .locals 6

    .line 1534
    invoke-direct {p0, p2, p3}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getFirstMediaIdInArtist(J)J

    move-result-wide v2

    const-wide/16 p2, -0x1

    cmp-long p2, v2, p2

    if-eqz p2, :cond_0

    .line 1536
    invoke-static {p1}, Lcom/sony/walkman/mediadb/RichMetadataFactory;->createCoverArt([B)Lcom/sony/walkman/mediadb/CoverArt;

    move-result-object v5

    .line 1538
    :try_start_0
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    const-string v4, "artist_image"

    invoke-virtual/range {v0 .. v5}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->setRichMetadata(Lcom/sony/walkman/mediadb/Constant$Volume;JLjava/lang/String;Lcom/sony/walkman/mediadb/RichMetadata;)I
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public addGenre(Ljava/lang/String;J)V
    .locals 2

    .line 1515
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1516
    const-string v1, "genre"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1517
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p1, p2, p3}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createUpdateCondition(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/UpdateCondition;

    move-result-object p1

    .line 1520
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1, v0}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->update(Lcom/sony/walkman/mediadb/UpdateCondition;Landroid/content/ContentValues;)I
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1522
    :catch_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public addSmfmfData([BJ)V
    .locals 6

    .line 1494
    :try_start_0
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    const-string v4, "smfmf"

    const-class v5, Lcom/sony/walkman/mediadb/Smfmf;

    move-wide v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->getRichMetadata(Lcom/sony/walkman/mediadb/Constant$Volume;JLjava/lang/String;Ljava/lang/Class;)Lcom/sony/walkman/mediadb/RichMetadata;

    move-result-object v0

    check-cast v0, Lcom/sony/walkman/mediadb/Smfmf;
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 1500
    :goto_0
    invoke-static {p1}, Lcom/sony/walkman/mediadb/RichMetadataFactory;->createSmfmf([B)Lcom/sony/walkman/mediadb/Smfmf;

    move-result-object p1

    if-eqz v0, :cond_0

    .line 1503
    invoke-interface {p1, v0}, Lcom/sony/walkman/mediadb/Smfmf;->merge(Lcom/sony/walkman/mediadb/Smfmf;)Lcom/sony/walkman/mediadb/Smfmf;

    move-result-object p1

    :cond_0
    move-object v5, p1

    .line 1507
    :try_start_1
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    const-string v4, "smfmf"

    move-wide v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->setRichMetadata(Lcom/sony/walkman/mediadb/Constant$Volume;JLjava/lang/String;Lcom/sony/walkman/mediadb/RichMetadata;)I
    :try_end_1
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    .line 1509
    :catch_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .locals 7

    .line 416
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v0

    const/16 v1, 0x12c

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4

    .line 419
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/members"

    invoke-static {p1, v0, v1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 422
    array-length v1, p2

    if-eqz v1, :cond_3

    .line 423
    array-length p1, p2

    new-array p1, p1, [Landroid/content/ContentValues;

    .line 425
    :goto_0
    array-length v1, p2

    if-ge v2, v1, :cond_2

    .line 426
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 427
    aget-object v3, p2, v2

    const-string v4, "audio_id"

    invoke-virtual {v3, v4}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, -0x1

    if-eqz v3, :cond_0

    .line 429
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eq v5, v4, :cond_0

    .line 430
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-long v5, v3

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v5, "_id"

    invoke-virtual {v1, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 432
    :cond_0
    aget-object v3, p2, v2

    const-string v5, "play_order"

    invoke-virtual {v3, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 434
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eq v5, v4, :cond_1

    .line 435
    const-string v4, "child_index"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 437
    :cond_1
    aput-object v1, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 440
    :cond_2
    sget-object p2, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v0, v0

    invoke-static {p2, v0, v1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createInsertConditionIntoPlaylist(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/InsertCondition;

    move-result-object p2

    .line 442
    sget-object v0, Lcom/sony/walkman/mediadb/InsertCondition$InsertOption;->OMIT_VERIFICATION:Lcom/sony/walkman/mediadb/InsertCondition$InsertOption;

    invoke-interface {p2, v0}, Lcom/sony/walkman/mediadb/InsertCondition;->addOption(Lcom/sony/walkman/mediadb/InsertCondition$InsertOption;)Lcom/sony/walkman/mediadb/InsertCondition;

    .line 445
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p2, p1}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->bulkInsert(Lcom/sony/walkman/mediadb/InsertCondition;[Landroid/content/ContentValues;)I

    move-result v2
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 453
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "invalid parameter for bulkInsert. "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sony/walkman/mediadb/MediaDatabaseException;->getError()Lcom/sony/walkman/mediadb/MediaDatabaseException$Error;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 458
    :cond_3
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->bulkInsert(Landroid/net/Uri;[Landroid/content/ContentValues;)I

    move-result v2

    :cond_4
    :goto_1
    return v2
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 7

    .line 341
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v0

    const/16 v1, 0x12c

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 343
    const-string v4, "_id"

    const/4 v5, 0x0

    if-ne v0, v1, :cond_6

    .line 344
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "/"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "/members"

    invoke-static {p1, p3, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 346
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_5

    .line 347
    const-string p3, "audio_id"

    invoke-virtual {p2, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 348
    sget-object v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, p3, p2, v3, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p2

    .line 350
    array-length p3, p2

    move v0, v5

    :goto_0
    if-ge v5, p3, :cond_1

    .line 352
    aget v1, p2, v5

    invoke-direct {p0, v1, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTrackIdInPlaylist(II)I

    move-result v1

    if-eq v1, v2, :cond_0

    .line 354
    invoke-direct {p0, v1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->deleteId(I)I

    move-result v1

    add-int/2addr v0, v1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    move v5, v0

    goto/16 :goto_4

    .line 357
    :cond_2
    invoke-virtual {p2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 358
    sget-object p1, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, v4, p2, v3, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p1

    .line 360
    array-length p2, p1

    move p3, v5

    :goto_1
    if-ge v5, p2, :cond_7

    .line 362
    aget v0, p1, v5

    if-eq v0, v2, :cond_3

    .line 363
    invoke-direct {p0, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->deleteId(I)I

    move-result v0

    add-int/2addr p3, v0

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 366
    :cond_4
    const-string p1, "playlist_id"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_d

    .line 367
    sget-object p3, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, p1, p2, v3, p3}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p1

    .line 370
    array-length p2, p1

    if-lez p2, :cond_d

    .line 371
    aget p1, p1, v5

    if-eq p1, v2, :cond_d

    .line 372
    invoke-direct {p0, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->clearPlaylistMembers(I)V

    goto/16 :goto_4

    .line 376
    :cond_5
    invoke-direct {p0, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->clearPlaylistMembers(I)V

    goto/16 :goto_4

    :cond_6
    if-nez v0, :cond_8

    .line 379
    sget-object p1, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, v4, p2, p3, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p1

    .line 381
    array-length p2, p1

    move p3, v5

    :goto_2
    if-ge v5, p2, :cond_7

    .line 383
    aget v0, p1, v5

    invoke-direct {p0, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->deleteId(I)I

    move-result v0

    add-int/2addr p3, v0

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_7
    move v5, p3

    goto :goto_4

    :cond_8
    const/16 v1, 0xa

    const/4 v6, 0x3

    if-ne v0, v1, :cond_9

    .line 386
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 387
    invoke-direct {p0, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->deleteId(I)I

    move-result v5

    goto :goto_4

    :cond_9
    const/4 v1, 0x6

    if-ne v0, v1, :cond_b

    .line 389
    sget-object p1, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, v4, p2, p3, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p1

    .line 391
    array-length p2, p1

    move p3, v5

    :goto_3
    if-ge v5, p2, :cond_7

    .line 393
    aget v0, p1, v5

    if-eq v0, v2, :cond_a

    .line 394
    invoke-direct {p0, v0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->deleteId(I)I

    move-result v0

    add-int/2addr p3, v0

    :cond_a
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_b
    const/16 v1, 0xc8

    if-ne v0, v1, :cond_c

    .line 398
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1

    .line 399
    invoke-virtual {p0, v3, p1, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->addAlbumArt([BJ)V

    goto :goto_4

    .line 402
    :cond_c
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5

    :cond_d
    :goto_4
    return v5
.end method

.method public getCapability()Lcom/sonyericsson/mediaproxy/content/Capability;
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mCapability:Lcom/sonyericsson/mediaproxy/content/Capability;

    return-object p0
.end method

.method public getColumnName(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1366
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToMediaRawColumnName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNeverPlayedPlaylistCursor(J[Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1

    .line 1770
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p1}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionAudioMediaList(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    const/4 p2, 0x0

    .line 1772
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "play_count"

    invoke-static {v0, p2}, Lcom/sony/walkman/mediadb/Selection;->eq(Ljava/lang/String;Ljava/lang/Object;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p2

    .line 1773
    invoke-static {v0}, Lcom/sony/walkman/mediadb/Selection;->isNull(Ljava/lang/String;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object v0

    .line 1774
    invoke-virtual {p2, v0}, Lcom/sony/walkman/mediadb/Selection;->or(Lcom/sony/walkman/mediadb/Selection;)Lcom/sony/walkman/mediadb/Selection;

    move-result-object p2

    .line 1776
    invoke-interface {p1, p2}, Lcom/sony/walkman/mediadb/QueryCondition;->addSelection(Lcom/sony/walkman/mediadb/Selection;)V

    .line 1780
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1, p3}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 1782
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getRawUri(Landroid/net/Uri;)Landroid/net/Uri;
    .locals 7

    if-eqz p1, :cond_1

    .line 1380
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v1

    const/4 v0, -0x1

    if-ne v1, v0, :cond_0

    return-object p1

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    .line 1385
    invoke-direct/range {v0 .. v6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryCondition(ILandroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p0

    .line 1386
    invoke-interface {p0}, Lcom/sony/walkman/mediadb/QueryCondition;->createResolverArgs()Lcom/sony/walkman/mediadb/QueryCondition$ResolverArgs;

    move-result-object p0

    invoke-interface {p0}, Lcom/sony/walkman/mediadb/QueryCondition$ResolverArgs;->getUri()Landroid/net/Uri;

    move-result-object p0

    return-object p0

    .line 1373
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "uri cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getSyncLyrics(I)Lcom/sonyericsson/mediaproxy/content/lyrics/Lyric;
    .locals 6

    .line 637
    :try_start_0
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v2, p1

    const-string v4, "synclyric"

    const-class v5, Lcom/sony/walkman/mediadb/SyncLyric;

    invoke-virtual/range {v0 .. v5}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->getRichMetadata(Lcom/sony/walkman/mediadb/Constant$Volume;JLjava/lang/String;Ljava/lang/Class;)Lcom/sony/walkman/mediadb/RichMetadata;

    move-result-object p0

    check-cast p0, Lcom/sony/walkman/mediadb/SyncLyric;
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    .line 644
    new-instance p1, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;

    invoke-direct {p1, p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieSyncLyric;-><init>(Lcom/sony/walkman/mediadb/SyncLyric;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1

    .line 641
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getTrackUri(I)Landroid/net/Uri;
    .locals 3

    .line 1333
    sget-object v0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v1, p1

    invoke-static {v0, v1, v2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createQueryConditionMedia(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    .line 1336
    const-string v0, "_id"

    const-string v1, "filepath"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 1341
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1, v0}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1343
    :catch_0
    const-string p0, "MediaProxyContent"

    const-string p1, "query error in getTrackUri"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object p0, v2

    :goto_0
    if-eqz p0, :cond_1

    .line 1349
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1350
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1351
    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    .line 1352
    invoke-virtual {v0, p1}, Landroid/net/Uri$Builder;->path(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 1353
    const-string p1, "file"

    invoke-virtual {v0, p1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 1354
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, p1

    .line 1357
    :cond_0
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw p1

    :cond_1
    :goto_1
    return-object v2
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    .line 623
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v1

    const/4 v0, -0x1

    if-ne v1, v0, :cond_0

    .line 625
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    .line 627
    invoke-direct/range {v0 .. v6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryCondition(ILandroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    .line 628
    invoke-interface {p1}, Lcom/sony/walkman/mediadb/QueryCondition;->createResolverArgs()Lcom/sony/walkman/mediadb/QueryCondition$ResolverArgs;

    move-result-object p1

    .line 629
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-interface {p1}, Lcom/sony/walkman/mediadb/QueryCondition$ResolverArgs;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public hasAlbumArt(J)Z
    .locals 0

    .line 1267
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getCoverArtBlob(J)[B

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public hasArtistImage(J)Z
    .locals 0

    .line 1322
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getArtistImageBlob(J)[B

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 8

    .line 273
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v0

    const/4 v1, 0x6

    .line 275
    const-string v2, "invalid parameter for insert"

    if-ne v0, v1, :cond_0

    .line 276
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p1}, Lcom/sony/walkman/mediadb/BaseConditionFactory;->createInsertConditionPlaylist(Lcom/sony/walkman/mediadb/Constant$Volume;)Lcom/sony/walkman/mediadb/InsertCondition;

    move-result-object p1

    .line 278
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 279
    const-string v1, "name"

    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 280
    const-string v1, "title"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1, v0}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->insert(Lcom/sony/walkman/mediadb/InsertCondition;Landroid/content/ContentValues;)J

    move-result-wide p0

    .line 284
    sget-object p2, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    .line 292
    :catch_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    const/16 v1, 0x12c

    if-ne v0, v1, :cond_2

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "/members"

    invoke-static {p1, v0, v1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    int-to-long v0, p1

    .line 298
    sget-object p1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {p1, v0, v1}, Lcom/sony/walkman/mediadb/BaseConditionFactory;->createInsertConditionIntoPlaylist(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/InsertCondition;

    move-result-object p1

    .line 300
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 301
    const-string v4, "audio_id"

    invoke-virtual {p2, v4}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 303
    const-string v6, "_id"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 306
    :cond_1
    :try_start_1
    iget-object v6, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {v6, p1, v3}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->insert(Lcom/sony/walkman/mediadb/InsertCondition;Landroid/content/ContentValues;)J
    :try_end_1
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_1 .. :try_end_1} :catch_1

    .line 311
    const-string p1, "play_order"

    invoke-virtual {p2, p1}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 312
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eq p1, v5, :cond_5

    long-to-int p1, v0

    .line 313
    invoke-direct {p0, p1, v4, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->updatePlaylistMember(IILandroid/content/ContentValues;)I

    goto :goto_0

    .line 308
    :catch_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    const/16 v1, 0x2712

    if-ne v0, v1, :cond_3

    .line 317
    invoke-direct {p0, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->insertAlbumYomi(Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_3
    const/16 v1, 0x2713

    if-ne v0, v1, :cond_4

    .line 319
    invoke-direct {p0, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->insertArtistYomi(Landroid/content/ContentValues;)V

    goto :goto_0

    :cond_4
    const/16 v1, 0x2714

    if-ne v0, v1, :cond_6

    .line 321
    const-string v0, "pos_x"

    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    const-string v0, "pos_y"

    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    const-string v0, "height"

    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    const-string v0, "width"

    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->addFaceInfo(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;J)V

    :cond_5
    :goto_0
    const/4 p0, 0x0

    goto :goto_1

    .line 328
    :cond_6
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public isArtistAlbumSortedByYomi()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public isPlaylistUserCreated(J)Z
    .locals 9

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1415
    :cond_0
    sget-object v0, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 1418
    const-string p1, "playlist_type"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v3, 0xa

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    .line 1422
    invoke-direct/range {v2 .. v8}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryCondition(ILandroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object v0

    .line 1426
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, v0, p2}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->query(Lcom/sony/walkman/mediadb/QueryCondition;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_1

    return v1

    .line 1436
    :cond_1
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1437
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p2, 0x6

    if-ne p1, p2, :cond_2

    const/4 v1, 0x1

    .line 1444
    :cond_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return v1

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw p1

    .line 1428
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isTitleSortedByYomi()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public moveItem(JII)Z
    .locals 8

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-eqz v0, :cond_1

    const/4 v0, -0x1

    if-eq p3, v0, :cond_1

    if-eq p4, v0, :cond_1

    .line 585
    sget-object v1, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v4, p3

    int-to-long v6, p4

    move-wide v2, p1

    invoke-static/range {v1 .. v7}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createMoveItemUpdateCondition(Lcom/sony/walkman/mediadb/Constant$Volume;JJJ)Lcom/sony/walkman/mediadb/UpdateCondition;

    move-result-object p1

    .line 588
    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    .line 590
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1, p2}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->update(Lcom/sony/walkman/mediadb/UpdateCondition;Landroid/content/ContentValues;)I

    move-result p0
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    .line 592
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 582
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "invalid parameter for moveItem"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    .locals 7

    .line 466
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v1

    const/4 v0, -0x1

    if-ne v1, v0, :cond_0

    .line 468
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    .line 471
    invoke-direct/range {v0 .. v6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryCondition(ILandroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    .line 472
    invoke-interface {p1}, Lcom/sony/walkman/mediadb/QueryCondition;->createResolverArgs()Lcom/sony/walkman/mediadb/QueryCondition$ResolverArgs;

    move-result-object p1

    .line 474
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-interface {p1}, Lcom/sony/walkman/mediadb/QueryCondition$ResolverArgs;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    :goto_0
    return-void
.end method

.method public openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 162
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v0

    const/16 v1, 0xc8

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 166
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x28

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 167
    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 169
    invoke-direct {p0, v0, v1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getCoverart(J)Lcom/sony/walkman/mediadb/CoverArt;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 171
    invoke-interface {p0}, Lcom/sony/walkman/mediadb/CoverArt;->getRawDataInputStream()Ljava/io/InputStream;

    move-result-object v2

    goto/16 :goto_0

    :cond_0
    const/16 v1, 0x64

    .line 174
    const-string v3, "invalid parameter for openInputStream"

    const-string v4, "/"

    if-ne v0, v1, :cond_1

    .line 175
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 176
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 177
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 180
    :try_start_0
    iget-object v4, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v5, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v6, p1

    const-string v8, "coverart"

    const-class v9, Lcom/sony/walkman/mediadb/CoverArt;

    invoke-virtual/range {v4 .. v9}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->getRichMetadata(Lcom/sony/walkman/mediadb/Constant$Volume;JLjava/lang/String;Ljava/lang/Class;)Lcom/sony/walkman/mediadb/RichMetadata;

    move-result-object p0

    check-cast p0, Lcom/sony/walkman/mediadb/CoverArt;

    if-eqz p0, :cond_4

    .line 184
    invoke-interface {p0}, Lcom/sony/walkman/mediadb/CoverArt;->getRawDataInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 188
    :catch_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    const/16 v1, 0xd2

    if-ne v0, v1, :cond_2

    goto :goto_0

    :cond_2
    const/16 v1, 0x2715

    if-ne v0, v1, :cond_3

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonyericsson/mediaextra/provider/MediaExtraStore$SmfmfInfo;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 196
    invoke-static {p1, v0, v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 199
    :try_start_1
    iget-object v4, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    sget-object v5, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    int-to-long v6, p1

    const-string v8, "smfmf"

    const-class v9, Lcom/sony/walkman/mediadb/Smfmf;

    invoke-virtual/range {v4 .. v9}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->getRichMetadata(Lcom/sony/walkman/mediadb/Constant$Volume;JLjava/lang/String;Ljava/lang/Class;)Lcom/sony/walkman/mediadb/RichMetadata;

    move-result-object p0

    check-cast p0, Lcom/sony/walkman/mediadb/Smfmf;

    if-eqz p0, :cond_4

    .line 202
    invoke-interface {p0}, Lcom/sony/walkman/mediadb/Smfmf;->getInputStream()Ljava/io/InputStream;

    move-result-object p0
    :try_end_1
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_1 .. :try_end_1} :catch_1

    move-object v2, p0

    goto :goto_0

    .line 205
    :catch_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 208
    :cond_3
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    :cond_4
    :goto_0
    return-object v2

    .line 154
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 7

    const/4 v6, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 141
    invoke-direct/range {v0 .. v6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->executeQuery(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method public queryWithSetCursorWindowWidth(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)Landroid/database/Cursor;
    .locals 0

    .line 148
    invoke-direct/range {p0 .. p6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->executeQuery(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;I)Landroid/database/Cursor;

    move-result-object p0

    return-object p0
.end method

.method public registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    .locals 7

    .line 604
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v1

    const/4 v0, -0x1

    if-ne v1, v0, :cond_0

    .line 606
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    .line 608
    invoke-direct/range {v0 .. v6}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->convToQueryCondition(ILandroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Lcom/sony/walkman/mediadb/QueryCondition;

    move-result-object p1

    .line 609
    invoke-interface {p1}, Lcom/sony/walkman/mediadb/QueryCondition;->createResolverArgs()Lcom/sony/walkman/mediadb/QueryCondition$ResolverArgs;

    move-result-object p1

    .line 610
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-interface {p1}, Lcom/sony/walkman/mediadb/QueryCondition$ResolverArgs;->getUri()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :goto_0
    return-void
.end method

.method public removeTracks(Landroid/database/Cursor;Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;)V
    .locals 4

    if-eqz p1, :cond_4

    .line 1793
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1795
    :cond_0
    const-string v0, "_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 1796
    const-string v1, "_data"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    if-eqz p2, :cond_2

    .line 1799
    invoke-interface {p2, v0}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;->filter(I)Z

    move-result v2

    if-eqz v2, :cond_1

    int-to-long v2, v0

    invoke-direct {p0, v2, v3, v1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->removeTrack(JLjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1800
    invoke-interface {p2, v0}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;->onDeleted(I)V

    goto :goto_0

    .line 1802
    :cond_1
    invoke-interface {p2, v0}, Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper$RemoveListener;->onFailed(I)V

    goto :goto_0

    :cond_2
    int-to-long v2, v0

    .line 1806
    invoke-direct {p0, v2, v3, v1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->removeTrack(JLjava/lang/String;)Z

    .line 1809
    :goto_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_0

    :cond_3
    return-void

    .line 1790
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "null tracks cursor is not allowed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setPlayed(J)V
    .locals 2

    .line 516
    sget-object v0, Lcom/sony/walkman/mediadb/Constant$Volume;->DEFAULT:Lcom/sony/walkman/mediadb/Constant$Volume;

    invoke-static {v0, p1, p2}, Lcom/sony/walkman/mediadb/SmartConditionFactory;->createUpdateCondition(Lcom/sony/walkman/mediadb/Constant$Volume;J)Lcom/sony/walkman/mediadb/UpdateCondition;

    move-result-object p1

    .line 519
    new-instance p2, Landroid/content/ContentValues;

    invoke-direct {p2}, Landroid/content/ContentValues;-><init>()V

    const/4 v0, 0x1

    .line 520
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "play_count"

    invoke-virtual {p2, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 522
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->mClient:Lcom/sony/walkman/mediadb/MediaDatabaseClient;

    invoke-virtual {p0, p1, p2}, Lcom/sony/walkman/mediadb/MediaDatabaseClient;->update(Lcom/sony/walkman/mediadb/UpdateCondition;Landroid/content/ContentValues;)I
    :try_end_0
    .catch Lcom/sony/walkman/mediadb/MediaDatabaseException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 524
    :catch_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Database error"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public unregisterContentObserver(Landroid/database/ContentObserver;)V
    .locals 0

    .line 617
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 6

    .line 532
    invoke-static {p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->uriMatch(Landroid/net/Uri;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 534
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    goto/16 :goto_4

    .line 536
    :cond_0
    const-string v2, "_id"

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    const/16 v4, 0x2710

    if-ne v0, v4, :cond_1

    goto :goto_2

    :cond_1
    const/4 v4, 0x6

    if-ne v0, v4, :cond_3

    .line 551
    invoke-static {p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToRawContentValuesPlaylist(Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object p1

    .line 552
    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, v2, p3, p4, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p2

    .line 555
    array-length p3, p2

    move p4, v3

    :goto_0
    if-ge v3, p3, :cond_8

    .line 557
    aget v0, p2, v3

    if-eq v0, v1, :cond_2

    int-to-long v4, v0

    .line 558
    invoke-direct {p0, v4, v5, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->update(JLandroid/content/ContentValues;)I

    move-result v0

    add-int/2addr p4, v0

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const/16 v2, 0x12c

    if-ne v0, v2, :cond_9

    .line 562
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/provider/MediaStore$Audio$Playlists;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "/members"

    invoke-static {p1, v0, v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getIdFromUri(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 564
    const-string v0, "audio_id"

    sget-object v2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, v0, p3, p4, v2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p3

    .line 566
    array-length p4, p3

    move v0, v1

    :goto_1
    if-ge v3, p4, :cond_5

    .line 568
    aget v2, p3, v3

    if-eq v2, v1, :cond_4

    .line 569
    invoke-direct {p0, p1, v2, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->updatePlaylistMember(IILandroid/content/ContentValues;)I

    move-result v0

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    move v1, v0

    goto :goto_4

    .line 538
    :cond_6
    :goto_2
    invoke-static {p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieConvertUtil;->convToRawContentValuesMedia(Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object p1

    .line 540
    sget-object p2, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->POSITIVE_SELECTION_PATTERNS:[Ljava/util/regex/Pattern;

    invoke-direct {p0, v2, p3, p4, p2}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->getTargetIds(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/util/regex/Pattern;)[I

    move-result-object p2

    .line 542
    array-length p3, p2

    move p4, v3

    :goto_3
    if-ge v3, p3, :cond_8

    .line 545
    aget v0, p2, v3

    if-eq v0, v1, :cond_7

    int-to-long v4, v0

    .line 546
    invoke-direct {p0, v4, v5, p1}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;->update(JLandroid/content/ContentValues;)I

    move-result v0

    add-int/2addr p4, v0

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_8
    move v1, p4

    :cond_9
    :goto_4
    return v1
.end method
