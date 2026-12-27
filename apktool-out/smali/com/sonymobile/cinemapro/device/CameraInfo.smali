.class public Lcom/sonymobile/cinemapro/device/CameraInfo;
.super Ljava/lang/Object;
.source "CameraInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
    }
.end annotation


# instance fields
.field private mDeviceId:Ljava/lang/String;

.field private mSensorName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraInfo;->mSensorName:Ljava/lang/String;

    .line 58
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/CameraInfo;->mDeviceId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDeviceId()Ljava/lang/String;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraInfo;->mDeviceId:Ljava/lang/String;

    return-object p0
.end method

.method public getSensorName()Ljava/lang/String;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraInfo;->mSensorName:Ljava/lang/String;

    return-object p0
.end method
