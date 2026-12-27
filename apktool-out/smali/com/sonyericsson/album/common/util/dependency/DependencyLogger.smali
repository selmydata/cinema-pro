.class public Lcom/sonyericsson/album/common/util/dependency/DependencyLogger;
.super Ljava/lang/Object;
.source "DependencyLogger.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Dependency"

.field public static sLogEnabled:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static d(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static d(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public static e(Ljava/lang/String;)V
    .locals 1

    .line 43
    const-string v0, "Dependency"

    invoke-static {v0, p0}, Lcom/sonyericsson/album/common/logging/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 47
    const-string v0, "Dependency"

    invoke-static {v0, p0, p1}, Lcom/sonyericsson/album/common/logging/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static setLogEnabled(Z)V
    .locals 0

    .line 27
    sput-boolean p0, Lcom/sonyericsson/album/common/util/dependency/DependencyLogger;->sLogEnabled:Z

    return-void
.end method
