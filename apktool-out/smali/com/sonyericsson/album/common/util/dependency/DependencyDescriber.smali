.class public abstract Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;
.super Ljava/lang/Object;
.source "DependencyDescriber.java"


# static fields
.field private static final DEFAULT_TIMEOUT_IN_MILLISECONDS:J = 0x1f4L


# instance fields
.field private final mRequiresContext:Z


# direct methods
.method protected constructor <init>(Z)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-boolean p1, p0, Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;->mRequiresContext:Z

    return-void
.end method

.method private getClassName()Ljava/lang/String;
    .locals 0

    .line 80
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private validateResources(Ljava/util/List;Landroid/content/Context;)Lcom/sonyericsson/album/common/util/dependency/ValidationResult;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$Resource;",
            ">;",
            "Landroid/content/Context;",
            ")",
            "Lcom/sonyericsson/album/common/util/dependency/ValidationResult;"
        }
    .end annotation

    .line 87
    const-string p0, "Following resource "

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$Resource;

    .line 88
    sget-object v1, Lcom/sonyericsson/album/common/util/dependency/ValidationResult;->VALIDATION_ERROR:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    .line 90
    :try_start_0
    invoke-interface {v0, p2}, Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$Resource;->isAvailable(Landroid/content/Context;)Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    move-result-object v1

    .line 91
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " was evaluated as : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sonyericsson/album/common/util/dependency/DependencyLogger;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 94
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " caused an exception with message : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 95
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 94
    invoke-static {v2}, Lcom/sonyericsson/album/common/util/dependency/DependencyLogger;->d(Ljava/lang/String;)V

    .line 97
    :goto_0
    sget-object v2, Lcom/sonyericsson/album/common/util/dependency/ValidationResult;->VALID:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    if-eq v1, v2, :cond_0

    .line 98
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " was not valid"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/common/util/dependency/DependencyLogger;->d(Ljava/lang/String;)V

    return-object v1

    .line 103
    :cond_1
    sget-object p0, Lcom/sonyericsson/album/common/util/dependency/ValidationResult;->VALID:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    return-object p0
.end method


# virtual methods
.method public abstract getCacheCondition()Lcom/sonyericsson/album/common/util/dependency/CachingRule;
.end method

.method protected abstract getResources(Landroid/content/Context;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$Resource;",
            ">;"
        }
    .end annotation
.end method

.method public getTimeoutInMillis()J
    .locals 2

    const-wide/16 v0, 0x1f4

    return-wide v0
.end method

.method isContextRequired()Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;->mRequiresContext:Z

    return p0
.end method

.method protected final validate(Landroid/content/Context;)Lcom/sonyericsson/album/common/util/dependency/ValidationResult;
    .locals 3

    .line 58
    sget-object v0, Lcom/sonyericsson/album/common/util/dependency/ValidationResult;->VALIDATION_ERROR:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    .line 59
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;->getResources(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 60
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 61
    invoke-direct {p0, v1, p1}, Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;->validateResources(Ljava/util/List;Landroid/content/Context;)Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    move-result-object v0

    goto :goto_0

    .line 63
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sonyericsson/album/common/util/dependency/ValidationResult;->VALIDATION_ERROR:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    invoke-virtual {v1}, Lcom/sonyericsson/album/common/util/dependency/ValidationResult;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " while validating "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 64
    invoke-direct {p0}, Lcom/sonyericsson/album/common/util/dependency/DependencyDescriber;->getClassName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " because there is no resource information"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 63
    invoke-static {p0}, Lcom/sonyericsson/album/common/util/dependency/DependencyLogger;->e(Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method
