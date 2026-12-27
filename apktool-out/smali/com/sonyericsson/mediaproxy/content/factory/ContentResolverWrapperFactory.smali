.class public Lcom/sonyericsson/mediaproxy/content/factory/ContentResolverWrapperFactory;
.super Ljava/lang/Object;
.source "ContentResolverWrapperFactory.java"


# static fields
.field private static final DB_GENIE:I = 0x1

.field private static final DB_MEDIASTORE:I = 0x0

.field private static final DB_UNKNOWN:I = -0x1

.field private static final GENIE_PACKAGE_NAME:Ljava/lang/String; = "com.sony.walkman.database.media"

.field private static sDbImpl:I = -0x1


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getContentResolverWrapper(Landroid/content/Context;)Lcom/sonyericsson/mediaproxy/content/ContentResolverWrapper;
    .locals 2

    if-eqz p0, :cond_2

    .line 56
    sget v0, Lcom/sonyericsson/mediaproxy/content/factory/ContentResolverWrapperFactory;->sDbImpl:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 57
    invoke-static {p0}, Lcom/sonyericsson/mediaproxy/content/factory/ContentResolverWrapperFactory;->init(Landroid/content/Context;)V

    .line 60
    :cond_0
    sget v0, Lcom/sonyericsson/mediaproxy/content/factory/ContentResolverWrapperFactory;->sDbImpl:I

    if-nez v0, :cond_1

    .line 61
    new-instance v0, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;

    invoke-direct {v0, p0}, Lcom/sonyericsson/mediaproxy/content/mediastore/MediaStoreContentResolverWrapper;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 63
    :cond_1
    new-instance v0, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;

    invoke-direct {v0, p0}, Lcom/sonyericsson/mediaproxy/content/genie/GenieContentResolverWrapper;-><init>(Landroid/content/Context;)V

    return-object v0

    .line 53
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "null context is not allowed"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static init(Landroid/content/Context;)V
    .locals 2

    .line 40
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    .line 42
    :try_start_0
    const-string v1, "com.sony.walkman.database.media"

    invoke-virtual {p0, v1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    .line 47
    sput p0, Lcom/sonyericsson/mediaproxy/content/factory/ContentResolverWrapperFactory;->sDbImpl:I

    return-void

    .line 44
    :catch_0
    sput v0, Lcom/sonyericsson/mediaproxy/content/factory/ContentResolverWrapperFactory;->sDbImpl:I

    return-void
.end method
