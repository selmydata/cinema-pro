.class public Lcom/sonyericsson/album/common/util/dependency/CacheItem;
.super Ljava/lang/Object;
.source "CacheItem.java"


# instance fields
.field private final mDependency:Lcom/sonyericsson/album/common/util/dependency/Dependency;

.field private final mType:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

.field private mValidationResult:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;


# direct methods
.method public constructor <init>(Lcom/sonyericsson/album/common/util/dependency/ValidationResult;Lcom/sonyericsson/album/common/util/dependency/CachingRule;Lcom/sonyericsson/album/common/util/dependency/Dependency;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mValidationResult:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    .line 22
    iput-object p2, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mType:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    .line 23
    iput-object p3, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mDependency:Lcom/sonyericsson/album/common/util/dependency/Dependency;

    return-void
.end method


# virtual methods
.method public getCacheCondition()Lcom/sonyericsson/album/common/util/dependency/CachingRule;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mType:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    return-object p0
.end method

.method public getDependency()Lcom/sonyericsson/album/common/util/dependency/Dependency;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mDependency:Lcom/sonyericsson/album/common/util/dependency/Dependency;

    return-object p0
.end method

.method public getValidationResult()Lcom/sonyericsson/album/common/util/dependency/ValidationResult;
    .locals 0

    .line 32
    iget-object p0, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mValidationResult:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    return-object p0
.end method

.method setValidationResult(Lcom/sonyericsson/album/common/util/dependency/ValidationResult;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mValidationResult:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ValidationResult is : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mValidationResult:Lcom/sonyericsson/album/common/util/dependency/ValidationResult;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " CacheCondition is : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mType:Lcom/sonyericsson/album/common/util/dependency/CachingRule;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Dependency "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/album/common/util/dependency/CacheItem;->mDependency:Lcom/sonyericsson/album/common/util/dependency/Dependency;

    .line 56
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
