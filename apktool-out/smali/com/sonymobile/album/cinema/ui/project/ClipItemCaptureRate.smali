.class public final Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;
.super Ljava/lang/Object;
.source "ClipItemCaptureRate.kt"

# interfaces
.implements Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0008\u0080\u0008\u0018\u0000 \u000f2\u00020\u0001:\u0001\u000fB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\t\u0010\u0005\u001a\u00020\u0003H\u00c6\u0003J\u0013\u0010\u0006\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0007\u001a\u00020\u00082\u0008\u0010\t\u001a\u0004\u0018\u00010\nH\u00d6\u0003J\t\u0010\u000b\u001a\u00020\u000cH\u00d6\u0001J\u0008\u0010\r\u001a\u00020\u000cH\u0016J\t\u0010\u000e\u001a\u00020\u0003H\u00d6\u0001R\u0010\u0010\u0002\u001a\u00020\u00038\u0006X\u0087\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;",
        "Lcom/sonymobile/cinemapro/common/util/project/MemoryCacheManager$Cacheable;",
        "captureRate",
        "",
        "(Ljava/lang/String;)V",
        "component1",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "size",
        "toString",
        "Companion",
        "archive_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final CACHE_SIZE:I = 0x1

.field public static final Companion:Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate$Companion;


# instance fields
.field public final captureRate:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->Companion:Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "captureRate"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->captureRate:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;Ljava/lang/String;ILjava/lang/Object;)Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->captureRate:Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->copy(Ljava/lang/String;)Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->captureRate:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;)Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;
    .locals 0

    const-string p0, "captureRate"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->captureRate:Ljava/lang/String;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->captureRate:Ljava/lang/String;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public hashCode()I
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->captureRate:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    return p0
.end method

.method public size()I
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/project/ClipItemCaptureRate;->captureRate:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ClipItemCaptureRate(captureRate="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
