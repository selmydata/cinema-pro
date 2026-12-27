.class public final Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;
.super Ljava/lang/Object;
.source "ZoomRatioUtil.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nZoomRatioUtil.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ZoomRatioUtil.kt\ncom/sonymobile/cinemapro/util/ZoomRatioUtil\n+ 2 ArrayIntrinsics.kt\nkotlin/ArrayIntrinsicsKt\n+ 3 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,69:1\n26#2:70\n37#3,2:71\n*S KotlinDebug\n*F\n+ 1 ZoomRatioUtil.kt\ncom/sonymobile/cinemapro/util/ZoomRatioUtil\n*L\n29#1:70\n42#1:71,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008\u0004\n\u0002\u0010\u0011\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0006H\u0007J\u0010\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u0004H\u0002J\u000e\u0010\u000e\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u000cJ\u001b\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0007\u00a2\u0006\u0002\u0010\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;",
        "",
        "()V",
        "INVALID_FOCAL_LENGTH",
        "",
        "ZOOM_MAGNIFICATION_COEFFICIENT",
        "",
        "calcFocalLength",
        "capturingMode",
        "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
        "currentZoomRatio",
        "calcRatio",
        "",
        "step",
        "calcZoomStep",
        "ratio",
        "createZoomRatioList",
        "",
        "cameraId",
        "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
        "(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[Ljava/lang/Float;",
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
.field public static final INSTANCE:Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;

.field public static final INVALID_FOCAL_LENGTH:I = 0x7fffffff

.field private static final ZOOM_MAGNIFICATION_COEFFICIENT:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    .line 22
    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/16 v1, 0x190

    int-to-float v1, v1

    div-float/2addr v0, v1

    sput v0, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->ZOOM_MAGNIFICATION_COEFFICIENT:F

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final calcFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;F)I
    .locals 4
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "capturingMode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 48
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v1

    if-nez v1, :cond_0

    const p0, 0x7fffffff

    return p0

    .line 52
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getMinFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 53
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getMaxFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    sub-int/2addr p0, v1

    .line 55
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getOpticalZoomRatioRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object v0

    .line 56
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->maxOrThrow(Ljava/lang/Iterable;)F

    move-result v2

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->minOrThrow(Ljava/lang/Iterable;)F

    move-result v3

    sub-float/2addr v2, v3

    .line 58
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->minOrThrow(Ljava/lang/Iterable;)F

    move-result v0

    sub-float/2addr p1, v0

    div-float/2addr p1, v2

    int-to-float p0, p0

    mul-float/2addr p1, p0

    int-to-float p0, v1

    add-float/2addr p1, p0

    .line 59
    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p0

    return p0
.end method

.method private final calcRatio(I)D
    .locals 2

    int-to-float p0, p1

    .line 67
    sget p1, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->ZOOM_MAGNIFICATION_COEFFICIENT:F

    mul-float/2addr p0, p1

    float-to-double p0, p0

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    return-wide p0
.end method

.method public static final createZoomRatioList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[Ljava/lang/Float;
    .locals 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "cameraId"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 70
    new-array p0, v1, [Ljava/lang/Float;

    return-object p0

    .line 32
    :cond_0
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getOpticalZoomRatioRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p0

    .line 34
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v0, p0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->maxOrThrow(Ljava/lang/Iterable;)F

    move-result v2

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->minOrThrow(Ljava/lang/Iterable;)F

    move-result v0

    div-float/2addr v2, v0

    .line 36
    sget-object v0, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;

    float-to-double v2, v2

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->calcZoomStep(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v0, v2

    .line 38
    new-instance v2, Ljava/util/HashSet;

    check-cast p0, Ljava/util/Collection;

    invoke-direct {v2, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    move p0, v1

    :goto_0
    if-ge p0, v0, :cond_1

    .line 40
    sget-object v3, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;

    invoke-direct {v3, p0}, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->calcRatio(I)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 38
    :cond_1
    check-cast v2, Ljava/lang/Iterable;

    .line 42
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    .line 72
    new-array v0, v1, [Ljava/lang/Float;

    invoke-interface {p0, v0}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Float;

    return-object p0
.end method


# virtual methods
.method public final calcZoomStep(D)D
    .locals 2

    .line 63
    invoke-static {p1, p2}, Ljava/lang/Math;->log10(D)D

    move-result-wide p0

    sget p2, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->ZOOM_MAGNIFICATION_COEFFICIENT:F

    float-to-double v0, p2

    div-double/2addr p0, v0

    return-wide p0
.end method
