.class public final Lcom/sonymobile/cinemapro/controller/ZoomController;
.super Ljava/lang/Object;
.source "ZoomController.kt"

# interfaces
.implements Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;
.implements Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/controller/ZoomController$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nZoomController.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ZoomController.kt\ncom/sonymobile/cinemapro/controller/ZoomController\n+ 2 ArrayIntrinsics.kt\nkotlin/ArrayIntrinsicsKt\n*L\n1#1,258:1\n26#2:259\n*S KotlinDebug\n*F\n+ 1 ZoomController.kt\ncom/sonymobile/cinemapro/controller/ZoomController\n*L\n81#1:259\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0011\n\u0002\u0010\u0007\n\u0002\u0008\n\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0002\u0008\u000f\u0018\u0000 22\u00020\u00012\u00020\u0002:\u00012B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u0010\u0010\u0017\u001a\u00020\u00142\u0006\u0010\u0018\u001a\u00020\u0014H\u0002J\u0010\u0010\u0019\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\nH\u0002J\u0018\u0010\u001b\u001a\u00020\u00142\u0006\u0010\u001c\u001a\u00020\n2\u0006\u0010\t\u001a\u00020\nH\u0002J\u0010\u0010\u001d\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u0014H\u0002J\u0006\u0010\u0008\u001a\u00020\u0007J\u0008\u0010\u001e\u001a\u00020\u001fH\u0016J\u0008\u0010 \u001a\u00020\u001fH\u0016J\u0008\u0010!\u001a\u00020\u001fH\u0016J\u0010\u0010\"\u001a\u00020\u001f2\u0006\u0010#\u001a\u00020$H\u0016J\u0008\u0010%\u001a\u00020\u001fH\u0016J\u0008\u0010&\u001a\u00020\u001fH\u0016J\u0010\u0010\'\u001a\u00020\u001f2\u0006\u0010\u0018\u001a\u00020\u0014H\u0016J\u0008\u0010(\u001a\u00020\u001fH\u0002J\u0008\u0010)\u001a\u00020\u0007H\u0002J\u000e\u0010*\u001a\u00020\u001f2\u0006\u0010+\u001a\u00020\nJ\u0018\u0010,\u001a\u00020\u001f2\u0006\u0010-\u001a\u00020\u00142\u0006\u0010.\u001a\u00020\u0007H\u0002J\u0016\u0010/\u001a\u00020\u001f2\u0006\u00100\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0007J\u0006\u00101\u001a\u00020\u001fR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u000c\u001a\u00020\r8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0010\u0010\u0011\u001a\u0004\u0008\u000e\u0010\u000fR\u0016\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0013X\u0082.\u00a2\u0006\u0004\n\u0002\u0010\u0015R\u000e\u0010\u0016\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00063"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/controller/ZoomController;",
        "Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;",
        "Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;",
        "cameraAccessor",
        "Lcom/sonymobile/cinemapro/CameraAccessor;",
        "(Lcom/sonymobile/cinemapro/CameraAccessor;)V",
        "isRecording",
        "",
        "isZooming",
        "stepOfOneTick",
        "",
        "stopWhenReachEnd",
        "userSettings",
        "Lcom/sonymobile/cinemapro/setting/UserSettings;",
        "getUserSettings",
        "()Lcom/sonymobile/cinemapro/setting/UserSettings;",
        "userSettings$delegate",
        "Lkotlin/Lazy;",
        "zoomRatioList",
        "",
        "",
        "[Ljava/lang/Float;",
        "zoomRequestCounter",
        "checkZoomRatioValid",
        "zoomRatio",
        "getConvertedFpsForZoom",
        "fps",
        "getNextZoomRatio",
        "currentZoomStep",
        "getZoomStep",
        "onMaxDurationReached",
        "",
        "onMaxFileSizeReached",
        "onRecordingFailed",
        "onRecordingProgressChanged",
        "progress",
        "",
        "onStartRecording",
        "onStopRecording",
        "onZoomChanged",
        "performZoom",
        "prepareZoom",
        "setStepOfOneTick",
        "step",
        "setZoomRatio",
        "value",
        "isApply",
        "startZoom",
        "zoomStep",
        "stopZoom",
        "Companion",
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
.field public static final Companion:Lcom/sonymobile/cinemapro/controller/ZoomController$Companion;

.field public static final MAX_STEP_OF_ONE_TICK:I = 0x4

.field public static final MIN_STEP_OF_ONE_TICK:I = 0x1


# instance fields
.field private final cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

.field private isRecording:Z

.field private isZooming:Z

.field private stepOfOneTick:I

.field private stopWhenReachEnd:Z

.field private final userSettings$delegate:Lkotlin/Lazy;

.field private zoomRatioList:[Ljava/lang/Float;

.field private zoomRequestCounter:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/controller/ZoomController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/controller/ZoomController$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/ZoomController;->Companion:Lcom/sonymobile/cinemapro/controller/ZoomController$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/CameraAccessor;)V
    .locals 1

    const-string v0, "cameraAccessor"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    .line 29
    new-instance v0, Lcom/sonymobile/cinemapro/controller/ZoomController$userSettings$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/controller/ZoomController$userSettings$2;-><init>(Lcom/sonymobile/cinemapro/controller/ZoomController;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->userSettings$delegate:Lkotlin/Lazy;

    .line 46
    check-cast p0, Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V

    return-void
.end method

.method public static final synthetic access$getCameraAccessor$p(Lcom/sonymobile/cinemapro/controller/ZoomController;)Lcom/sonymobile/cinemapro/CameraAccessor;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    return-object p0
.end method

.method private final checkZoomRatioValid(F)F
    .locals 4

    .line 212
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRatioList:[Ljava/lang/Float;

    const/4 v1, 0x0

    const-string v2, "zoomRatioList"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-static {v0}, Lkotlin/collections/ArraysKt;->first([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 213
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRatioList:[Ljava/lang/Float;

    if-nez p0, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    invoke-static {v1}, Lkotlin/collections/ArraysKt;->last([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    cmpl-float v1, p1, p0

    if-gtz v1, :cond_2

    cmpg-float v1, p1, v0

    if-ltz v1, :cond_2

    return p1

    .line 215
    :cond_2
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 216
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "zoom ratio out bound "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ". with bound ["

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 215
    invoke-direct {v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private final getConvertedFpsForZoom(I)I
    .locals 0

    .line 239
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->isRecording:Z

    if-nez p0, :cond_0

    const/16 p0, 0x1e

    if-le p1, p0, :cond_0

    move p1, p0

    :cond_0
    return p1
.end method

.method private final getNextZoomRatio(II)F
    .locals 2

    add-int/2addr p1, p2

    .line 192
    iget-object p2, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRatioList:[Ljava/lang/Float;

    const/4 v0, 0x0

    const-string v1, "zoomRatioList"

    if-nez p2, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, v0

    :cond_0
    invoke-static {p2}, Lkotlin/collections/ArraysKt;->getLastIndex([Ljava/lang/Object;)I

    move-result p2

    if-le p1, p2, :cond_2

    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRatioList:[Ljava/lang/Float;

    if-nez p1, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_1
    invoke-static {p1}, Lkotlin/collections/ArraysKt;->getLastIndex([Ljava/lang/Object;)I

    move-result p1

    goto :goto_0

    :cond_2
    if-gez p1, :cond_3

    const/4 p1, 0x0

    .line 197
    :cond_3
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRatioList:[Ljava/lang/Float;

    if-nez p0, :cond_4

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object v0, p0

    :goto_1
    aget-object p0, v0, p1

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method private final getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;
    .locals 1

    .line 29
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->userSettings$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "getValue(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/sonymobile/cinemapro/setting/UserSettings;

    return-object p0
.end method

.method private final getZoomStep(F)I
    .locals 2

    .line 223
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRatioList:[Ljava/lang/Float;

    if-nez p0, :cond_0

    const-string p0, "zoomRatioList"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_0
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/collections/ArraysKt;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_1

    .line 225
    sget-object p0, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;

    float-to-double v0, p1

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->calcZoomStep(D)D

    move-result-wide p0

    double-to-int p0, p0

    :cond_1
    return p0
.end method

.method private final performZoom()V
    .locals 6

    .line 112
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ZOOM_RATIO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)F

    move-result v0

    .line 113
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->checkZoomRatioValid(F)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getZoomStep(F)I

    move-result v0

    .line 115
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CaptureFps"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 117
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v1

    .line 116
    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getConvertedFpsForZoom(I)I

    move-result v1

    const/16 v2, 0x78

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 122
    iget v1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->stepOfOneTick:I

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getNextZoomRatio(II)F

    move-result v0

    invoke-direct {p0, v0, v3}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setZoomRatio(FZ)V

    goto :goto_2

    :cond_0
    const/16 v2, 0x3c

    if-ne v1, v2, :cond_1

    const/4 v1, 0x4

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    .line 131
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    if-gt v3, v1, :cond_2

    move v4, v3

    .line 133
    :goto_1
    iget v5, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->stepOfOneTick:I

    mul-int/2addr v5, v4

    invoke-direct {p0, v0, v5}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getNextZoomRatio(II)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eq v4, v1, :cond_2

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 131
    :cond_2
    check-cast v2, Ljava/util/Collection;

    .line 135
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toFloatArray(Ljava/util/Collection;)[F

    move-result-object v0

    .line 136
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->changeZoomRatio([FZ)V

    .line 137
    invoke-static {v0}, Lkotlin/collections/ArraysKt;->last([F)F

    move-result v0

    invoke-direct {p0, v0, v3}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setZoomRatio(FZ)V

    .line 141
    :goto_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    check-cast p0, Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/CameraAccessor;->registerZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V

    return-void
.end method

.method private final prepareZoom()Z
    .locals 3

    .line 103
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CapturingMode"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 105
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 104
    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;->createZoomRatioList(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[Ljava/lang/Float;

    move-result-object v1

    iput-object v1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRatioList:[Ljava/lang/Float;

    if-nez v1, :cond_0

    .line 107
    const-string p0, "zoomRatioList"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    array-length p0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p0, :cond_1

    move p0, v1

    goto :goto_0

    :cond_1
    move p0, v2

    :goto_0
    if-nez p0, :cond_2

    .line 108
    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isOpticalZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    return v1
.end method

.method private static final setStepOfOneTick$zoomStepFactor(I)I
    .locals 1

    const/16 v0, 0x78

    .line 94
    div-int/2addr v0, p0

    return v0
.end method

.method private final setZoomRatio(FZ)V
    .locals 2

    .line 232
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ZOOM_RATIO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->setFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;F)V

    if-eqz p2, :cond_0

    .line 234
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->DUMMY_VALUE:Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final isZooming()Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->isZooming:Z

    return p0
.end method

.method public onMaxDurationReached()V
    .locals 0

    return-void
.end method

.method public onMaxFileSizeReached()V
    .locals 0

    return-void
.end method

.method public onRecordingFailed()V
    .locals 0

    return-void
.end method

.method public onRecordingProgressChanged(J)V
    .locals 0

    return-void
.end method

.method public onStartRecording()V
    .locals 1

    const/4 v0, 0x1

    .line 202
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->isRecording:Z

    return-void
.end method

.method public onStopRecording()V
    .locals 1

    const/4 v0, 0x0

    .line 206
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->isRecording:Z

    .line 208
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->isZooming()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->stopZoom()V

    :cond_0
    return-void
.end method

.method public onZoomChanged(F)V
    .locals 4

    .line 146
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ZOOM_RATIO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)F

    move-result p1

    .line 147
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->checkZoomRatioValid(F)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getZoomStep(F)I

    move-result v0

    .line 148
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CaptureFps"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 149
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getConvertedFpsForZoom(I)I

    move-result v1

    .line 150
    iget v2, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->stepOfOneTick:I

    invoke-direct {p0, v0, v2}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getNextZoomRatio(II)F

    move-result v0

    cmpg-float p1, v0, p1

    if-nez p1, :cond_0

    .line 154
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->stopWhenReachEnd:Z

    if-eqz p1, :cond_0

    .line 155
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->stopZoom()V

    return-void

    :cond_0
    const/16 p1, 0x78

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, p1, :cond_2

    .line 162
    iget p1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRequestCounter:I

    if-nez p1, :cond_1

    .line 163
    invoke-direct {p0, v0, v3}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setZoomRatio(FZ)V

    goto :goto_0

    .line 165
    :cond_1
    invoke-direct {p0, v0, v2}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setZoomRatio(FZ)V

    .line 167
    :goto_0
    iget p1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRequestCounter:I

    add-int/2addr p1, v3

    rem-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRequestCounter:I

    goto :goto_3

    .line 169
    :cond_2
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    check-cast p1, Ljava/util/List;

    .line 170
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    check-cast p1, Ljava/util/Collection;

    .line 171
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toFloatArray(Ljava/util/Collection;)[F

    move-result-object p1

    const/16 v0, 0x3c

    if-ne v1, v0, :cond_4

    .line 174
    iget v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRequestCounter:I

    if-nez v0, :cond_3

    .line 175
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0, p1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->changeZoomRatio([FZ)V

    goto :goto_1

    .line 177
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0, p1, v3}, Lcom/sonymobile/cinemapro/CameraAccessor;->changeZoomRatio([FZ)V

    .line 179
    :goto_1
    iget v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRequestCounter:I

    add-int/2addr v0, v3

    rem-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRequestCounter:I

    goto :goto_2

    .line 182
    :cond_4
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    invoke-interface {v0, p1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor;->changeZoomRatio([FZ)V

    .line 184
    :goto_2
    invoke-static {p1}, Lkotlin/collections/ArraysKt;->last([F)F

    move-result p1

    invoke-direct {p0, p1, v3}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setZoomRatio(FZ)V

    :goto_3
    return-void
.end method

.method public final setStepOfOneTick(I)V
    .locals 2

    .line 92
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 96
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CaptureFps"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 97
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getConvertedFpsForZoom(I)I

    move-result v0

    .line 99
    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setStepOfOneTick$zoomStepFactor(I)I

    move-result v0

    mul-int/2addr p1, v0

    iput p1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->stepOfOneTick:I

    return-void
.end method

.method public final startZoom(IZ)V
    .locals 1

    .line 58
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 60
    :cond_0
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->isZooming:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->stopZoom()V

    .line 62
    :cond_1
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->prepareZoom()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 64
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/controller/ZoomController;->setStepOfOneTick(I)V

    .line 66
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->stopWhenReachEnd:Z

    .line 67
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/ZoomController;->performZoom()V

    const/4 p1, 0x1

    .line 68
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->isZooming:Z

    .line 70
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->isRecording:Z

    if-eqz p0, :cond_2

    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->recordZoomTimes()V

    :cond_2
    return-void
.end method

.method public final stopZoom()V
    .locals 2

    .line 78
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->cameraAccessor:Lcom/sonymobile/cinemapro/CameraAccessor;

    move-object v1, p0

    check-cast v1, Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/CameraAccessor;->unregisterZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V

    const/4 v0, 0x0

    .line 79
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->stopWhenReachEnd:Z

    .line 80
    iput v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->stepOfOneTick:I

    .line 259
    new-array v1, v0, [Ljava/lang/Float;

    .line 81
    iput-object v1, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRatioList:[Ljava/lang/Float;

    .line 82
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->isZooming:Z

    .line 83
    iput v0, p0, Lcom/sonymobile/cinemapro/controller/ZoomController;->zoomRequestCounter:I

    return-void
.end method
