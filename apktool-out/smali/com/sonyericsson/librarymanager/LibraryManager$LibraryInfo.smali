.class public final Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;
.super Ljava/lang/Object;
.source "LibraryManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/librarymanager/LibraryManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LibraryInfo"
.end annotation


# instance fields
.field private final mName:Ljava/lang/String;

.field private final mVersions:Ljava/util/TreeSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->mVersions:Ljava/util/TreeSet;

    .line 66
    iput-object p1, p0, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->mName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/sonyericsson/librarymanager/LibraryManager$1;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;I)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->addVersion(I)V

    return-void
.end method

.method private addVersion(I)V
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->mVersions:Ljava/util/TreeSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 106
    instance-of v0, p1, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->mName:Ljava/lang/String;

    check-cast p1, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;

    iget-object p1, p1, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->mName:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getLatestVersion()I
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->mVersions:Ljava/util/TreeSet;

    invoke-virtual {p0}, Ljava/util/TreeSet;->last()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 79
    iget-object p0, p0, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->mName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public isVersionSupported(I)Z
    .locals 0

    .line 96
    iget-object p0, p0, Lcom/sonyericsson/librarymanager/LibraryManager$LibraryInfo;->mVersions:Ljava/util/TreeSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
