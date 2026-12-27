.class public Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;
.super Ljava/lang/Object;
.source "MemoryCacheManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Config"
.end annotation


# instance fields
.field public size:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDefault()Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;
    .locals 2

    .line 107
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;-><init>()V

    const v1, 0x3e4ccccd    # 0.2f

    .line 108
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;->setSizeInPercent(F)V

    return-object v0
.end method


# virtual methods
.method public setSizeInPercent(F)V
    .locals 2

    .line 103
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    long-to-float v0, v0

    mul-float/2addr p1, v0

    const/high16 v0, 0x44800000    # 1024.0f

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Config;->size:I

    return-void
.end method
