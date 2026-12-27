.class public Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;
.super Landroidx/fragment/app/Fragment;
.source "MemoryCacheManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RetainFragment"
.end annotation


# instance fields
.field private mCache:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 113
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public getCache()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;->mCache:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-object p0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 119
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 120
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;->setRetainInstance(Z)V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;->mCache:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->clear()V

    .line 128
    :cond_0
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    return-void
.end method

.method public onLowMemory()V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;->mCache:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    if-eqz v0, :cond_0

    .line 134
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;->clear()V

    .line 136
    :cond_0
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onLowMemory()V

    return-void
.end method

.method public setCache(Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$RetainFragment;->mCache:Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;

    return-void
.end method
