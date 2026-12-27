.class Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;
.super Ljava/lang/Object;
.source "IddUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/idd/IddUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "JsonStringBuilder"
.end annotation


# instance fields
.field private final mMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 681
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 682
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;->mMap:Ljava/util/Map;

    .line 683
    new-instance p0, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;-><init>(Ljava/lang/String;Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap-IA;)V

    const-string p1, "type"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 684
    new-instance p0, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;

    const-string p1, "CINEMA"

    invoke-direct {p0, p1, v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;-><init>(Ljava/lang/String;Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap-IA;)V

    const-string p1, "mode"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 685
    new-instance p0, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;

    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->-$$Nest$sfgetmLaunchedBy()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;-><init>(Ljava/lang/String;Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap-IA;)V

    const-string p1, "launched_by"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private write(Landroid/util/JsonWriter;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 735
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;->getValue()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 743
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 744
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;->getMap()Ljava/util/Map;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;->write(Landroid/util/JsonWriter;Ljava/util/Map;)V

    goto :goto_0

    .line 751
    :cond_0
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :goto_0
    return-void
.end method

.method private write(Landroid/util/JsonWriter;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/JsonWriter;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 723
    invoke-virtual {p1}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    .line 724
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 725
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;

    invoke-direct {p0, p1, v1, v0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;->write(Landroid/util/JsonWriter;Ljava/lang/String;Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;)V

    goto :goto_0

    .line 731
    :cond_0
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    return-void
.end method


# virtual methods
.method public build()Ljava/lang/String;
    .locals 3

    .line 699
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 700
    new-instance v1, Landroid/util/JsonWriter;

    invoke-direct {v1, v0}, Landroid/util/JsonWriter;-><init>(Ljava/io/Writer;)V

    .line 703
    :try_start_0
    const-string v2, " "

    invoke-virtual {v1, v2}, Landroid/util/JsonWriter;->setIndent(Ljava/lang/String;)V

    .line 704
    iget-object v2, p0, Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;->mMap:Ljava/util/Map;

    invoke-direct {p0, v1, v2}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;->write(Landroid/util/JsonWriter;Ljava/util/Map;)V

    .line 705
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 710
    :try_start_1
    invoke-virtual {v1}, Landroid/util/JsonWriter;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 707
    :try_start_2
    const-string v0, "failed to write"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 710
    :try_start_3
    invoke-virtual {v1}, Landroid/util/JsonWriter;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 715
    :catch_2
    const-string p0, ""

    return-object p0

    .line 710
    :goto_0
    :try_start_4
    invoke-virtual {v1}, Landroid/util/JsonWriter;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 714
    :catch_3
    throw p0
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;
    .locals 3

    .line 689
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;->mMap:Ljava/util/Map;

    new-instance v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;

    const/4 v2, 0x0

    invoke-direct {v1, p2, v2}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;-><init>(Ljava/lang/String;Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap-IA;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public set(Ljava/lang/String;Ljava/util/Map;)Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;"
        }
    .end annotation

    .line 694
    iget-object v0, p0, Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;->mMap:Ljava/util/Map;

    new-instance v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;

    const/4 v2, 0x0

    invoke-direct {v1, p2, v2}, Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;-><init>(Ljava/util/Map;Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap-IA;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method
