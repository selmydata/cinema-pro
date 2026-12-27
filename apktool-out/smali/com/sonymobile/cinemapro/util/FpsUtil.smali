.class public final Lcom/sonymobile/cinemapro/util/FpsUtil;
.super Ljava/lang/Object;
.source "FpsUtil.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFpsUtil.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FpsUtil.kt\ncom/sonymobile/cinemapro/util/FpsUtil\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,158:1\n2310#2,14:159\n1#3:173\n13309#4,2:174\n*S KotlinDebug\n*F\n+ 1 FpsUtil.kt\ncom/sonymobile/cinemapro/util/FpsUtil\n*L\n76#1:159,14\n150#1:174,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0007J2\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u000c2\u000c\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u000c2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013J\u0016\u0010\u0014\u001a\u00020\u00152\u0006\u0010\t\u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u0013J\u0016\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0012\u001a\u00020\u0013J\u0018\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\t\u001a\u00020\u0004J\u000e\u0010\u001d\u001a\u00020\u00182\u0006\u0010\t\u001a\u00020\u0015J\u000e\u0010\u001e\u001a\u00020\u00132\u0006\u0010\t\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/util/FpsUtil;",
        "",
        "()V",
        "FPS_30",
        "",
        "FPS_60",
        "FPS_LIMIT_FOR_POWER_SAVING",
        "getCaptureFpsSameAsFps",
        "Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;",
        "fps",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Fps;",
        "getConvertedFpsRange",
        "Landroid/util/Range;",
        "fpsRange",
        "cameraId",
        "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
        "videoSize",
        "Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;",
        "isRecording",
        "",
        "getConvertedFpsValue",
        "",
        "isDropFrame",
        "getConvertedFrameDuration",
        "",
        "frameDuration",
        "getFpsSupportedLens",
        "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;",
        "lens",
        "getFrameDuration",
        "isHighSpeedFps",
        "SomcCinemaPro_release"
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
.field private static final FPS_30:I = 0x1e

.field private static final FPS_60:I = 0x3c

.field public static final FPS_LIMIT_FOR_POWER_SAVING:I = 0x1e

.field public static final INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/FpsUtil;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final getCaptureFpsSameAsFps(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "fps"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 150
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v0

    .line 174
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 151
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsValue()F

    move-result v4

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v5

    cmpg-float v4, v4, v5

    if-nez v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 155
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object p0

    const-string v0, "getDefaultValue(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final getConvertedFpsRange(Landroid/util/Range;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Z)Landroid/util/Range;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;",
            "Z)",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const-string v0, "fpsRange"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cameraId"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "videoSize"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p4, :cond_5

    .line 73
    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    const-string v2, "getUpper(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 75
    invoke-static {p2, p3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedHighSpeedVideoFpsRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Ljava/util/List;

    move-result-object p0

    const-string p2, "getSupportedHighSpeedVideoFpsRange(...)"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Iterable;

    .line 159
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 160
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 161
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 162
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_0

    .line 163
    :cond_0
    move-object p3, p2

    check-cast p3, [I

    .line 76
    aget p3, p3, v0

    .line 165
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    .line 166
    move-object v1, p4

    check-cast v1, [I

    .line 76
    aget v1, v1, v0

    if-le p3, v1, :cond_2

    move-object p2, p4

    move p3, v1

    .line 171
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-nez p4, :cond_1

    .line 76
    :goto_0
    check-cast p2, [I

    if-eqz p2, :cond_3

    .line 78
    aget p0, p2, v0

    goto :goto_1

    :cond_3
    const/4 p0, -0x1

    .line 77
    :goto_1
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_5

    .line 160
    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_5
    if-nez p4, :cond_a

    .line 82
    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 p3, 0x3c

    if-ne p0, p3, :cond_a

    .line 83
    invoke-static {p2}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedPreviewFpsRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p0

    const-string p2, "getSupportedPreviewFpsRange(...)"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Iterable;

    .line 84
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    const/16 p4, 0x1e

    if-eqz p2, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, [I

    aget v2, v1, v0

    if-ne v2, p4, :cond_7

    const/4 v2, 0x1

    aget v1, v1, v2

    if-ne v1, p3, :cond_7

    goto :goto_2

    :cond_8
    const/4 p2, 0x0

    :goto_2
    check-cast p2, [I

    if-nez p2, :cond_9

    goto :goto_3

    :cond_9
    move p3, p4

    .line 85
    :goto_3
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_5

    .line 91
    :cond_a
    :goto_4
    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 93
    :goto_5
    new-instance p2, Landroid/util/Range;

    check-cast p0, Ljava/lang/Comparable;

    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    return-object p2
.end method

.method public final getConvertedFpsValue(IZ)F
    .locals 0

    int-to-float p0, p1

    if-eqz p2, :cond_0

    const/high16 p1, 0x447a0000    # 1000.0f

    mul-float/2addr p0, p1

    const p1, 0x447a4000    # 1001.0f

    div-float/2addr p0, p1

    :cond_0
    return p0
.end method

.method public final getConvertedFrameDuration(JZ)J
    .locals 4

    if-nez p3, :cond_1

    const/high16 p3, 0x41f00000    # 30.0f

    .line 53
    invoke-virtual {p0, p3}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFrameDuration(F)J

    move-result-wide v0

    cmp-long v0, p1, v0

    if-gez v0, :cond_1

    .line 54
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    int-to-float v0, v0

    .line 55
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFrameDuration(F)J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Lower the frame duration from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " to "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " for reduce power consumption."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 54
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 57
    :cond_0
    invoke-virtual {p0, p3}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFrameDuration(F)J

    move-result-wide p1

    :cond_1
    return-wide p1
.end method

.method public final getFpsSupportedLens(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;I)Lcom/sonymobile/cinemapro/configuration/parameters/Lens;
    .locals 8

    const-string v0, "lens"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 115
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v0

    .line 116
    invoke-static {p2, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getFpsSupportedOptions(I[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v0

    .line 118
    array-length v1, v0

    .line 119
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getOptions()[Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    move-result-object v2

    array-length v2, v2

    if-eq v1, v2, :cond_2

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0, p1}, Lkotlin/collections/ArraysKt;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 122
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    const-string v2, "getCapturingMode(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isHybridZoomSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    int-to-float p2, p2

    .line 123
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getFrameDuration(F)J

    move-result-wide v4

    .line 125
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 124
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getHybridZoomMinFrameDuration(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)J

    move-result-wide v6

    cmp-long p0, v4, v6

    if-gez p0, :cond_1

    .line 127
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length p0, v0

    move p2, v3

    :goto_0
    if-ge p2, p0, :cond_1

    aget-object v1, v0, p2

    .line 128
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v4

    .line 129
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v5

    if-ne v4, v5, :cond_0

    if-eq v1, p1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 136
    :cond_1
    aget-object p0, v0, v3

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public final getFrameDuration(F)J
    .locals 0

    const p0, 0x3b9aca00

    int-to-float p0, p0

    div-float/2addr p0, p1

    float-to-long p0, p0

    return-wide p0
.end method

.method public final isHighSpeedFps(I)Z
    .locals 0

    const/16 p0, 0x78

    if-lt p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
