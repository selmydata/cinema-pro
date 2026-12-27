.class public Lcom/sonyericsson/album/video/common/CharsetLocaleMap;
.super Ljava/lang/Object;
.source "CharsetLocaleMap.java"


# static fields
.field private static final CHARSET_JPN:[Ljava/lang/String;

.field private static final CHARSET_RUS:[Ljava/lang/String;

.field private static final CHARSET_SWE:[Ljava/lang/String;

.field private static final CHARSET_ZHO:[Ljava/lang/String;

.field public static final LOCALE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 21
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonyericsson/album/video/common/CharsetLocaleMap;->LOCALE_MAP:Ljava/util/Map;

    .line 23
    const-string v1, "GBK"

    const-string v2, "Big5"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sonyericsson/album/video/common/CharsetLocaleMap;->CHARSET_ZHO:[Ljava/lang/String;

    .line 27
    const-string v2, "EUC-JP"

    const-string v3, "Shift_JIS"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/sonyericsson/album/video/common/CharsetLocaleMap;->CHARSET_JPN:[Ljava/lang/String;

    .line 31
    const-string v3, "KOI8-U"

    const-string v4, "KOI8-R"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/sonyericsson/album/video/common/CharsetLocaleMap;->CHARSET_RUS:[Ljava/lang/String;

    .line 35
    const-string v4, "ISO-8859-1"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/sonyericsson/album/video/common/CharsetLocaleMap;->CHARSET_SWE:[Ljava/lang/String;

    .line 40
    const-string v5, "zho"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    const-string v1, "jpn"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    const-string v1, "rus"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    const-string v1, "swe"

    invoke-interface {v0, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
