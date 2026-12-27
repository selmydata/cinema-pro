.class public Lcom/sonymobile/cinemapro/ActionMode;
.super Ljava/lang/Object;
.source "ActionMode.java"


# instance fields
.field public final mCameraId:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

.field public final mType:I


# direct methods
.method public constructor <init>(ILcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput p1, p0, Lcom/sonymobile/cinemapro/ActionMode;->mType:I

    .line 26
    iput-object p2, p0, Lcom/sonymobile/cinemapro/ActionMode;->mCameraId:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    return-void
.end method
