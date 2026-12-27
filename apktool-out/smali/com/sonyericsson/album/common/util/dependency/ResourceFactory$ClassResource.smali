.class Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$ClassResource;
.super Ljava/lang/Object;
.source "ResourceFactory.java"

# interfaces
.implements Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$Resource;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/album/common/util/dependency/ResourceFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ClassResource"
.end annotation


# instance fields
.field private final mClassName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$ClassResource;->mClassName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public isAvailable(Landroid/content/Context;)Lcom/sonyericsson/album/common/util/dependency/ValidationResult;
    .locals 2

    .line 47
    sget-object p1, Lcom/sonyericsson/album/common/util/dependency/ValidationResult;->INVALID:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    .line 49
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$ClassResource;->mClassName:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 50
    sget-object p0, Lcom/sonyericsson/album/common/util/dependency/ValidationResult;->VALID:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/ExceptionInInitializerError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LinkageError "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/LinkageError;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/common/util/dependency/DependencyLogger;->d(Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ExceptionInInitializerError "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/ExceptionInInitializerError;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/common/util/dependency/DependencyLogger;->d(Ljava/lang/String;)V

    goto :goto_0

    :catch_2
    move-exception p0

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ClassNotFoundException "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/common/util/dependency/DependencyLogger;->d(Ljava/lang/String;)V

    :goto_0
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Resource type [Class] with arguments [Class] -> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$ClassResource;->mClassName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
