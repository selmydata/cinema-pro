.class public final Lcom/sonyericsson/album/common/util/dependency/DependencyNegationSet;
.super Ljava/lang/Object;
.source "DependencyNegationSet.java"


# static fields
.field private static sSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sonyericsson/album/common/util/dependency/Dependency;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/sonyericsson/album/common/util/dependency/DependencyNegationSet;->sSet:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clear()V
    .locals 1

    .line 57
    sget-object v0, Lcom/sonyericsson/album/common/util/dependency/DependencyNegationSet;->sSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public static contains(Lcom/sonyericsson/album/common/util/dependency/Dependency;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static toggle(Lcom/sonyericsson/album/common/util/dependency/Dependency;)V
    .locals 1

    .line 46
    sget-object v0, Lcom/sonyericsson/album/common/util/dependency/DependencyNegationSet;->sSet:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 47
    sget-object v0, Lcom/sonyericsson/album/common/util/dependency/DependencyNegationSet;->sSet:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 49
    :cond_0
    sget-object v0, Lcom/sonyericsson/album/common/util/dependency/DependencyNegationSet;->sSet:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method
