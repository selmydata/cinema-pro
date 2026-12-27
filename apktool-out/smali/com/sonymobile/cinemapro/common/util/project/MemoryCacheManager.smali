.class public Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
.super Ljava/lang/Object;
.source "MemoryCacheManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;,
        Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;,
        Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;
    }
.end annotation


# static fields
.field private static final DEFAULT_CACHE_SIZE_IN_PERCENT:F = 0.2f

.field private static final DEFAULT_RETAIN_FRAGMENT_TAG:Ljava/lang/String; = "mem_cache_manager_default_storage"


# instance fields
.field private final mMemoryCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;)V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$1;

    iget p1, p1, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;->size:I

    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$1;-><init>(Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;I)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->mMemoryCache:Landroid/util/LruCache;

    return-void
.end method

.method public static getInstance(Landroidx/fragment/app/FragmentActivity;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 1

    .line 34
    const-string v0, "mem_cache_manager_default_storage"

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->getInstance(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object p0

    return-object p0
.end method

.method public static getInstance(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 1

    .line 39
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;->getDefault()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->getInstance(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object p0

    return-object p0
.end method

.method public static getInstance(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 0

    .line 44
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->getRetainFragment(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;

    move-result-object p0

    .line 45
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;->getCache()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    move-result-object p1

    if-nez p1, :cond_0

    .line 47
    new-instance p1, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    invoke-direct {p1, p2}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;-><init>(Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;)V

    .line 48
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;->setCache(Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;)V

    :cond_0
    return-object p1
.end method

.method private static getRetainFragment(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;
    .locals 1

    .line 90
    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;

    if-nez v0, :cond_0

    .line 92
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;-><init>()V

    .line 93
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0, v0, p1}, Landroidx/fragment/app/FragmentTransaction;->add(Landroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_0
    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 0

    .line 86
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->mMemoryCache:Landroid/util/LruCache;

    invoke-virtual {p0}, Landroid/util/LruCache;->evictAll()V

    return-void
.end method

.method public get(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 75
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->mMemoryCache:Landroid/util/LruCache;

    invoke-virtual {p0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    return-object p0
.end method

.method public put(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;)V
    .locals 0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->mMemoryCache:Landroid/util/LruCache;

    invoke-virtual {p0, p1, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    return-void
.end method

.method public remove(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 82
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->mMemoryCache:Landroid/util/LruCache;

    invoke-virtual {p0, p1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    return-object p0
.end method
