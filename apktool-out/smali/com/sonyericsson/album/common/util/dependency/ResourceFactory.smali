.class public final Lcom/sonyericsson/album/common/util/dependency/ResourceFactory;
.super Ljava/lang/Object;
.source "ResourceFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$ClassResource;,
        Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$Resource;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createClassResource(Ljava/lang/String;)Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$Resource;
    .locals 1

    .line 34
    new-instance v0, Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$ClassResource;

    invoke-direct {v0, p0}, Lcom/sonyericsson/album/common/util/dependency/ResourceFactory$ClassResource;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
