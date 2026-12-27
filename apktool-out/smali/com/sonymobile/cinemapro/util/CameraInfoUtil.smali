.class public final Lcom/sonymobile/cinemapro/util/CameraInfoUtil;
.super Ljava/lang/Object;
.source "CameraInfoUtil.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u001bB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u00082\u0006\u0010\n\u001a\u00020\u0005H\u0007J\u0012\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\n\u001a\u00020\u0005H\u0007J\u0014\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004H\u0002J\u0017\u0010\u000e\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u0005H\u0007\u00a2\u0006\u0002\u0010\u000fJ\u0017\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007\u00a2\u0006\u0002\u0010\u0012J\u0017\u0010\u0013\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007\u00a2\u0006\u0002\u0010\u0012J\u0017\u0010\u0014\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007\u00a2\u0006\u0002\u0010\u0012J\u0017\u0010\u0015\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007\u00a2\u0006\u0002\u0010\u0012J\u0017\u0010\u0016\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007\u00a2\u0006\u0002\u0010\u0012J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\n\u001a\u00020\u0005H\u0007J\u0017\u0010\u0019\u001a\u0004\u0018\u00010\u00182\u0006\u0010\n\u001a\u00020\u0005H\u0007\u00a2\u0006\u0002\u0010\u001aR\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/util/CameraInfoUtil;",
        "",
        "()V",
        "INFO_LIST",
        "",
        "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
        "Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;",
        "getApertures",
        "",
        "",
        "mode",
        "getCameraId",
        "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
        "getCameraInfo",
        "getFocalLength",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Float;",
        "getFocalLengthResId",
        "",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;",
        "getLensResId",
        "getMaxFocalLength",
        "getMinFocalLength",
        "getPriorityNum",
        "isCapturingModeSupported",
        "",
        "isHybridZoomSupported",
        "(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;",
        "SensorInfo",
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
.field private static final INFO_LIST:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    .line 18
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v0, Ljava/util/Map;

    sput-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INFO_LIST:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final getApertures(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraInfo()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->getApertures()Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraInfo()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final getCameraInfo()Ljava/util/Map;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;",
            ">;"
        }
    .end annotation

    .line 73
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INFO_LIST:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_4

    .line 75
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->values()[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v15, v0, v3

    .line 76
    sget-object v5, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->EXTERNAL:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    if-eq v15, v5, :cond_3

    .line 81
    invoke-static {v15}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isCameraIdSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v5

    if-nez v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_4

    .line 86
    :cond_0
    invoke-static {v15}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedFocalLength(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object v14

    .line 88
    invoke-static {v15}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getHybridZoomRatioRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object v16

    .line 90
    invoke-static {v15}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSensorName(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "getSensorName(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    invoke-static {v5}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo;->getInfo(Ljava/lang/String;)Ljava/util/List;

    move-result-object v13

    .line 90
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 91
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v12

    move v11, v2

    :goto_1
    if-ge v11, v12, :cond_3

    .line 92
    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    .line 94
    invoke-static {v15}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHybridZoomSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v6

    const-string v7, "get(...)"

    if-eqz v6, :cond_1

    .line 95
    invoke-interface {v14, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    :goto_2
    move v7, v6

    goto :goto_3

    .line 97
    :cond_1
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v6

    if-lt v11, v6, :cond_2

    goto/16 :goto_4

    .line 100
    :cond_2
    invoke-interface {v14, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    goto :goto_2

    .line 102
    :goto_3
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->getMinFocalLength()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 103
    invoke-virtual/range {v16 .. v16}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    invoke-interface {v13, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->getMinFocalLength()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v8, v9

    float-to-int v8, v8

    .line 104
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v17

    .line 105
    sget-object v10, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INFO_LIST:Ljava/util/Map;

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v6

    aget-object v9, v6, v4

    .line 106
    new-instance v8, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    .line 107
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->getFocalLengthResId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->getLensResId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    .line 108
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->getApertures()Ljava/util/List;

    move-result-object v20

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->getMinFocalLength()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    .line 109
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->getMaxFocalLength()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/util/capability/CameraSensorInfo$Info;->getPriorityNum()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    move-object v5, v8

    move-object v6, v15

    move-object v2, v8

    move-object/from16 v8, v18

    move-object/from16 v18, v0

    move-object v0, v9

    move-object/from16 v9, v19

    move/from16 v19, v1

    move-object v1, v10

    move-object/from16 v10, v20

    move/from16 v20, v11

    move-object/from16 v11, v21

    move/from16 v21, v12

    move-object/from16 v12, v22

    move-object/from16 v22, v13

    move-object/from16 v13, v23

    move-object/from16 v23, v14

    move/from16 v14, v17

    .line 106
    invoke-direct/range {v5 .. v14}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;-><init>(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FLjava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    .line 105
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v11, v20, 0x1

    move-object/from16 v0, v18

    move/from16 v1, v19

    move/from16 v12, v21

    move-object/from16 v13, v22

    move-object/from16 v14, v23

    const/4 v2, 0x0

    goto/16 :goto_1

    :cond_3
    :goto_4
    move-object/from16 v18, v0

    move/from16 v19, v1

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, v18

    move/from16 v1, v19

    const/4 v2, 0x0

    goto/16 :goto_0

    .line 116
    :cond_4
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INFO_LIST:Ljava/util/Map;

    return-object v0
.end method

.method public static final getFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Float;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraInfo()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->getFocalLength()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final getFocalLengthResId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraInfo()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->getFocalLengthResId()Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final getLensResId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraInfo()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->getLensResId()Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final getMaxFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraInfo()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->getMaxFocalLength()Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final getMinFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraInfo()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->getMinFocalLength()Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final getPriorityNum(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraInfo()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->getPriorityNum()Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final isCapturingModeSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isCameraIdSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Float;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final isHybridZoomSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "mode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    sget-object v0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/CameraInfoUtil;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraInfo()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;->isHybridZoomSupported()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
