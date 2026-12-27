.class public final Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;
.super Ljava/lang/Object;
.source "CameraInfoUtil.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/util/CameraInfoUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SensorInfo"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0010\u0018\u00002\u00020\u0001B_\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0007\u0012\u000e\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\n\u0012\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0007\u0012\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0007\u0012\u0008\u0010\r\u001a\u0004\u0018\u00010\u0007\u0012\u0006\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0002\u0010\u0010R\u0019\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\n\n\u0002\u0010\u0019\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u000e\u001a\u00020\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u001aR\u0015\u0010\u0008\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\n\n\u0002\u0010\u0019\u001a\u0004\u0008\u001b\u0010\u0018R\u0015\u0010\u000c\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\n\n\u0002\u0010\u0019\u001a\u0004\u0008\u001c\u0010\u0018R\u0015\u0010\u000b\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\n\n\u0002\u0010\u0019\u001a\u0004\u0008\u001d\u0010\u0018R\u0015\u0010\r\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\n\n\u0002\u0010\u0019\u001a\u0004\u0008\u001e\u0010\u0018\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;",
        "",
        "cameraId",
        "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
        "focalLength",
        "",
        "focalLengthResId",
        "",
        "lensResId",
        "apertures",
        "",
        "minFocalLength",
        "maxFocalLength",
        "priorityNum",
        "isHybridZoomSupported",
        "",
        "(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FLjava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z)V",
        "getApertures",
        "()Ljava/util/List;",
        "getCameraId",
        "()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
        "getFocalLength",
        "()F",
        "getFocalLengthResId",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "()Z",
        "getLensResId",
        "getMaxFocalLength",
        "getMinFocalLength",
        "getPriorityNum",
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


# instance fields
.field private final apertures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final cameraId:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

.field private final focalLength:F

.field private final focalLengthResId:Ljava/lang/Integer;

.field private final isHybridZoomSupported:Z

.field private final lensResId:Ljava/lang/Integer;

.field private final maxFocalLength:Ljava/lang/Integer;

.field private final minFocalLength:Ljava/lang/Integer;

.field private final priorityNum:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FLjava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
            "F",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Z)V"
        }
    .end annotation

    const-string v0, "cameraId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    iput-object p1, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->cameraId:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 121
    iput p2, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->focalLength:F

    .line 122
    iput-object p3, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->focalLengthResId:Ljava/lang/Integer;

    .line 123
    iput-object p4, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->lensResId:Ljava/lang/Integer;

    .line 124
    iput-object p5, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->apertures:Ljava/util/List;

    .line 125
    iput-object p6, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->minFocalLength:Ljava/lang/Integer;

    .line 126
    iput-object p7, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->maxFocalLength:Ljava/lang/Integer;

    .line 127
    iput-object p8, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->priorityNum:Ljava/lang/Integer;

    .line 128
    iput-boolean p9, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->isHybridZoomSupported:Z

    return-void
.end method


# virtual methods
.method public final getApertures()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 124
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->apertures:Ljava/util/List;

    return-object p0
.end method

.method public final getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
    .locals 0

    .line 120
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->cameraId:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    return-object p0
.end method

.method public final getFocalLength()F
    .locals 0

    .line 121
    iget p0, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->focalLength:F

    return p0
.end method

.method public final getFocalLengthResId()Ljava/lang/Integer;
    .locals 0

    .line 122
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->focalLengthResId:Ljava/lang/Integer;

    return-object p0
.end method

.method public final getLensResId()Ljava/lang/Integer;
    .locals 0

    .line 123
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->lensResId:Ljava/lang/Integer;

    return-object p0
.end method

.method public final getMaxFocalLength()Ljava/lang/Integer;
    .locals 0

    .line 126
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->maxFocalLength:Ljava/lang/Integer;

    return-object p0
.end method

.method public final getMinFocalLength()Ljava/lang/Integer;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->minFocalLength:Ljava/lang/Integer;

    return-object p0
.end method

.method public final getPriorityNum()Ljava/lang/Integer;
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->priorityNum:Ljava/lang/Integer;

    return-object p0
.end method

.method public final isHybridZoomSupported()Z
    .locals 0

    .line 128
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->isHybridZoomSupported:Z

    return p0
.end method
