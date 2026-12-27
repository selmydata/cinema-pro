.class Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$1;
.super Landroid/util/LruCache;
.source "MemoryCacheManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;-><init>(Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/String;",
        "Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;I)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$1;->this$0:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 55
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$1;->sizeOf(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;)I

    move-result p0

    return p0
.end method

.method protected sizeOf(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;)I
    .locals 0

    .line 59
    invoke-interface {p2}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;->size()I

    move-result p0

    return p0
.end method
