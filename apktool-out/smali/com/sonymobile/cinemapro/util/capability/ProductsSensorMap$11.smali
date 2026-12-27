.class Lcom/sonymobile/cinemapro/util/capability/ProductsSensorMap$11;
.super Ljava/util/LinkedHashMap;
.source "ProductsSensorMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/util/capability/ProductsSensorMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
        "Lcom/sonymobile/cinemapro/device/CameraInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 4

    .line 111
    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 112
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->PHYSICAL_1:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    new-instance v1, Lcom/sonymobile/cinemapro/device/CameraInfo;

    const-string v2, "SEM52BC0"

    const-string v3, "2"

    invoke-direct {v1, v2, v3}, Lcom/sonymobile/cinemapro/device/CameraInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/util/capability/ProductsSensorMap$11;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->PHYSICAL_2:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    new-instance v1, Lcom/sonymobile/cinemapro/device/CameraInfo;

    const-string v2, "LGI12BC0"

    const-string v3, "3"

    invoke-direct {v1, v2, v3}, Lcom/sonymobile/cinemapro/device/CameraInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/util/capability/ProductsSensorMap$11;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->PHYSICAL_3:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    new-instance v1, Lcom/sonymobile/cinemapro/device/CameraInfo;

    const-string v2, "SEM12BC9"

    const-string v3, "4"

    invoke-direct {v1, v2, v3}, Lcom/sonymobile/cinemapro/device/CameraInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/util/capability/ProductsSensorMap$11;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
