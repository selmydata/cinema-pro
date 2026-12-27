.class public final Lcom/sonyericsson/librarymanager/LibraryManager;
.super Ljava/lang/Object;
.source "LibraryManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;
    }
.end annotation


# static fields
.field private static final NAMESPACE_PREFIX:Ljava/lang/String; = "com.sony"

.field private static final VERSION_PATTERN:Ljava/util/regex/Pattern;

.field private static final VERSION_PATTERN_GROUP_NUMBER:I = 0x1

.field private static final VERSION_PATTERN_GROUP_PROTOTYPE:I = 0x2

.field public static final VERSION_UNKNOWN:I


# instance fields
.field private final mLibraries:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mLibraryMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    const-string v0, "_(\\d+)(p?)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sonyericsson/librarymanager/LibraryManager;->VERSION_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/librarymanager/LibraryManager;->mLibraryMap:Ljava/util/Map;

    .line 115
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 116
    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->getSystemSharedLibraryNames()[Ljava/lang/String;

    move-result-object p1

    .line 118
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p1, v2

    .line 119
    invoke-direct {p0, v3}, Lcom/sonyericsson/librarymanager/LibraryManager;->isSemcApi(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 121
    sget-object v4, Lcom/sonyericsson/librarymanager/LibraryManager;->VERSION_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 123
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 125
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->start()I

    move-result v5

    invoke-virtual {v3, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    .line 127
    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x1

    .line 130
    invoke-virtual {v4, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_1

    :cond_0
    move v4, v1

    .line 134
    :goto_1
    iget-object v5, p0, Lcom/sonyericsson/librarymanager/LibraryManager;->mLibraryMap:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;

    if-nez v5, :cond_1

    .line 137
    new-instance v5, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;

    const/4 v6, 0x0

    invoke-direct {v5, v3, v6}, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;-><init>(Ljava/lang/String;Lcom/sonyericsson/librarymanager/LibraryManager$1;)V

    .line 138
    iget-object v6, p0, Lcom/sonyericsson/librarymanager/LibraryManager;->mLibraryMap:Ljava/util/Map;

    invoke-interface {v6, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    :cond_1
    invoke-static {v5, v4}, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->access$100(Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;I)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 145
    :cond_3
    new-instance p1, Ljava/util/HashSet;

    iget-object v0, p0, Lcom/sonyericsson/librarymanager/LibraryManager;->mLibraryMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/librarymanager/LibraryManager;->mLibraries:Ljava/util/Set;

    return-void
.end method

.method public static getLibraryManager(Landroid/content/Context;)Lcom/sonyericsson/librarymanager/LibraryManager;
    .locals 1

    .line 159
    new-instance v0, Lcom/sonyericsson/librarymanager/LibraryManager;

    invoke-direct {v0, p0}, Lcom/sonyericsson/librarymanager/LibraryManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private isSemcApi(Ljava/lang/String;)Z
    .locals 0

    .line 149
    const-string p0, "com.sony"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getLibraries()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;",
            ">;"
        }
    .end annotation

    .line 168
    iget-object p0, p0, Lcom/sonyericsson/librarymanager/LibraryManager;->mLibraries:Ljava/util/Set;

    return-object p0
.end method

.method public getLibrary(Ljava/lang/String;)Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 181
    iget-object p0, p0, Lcom/sonyericsson/librarymanager/LibraryManager;->mLibraryMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;

    if-eqz p0, :cond_0

    return-object p0

    .line 186
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "No such library installed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
