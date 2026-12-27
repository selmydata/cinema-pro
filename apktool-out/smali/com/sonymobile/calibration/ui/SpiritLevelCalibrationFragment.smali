.class public Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;
.super Landroidx/fragment/app/Fragment;
.source "SpiritLevelCalibrationFragment.java"

# interfaces
.implements Landroidx/core/app/ActivityCompat$OnRequestPermissionsResultCallback;
.implements Lcom/sonymobile/calibration/util/SpiritLevelMonitor$SpiritLevelListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;,
        Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;,
        Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CompareSizesByArea;,
        Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;,
        Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ErrorDialog;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final DEFAULT_CALIBRATE_ANGLE:F = 0.0f

.field private static final DEFAULT_PREVIEW_FPS:I = 0x1e

.field public static final EXTRA_CALIBRATION_OFFSET:Ljava/lang/String; = "EXTRA_CALIBRATION_OFFSET"

.field public static final FRAGMENT_DIALOG:Ljava/lang/String; = "dialog"

.field private static final MATRIX_SIZE:I = 0x9

.field private static final MAX_CALIBRATE_ANGLE:F = 20.0f

.field private static final MAX_PREVIEW_HEIGHT:I = 0x438

.field private static final MAX_PREVIEW_WIDTH:I = 0x780

.field private static final MIN_CALIBRATE_ANGLE:F = -20.0f

.field private static final ORIENTATIONS:Landroid/util/SparseIntArray;

.field private static final RATIO_FOUR_TO_THREE:F = 1.3333334f

.field private static final STATE_PREVIEW:I = 0x0

.field private static final SURFACE_FRAME_RATE:F = 60.0f

.field private static final WAIT_TEXTUREVIEW_PREPARED_TIMEOUT_MILLIS:I = 0x3e8

.field private static mCalibrateAngle:F


# instance fields
.field private configuration:Landroid/hardware/camera2/params/SessionConfiguration;

.field private mBack:Landroid/widget/ImageView;

.field private mBackgroundHandler:Landroid/os/Handler;

.field private mBackgroundThread:Landroid/os/HandlerThread;

.field private mCalibrate:Landroid/widget/TextView;

.field private mCameraDevice:Landroid/hardware/camera2/CameraDevice;

.field private mCameraId:Ljava/lang/String;

.field private mCameraManager:Landroid/hardware/camera2/CameraManager;

.field private mCameraServiceMonitor:Lcom/sonymobile/calibration/util/CameraServiceMonitor;

.field private mCaptureCallback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

.field private mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

.field private final mCloseCameraRunnable:Ljava/lang/Runnable;

.field private final mDelayedRunnable:Ljava/lang/Runnable;

.field private mDialog:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;

.field private final mErrorRunnable:Ljava/lang/Runnable;

.field private mLatch:Ljava/util/concurrent/CountDownLatch;

.field private mLayoutMain:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private mLpTextureView:Landroid/view/ViewGroup$LayoutParams;

.field private mOnClickListener:Landroid/view/View$OnClickListener;

.field private volatile mOrientation:I

.field private mPoseRotation:[F

.field private mPoseRotationListener:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;

.field private mPreviewRequest:Landroid/hardware/camera2/CaptureRequest;

.field private mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

.field private mPreviewSize:Landroid/util/Size;

.field private mReset:Landroid/widget/TextView;

.field private mRollAngle:F

.field private mSensorOrientation:I

.field private mSpiritLevelMonitor:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

.field private final mStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

.field private final mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

.field private mTextureIndex:I

.field private mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

.field private final mWaitLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 106
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->ORIENTATIONS:Landroid/util/SparseIntArray;

    const/4 v0, 0x0

    .line 188
    sput v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCalibrateAngle:F

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 420
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 105
    iput v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mOrientation:I

    const/4 v0, 0x0

    .line 109
    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mDialog:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;

    .line 110
    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLayoutMain:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 113
    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLatch:Ljava/util/concurrent/CountDownLatch;

    .line 114
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mWaitLock:Ljava/lang/Object;

    .line 115
    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->configuration:Landroid/hardware/camera2/params/SessionConfiguration;

    .line 141
    new-instance v1, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$1;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V

    iput-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    const/4 v1, 0x0

    .line 189
    iput v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mRollAngle:F

    .line 208
    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPoseRotationListener:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;

    .line 212
    new-instance v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$2;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCaptureCallback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    .line 266
    new-instance v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$3;

    invoke-direct {v0, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$3;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 330
    new-instance v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;

    invoke-direct {v0, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$4;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mOnClickListener:Landroid/view/View$OnClickListener;

    .line 686
    new-instance v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$5;

    invoke-direct {v0, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$5;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mDelayedRunnable:Ljava/lang/Runnable;

    .line 701
    new-instance v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$6;

    invoke-direct {v0, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$6;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mErrorRunnable:Ljava/lang/Runnable;

    .line 709
    new-instance v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$7;

    invoke-direct {v0, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$7;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCloseCameraRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;II)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->openCamera(II)V

    return-void
.end method

.method static synthetic access$100(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;II)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->configureTransform(II)V

    return-void
.end method

.method static synthetic access$1000(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraDevice;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;Landroid/hardware/camera2/CameraDevice;)Landroid/hardware/camera2/CameraDevice;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Lcom/sonymobile/calibration/ui/AutoFitTextureView;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->createCameraPreviewSession()V

    return-void
.end method

.method static synthetic access$1300(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)I
    .locals 0

    .line 93
    iget p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mOrientation:I

    return p0
.end method

.method static synthetic access$1400(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)F
    .locals 0

    .line 93
    iget p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mRollAngle:F

    return p0
.end method

.method static synthetic access$1500()F
    .locals 1

    .line 93
    sget v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCalibrateAngle:F

    return v0
.end method

.method static synthetic access$1502(F)F
    .locals 0

    .line 93
    sput p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCalibrateAngle:F

    return p0
.end method

.method static synthetic access$1600(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->showConfirmDialog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraDevice$StateCallback;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/os/Handler;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->closeCamera()V

    return-void
.end method

.method static synthetic access$200(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mDialog:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraCaptureSession;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p0
.end method

.method static synthetic access$2002(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;Landroid/hardware/camera2/CameraCaptureSession;)Landroid/hardware/camera2/CameraCaptureSession;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CaptureRequest;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewRequest:Landroid/hardware/camera2/CaptureRequest;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCaptureCallback:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    return-object p0
.end method

.method static synthetic access$300(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;II)Z
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->isTextureViewPrepared(II)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Ljava/lang/Object;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mWaitLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$500(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static synthetic access$502(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;Ljava/util/concurrent/CountDownLatch;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p1
.end method

.method static synthetic access$600(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)[F
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPoseRotation:[F

    return-object p0
.end method

.method static synthetic access$602(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;[F)[F
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPoseRotation:[F

    return-object p1
.end method

.method static synthetic access$700(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPoseRotationListener:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;

    return-object p0
.end method

.method static synthetic access$702(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;)Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPoseRotationListener:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$PoseRotationListener;

    return-object p1
.end method

.method static synthetic access$800(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Landroid/hardware/camera2/CameraManager;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    return-object p0
.end method

.method static synthetic access$900(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)Ljava/lang/String;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraId:Ljava/lang/String;

    return-object p0
.end method

.method private static chooseOptimalSize([Landroid/util/Size;IIIILandroid/util/Size;)Landroid/util/Size;
    .locals 9

    .line 387
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 389
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 390
    invoke-virtual {p5}, Landroid/util/Size;->getWidth()I

    move-result v2

    .line 391
    invoke-virtual {p5}, Landroid/util/Size;->getHeight()I

    move-result p5

    .line 392
    array-length v3, p0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_2

    aget-object v6, p0, v5

    .line 393
    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v7

    if-gt v7, p3, :cond_1

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v7

    if-gt v7, p4, :cond_1

    .line 394
    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v8

    mul-int/2addr v8, p5

    div-int/2addr v8, v2

    if-ne v7, v8, :cond_1

    .line 395
    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v7

    if-lt v7, p1, :cond_0

    .line 396
    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v7

    if-lt v7, p2, :cond_0

    .line 397
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 399
    :cond_0
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 406
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 407
    new-instance p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CompareSizesByArea;

    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CompareSizesByArea;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Size;

    return-object p0

    .line 408
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_4

    .line 409
    new-instance p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CompareSizesByArea;

    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CompareSizesByArea;-><init>()V

    invoke-static {v1, p0}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/Size;

    return-object p0

    .line 411
    :cond_4
    aget-object p0, p0, v4

    return-object p0
.end method

.method private closeCamera()V
    .locals 2

    .line 673
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraServiceMonitor:Lcom/sonymobile/calibration/util/CameraServiceMonitor;

    if-eqz v0, :cond_0

    .line 674
    invoke-virtual {v0}, Lcom/sonymobile/calibration/util/CameraServiceMonitor;->cancelDelayedRunnable()V

    .line 676
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 677
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 678
    iput-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 680
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    if-eqz v0, :cond_2

    .line 681
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 682
    iput-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    :cond_2
    return-void
.end method

.method private configureTransform(II)V
    .locals 9

    .line 827
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 828
    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    if-eqz v1, :cond_4

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 831
    :cond_0
    invoke-virtual {v0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 832
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 833
    new-instance v2, Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 834
    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-direct {v4, v3, v3, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 835
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    .line 836
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x2

    if-eq v6, v0, :cond_2

    const/4 v6, 0x3

    if-ne v6, v0, :cond_1

    goto :goto_0

    :cond_1
    if-ne v7, v0, :cond_3

    const/high16 p1, 0x43340000    # 180.0f

    .line 846
    invoke-virtual {v1, p1, v3, v5}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    goto :goto_1

    .line 838
    :cond_2
    :goto_0
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    sub-float v6, v3, v6

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    sub-float v8, v5, v8

    invoke-virtual {v4, v6, v8}, Landroid/graphics/RectF;->offset(FF)V

    .line 839
    sget-object v6, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v2, v4, v6}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 840
    iget-object v2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    .line 841
    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr p2, v2

    iget-object v2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    .line 842
    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr p1, v2

    .line 840
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 843
    invoke-virtual {v1, p1, p1, v3, v5}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    sub-int/2addr v0, v7

    mul-int/lit8 v0, v0, 0x5a

    int-to-float p1, v0

    .line 844
    invoke-virtual {v1, p1, v3, v5}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 848
    :cond_3
    :goto_1
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    invoke-virtual {p0, v1}, Lcom/sonymobile/calibration/ui/AutoFitTextureView;->setTransform(Landroid/graphics/Matrix;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private createCameraPreviewSession()V
    .locals 5

    .line 744
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    invoke-virtual {v0}, Lcom/sonymobile/calibration/ui/AutoFitTextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    .line 748
    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 751
    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 753
    invoke-direct {p0, v1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->setSurfaceFrameRate(Landroid/view/Surface;)V

    .line 756
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    const/4 v2, 0x1

    .line 757
    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    .line 758
    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->addTarget(Landroid/view/Surface;)V

    .line 761
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x4

    .line 762
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 761
    invoke-virtual {v0, v2, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 765
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/16 v3, 0x1e

    .line 767
    invoke-direct {p0, v3}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getFpsRange(I)Landroid/util/Range;

    move-result-object v3

    .line 765
    invoke-virtual {v0, v2, v3}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 769
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewRequestBuilder:Landroid/hardware/camera2/CaptureRequest$Builder;

    invoke-virtual {v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewRequest:Landroid/hardware/camera2/CaptureRequest;

    .line 771
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 772
    new-instance v2, Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-direct {v2, v1}, Landroid/hardware/camera2/params/OutputConfiguration;-><init>(Landroid/view/Surface;)V

    .line 773
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 776
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "CameraCaptureSessionCallback"

    .line 775
    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 778
    new-instance v2, Landroid/hardware/camera2/params/SessionConfiguration;

    new-instance v3, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;

    invoke-direct {v3, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$8;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V

    const/4 v4, 0x0

    invoke-direct {v2, v4, v0, v1, v3}, Landroid/hardware/camera2/params/SessionConfiguration;-><init>(ILjava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V

    iput-object v2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->configuration:Landroid/hardware/camera2/params/SessionConfiguration;

    .line 808
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewRequest:Landroid/hardware/camera2/CaptureRequest;

    invoke-virtual {v2, v0}, Landroid/hardware/camera2/params/SessionConfiguration;->setSessionParameters(Landroid/hardware/camera2/CaptureRequest;)V

    .line 810
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraDevice:Landroid/hardware/camera2/CameraDevice;

    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->configuration:Landroid/hardware/camera2/params/SessionConfiguration;

    invoke-virtual {v0, p0}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 814
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 812
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private static getDisplayRectSize(Landroid/content/Context;)Landroid/graphics/Rect;
    .locals 4

    .line 1000
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 1001
    invoke-interface {p0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    .line 1003
    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 1005
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    .line 1004
    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 1007
    iget v1, v0, Landroid/graphics/Insets;->right:I

    iget v2, v0, Landroid/graphics/Insets;->left:I

    add-int/2addr v1, v2

    .line 1008
    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    add-int/2addr v2, v0

    .line 1009
    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    .line 1011
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v3

    sub-int/2addr v3, v1

    .line 1012
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    sub-int/2addr p0, v2

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v3, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method private getFpsRange(I)Landroid/util/Range;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 989
    new-instance p0, Landroid/util/Range;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    return-object p0
.end method

.method private isTextureViewPrepared(II)Z
    .locals 2

    .line 993
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->getDisplay()Landroid/view/Display;

    move-result-object p0

    .line 994
    invoke-virtual {p0}, Landroid/view/Display;->getHeight()I

    move-result p0

    int-to-float v0, p0

    const v1, 0x3faaaaab

    mul-float/2addr v0, v1

    float-to-int v0, v0

    if-ne p1, v0, :cond_0

    if-ne p2, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static newInstance()Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;
    .locals 1

    .line 416
    new-instance v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    invoke-direct {v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;-><init>()V

    return-object v0
.end method

.method private openCamera(II)V
    .locals 2

    .line 646
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mDialog:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;->isDialogShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 650
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->setUpCameraOutputs(II)V

    .line 651
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->configureTransform(II)V

    .line 653
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraServiceMonitor:Lcom/sonymobile/calibration/util/CameraServiceMonitor;

    invoke-virtual {p1}, Lcom/sonymobile/calibration/util/CameraServiceMonitor;->isCameraAvailable()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 655
    :try_start_0
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraId:Ljava/lang/String;

    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mStateCallback:Landroid/hardware/camera2/CameraDevice$StateCallback;

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundHandler:Landroid/os/Handler;

    invoke-virtual {p1, p2, v0, v1}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 659
    invoke-virtual {p1}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 660
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    .line 661
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 657
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    goto :goto_0

    .line 664
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraServiceMonitor:Lcom/sonymobile/calibration/util/CameraServiceMonitor;

    iget-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mDelayedRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Lcom/sonymobile/calibration/util/CameraServiceMonitor;->runAfterCameraAvailable(Ljava/lang/Runnable;)V

    .line 665
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraServiceMonitor:Lcom/sonymobile/calibration/util/CameraServiceMonitor;

    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mErrorRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Lcom/sonymobile/calibration/util/CameraServiceMonitor;->setErrorRunnable(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method private setSurfaceFrameRate(Landroid/view/Surface;)V
    .locals 4

    .line 1016
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "display"

    .line 1017
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    const/4 v0, 0x0

    .line 1018
    invoke-virtual {p0, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p0

    .line 1019
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    .line 1021
    array-length v1, p0

    if-lez v1, :cond_4

    .line 1023
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1025
    array-length v2, p0

    :goto_0
    if-ge v0, v2, :cond_0

    aget-object v3, p0, v0

    .line 1026
    invoke-virtual {v3}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1028
    :cond_0
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1032
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 1033
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x42700000    # 60.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    const/4 p0, 0x1

    if-nez v0, :cond_3

    .line 1039
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, p0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 1042
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {p1, v0, p0}, Landroid/view/Surface;->setFrameRate(FI)V

    :cond_4
    return-void
.end method

.method private setUpCameraOutputs(II)V
    .locals 16

    move-object/from16 v0, p0

    .line 510
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    .line 513
    :try_start_0
    iget-object v2, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v2}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_13

    aget-object v6, v2, v5

    .line 514
    iget-object v7, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    .line 515
    invoke-virtual {v7, v6}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v7

    .line 517
    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    if-eqz v8, :cond_0

    .line 518
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-nez v8, :cond_0

    goto :goto_3

    .line 523
    :cond_0
    invoke-virtual {v7}, Landroid/hardware/camera2/CameraCharacteristics;->getPhysicalCameraIds()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    const/4 v9, 0x1

    if-le v8, v9, :cond_1

    goto :goto_3

    .line 527
    :cond_1
    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-nez v8, :cond_2

    goto :goto_3

    .line 534
    :cond_2
    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->REQUEST_AVAILABLE_CAPABILITIES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [I

    if-eqz v10, :cond_7

    .line 539
    array-length v11, v10

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_1
    if-ge v12, v11, :cond_5

    aget v15, v10, v12

    const/16 v4, 0xc

    if-ne v15, v4, :cond_3

    move v13, v9

    goto :goto_2

    :cond_3
    if-nez v15, :cond_4

    move v14, v9

    :cond_4
    :goto_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_5
    if-nez v13, :cond_6

    if-nez v14, :cond_7

    :cond_6
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 552
    :cond_7
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/SizeF;

    .line 554
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 559
    array-length v4, v3

    const/high16 v5, -0x40800000    # -1.0f

    const/4 v10, 0x0

    :goto_4
    if-ge v10, v4, :cond_a

    aget v11, v3, v10

    const/4 v12, 0x0

    cmpg-float v12, v5, v12

    if-ltz v12, :cond_8

    .line 560
    invoke-static {v5, v11}, Ljava/lang/Float;->compare(FF)I

    move-result v12

    if-lez v12, :cond_9

    :cond_8
    move v5, v11

    :cond_9
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 565
    :cond_a
    invoke-virtual {v2}, Landroid/util/SizeF;->getWidth()F

    move-result v3

    float-to-double v3, v3

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    .line 566
    invoke-virtual {v2}, Landroid/util/SizeF;->getHeight()F

    move-result v2

    float-to-double v12, v2

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v10

    add-double/2addr v3, v10

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    .line 565
    invoke-static {v3, v4, v10, v11}, Ljava/lang/Math;->pow(DD)D

    .line 572
    iput-object v6, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraId:Ljava/lang/String;

    const/16 v2, 0x100

    .line 577
    invoke-virtual {v8, v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CompareSizesByArea;

    invoke-direct {v3}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CompareSizesByArea;-><init>()V

    .line 576
    invoke-static {v2, v3}, Ljava/util/Collections;->max(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/util/Size;

    .line 581
    invoke-virtual {v1}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    .line 583
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v7, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mSensorOrientation:I

    const/4 v4, 0x2

    if-eqz v2, :cond_c

    if-eq v2, v9, :cond_b

    if-eq v2, v4, :cond_c

    const/4 v5, 0x3

    if-eq v2, v5, :cond_b

    goto :goto_5

    :cond_b
    if-eqz v3, :cond_e

    const/16 v2, 0xb4

    if-ne v3, v2, :cond_d

    goto :goto_6

    :cond_c
    const/16 v2, 0x5a

    if-eq v3, v2, :cond_e

    const/16 v2, 0x10e

    if-ne v3, v2, :cond_d

    goto :goto_6

    :cond_d
    :goto_5
    const/4 v9, 0x0

    .line 601
    :cond_e
    :goto_6
    invoke-static {v1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getDisplayRectSize(Landroid/content/Context;)Landroid/graphics/Rect;

    move-result-object v1

    .line 605
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    .line 606
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-eqz v9, :cond_f

    .line 611
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 612
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    move/from16 v12, p1

    move/from16 v11, p2

    goto :goto_7

    :cond_f
    move/from16 v11, p1

    move/from16 v12, p2

    :goto_7
    const/16 v1, 0x780

    if-le v2, v1, :cond_10

    move v13, v1

    goto :goto_8

    :cond_10
    move v13, v2

    :goto_8
    const/16 v1, 0x438

    if-le v3, v1, :cond_11

    move v14, v1

    goto :goto_9

    :cond_11
    move v14, v3

    .line 623
    :goto_9
    const-class v1, Landroid/graphics/SurfaceTexture;

    invoke-virtual {v8, v1}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(Ljava/lang/Class;)[Landroid/util/Size;

    move-result-object v10

    invoke-static/range {v10 .. v15}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->chooseOptimalSize([Landroid/util/Size;IIIILandroid/util/Size;)Landroid/util/Size;

    move-result-object v1

    iput-object v1, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    .line 628
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-ne v1, v4, :cond_12

    .line 630
    iget-object v1, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    iget-object v2, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    .line 631
    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v2

    iget-object v0, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    move-result v0

    .line 630
    invoke-virtual {v1, v2, v0}, Lcom/sonymobile/calibration/ui/AutoFitTextureView;->setAspectRatio(II)V

    goto :goto_a

    .line 633
    :cond_12
    iget-object v1, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    iget-object v2, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    .line 634
    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    iget-object v0, v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mPreviewSize:Landroid/util/Size;

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    .line 633
    invoke-virtual {v1, v2, v0}, Lcom/sonymobile/calibration/ui/AutoFitTextureView;->setAspectRatio(II)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_a
    return-void

    :catch_0
    move-exception v0

    .line 641
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_b

    :catch_1
    move-exception v0

    .line 639
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    :cond_13
    :goto_b
    return-void
.end method

.method private showConfirmDialog(Ljava/lang/String;)V
    .locals 2

    .line 977
    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;->newInstance(Ljava/lang/String;)Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mDialog:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;

    .line 978
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const-string v1, "dialog"

    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;->showNow(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 979
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCloseCameraRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startBackgroundThread()V
    .locals 2

    .line 720
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "CameraBackground"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundThread:Landroid/os/HandlerThread;

    .line 721
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 722
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundHandler:Landroid/os/Handler;

    return-void
.end method

.method private stopBackgroundThread()V
    .locals 1

    .line 729
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    .line 731
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->join()V

    const/4 v0, 0x0

    .line 732
    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundThread:Landroid/os/HandlerThread;

    .line 733
    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundHandler:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 735
    invoke-virtual {p0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 461
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 426
    sget p0, Lcom/sonymobile/calibration/lib/R$layout;->fragment_calibration_main:I

    const/4 p3, 0x0

    invoke-virtual {p1, p0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public onDestroy()V
    .locals 3

    .line 494
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 495
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mDialog:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 496
    iput-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mDialog:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$ConfirmationDialog;

    .line 498
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object v2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraServiceMonitor:Lcom/sonymobile/calibration/util/CameraServiceMonitor;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/CameraManager;->unregisterAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V

    .line 499
    iput-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraServiceMonitor:Lcom/sonymobile/calibration/util/CameraServiceMonitor;

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 479
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLayoutMain:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    .line 480
    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V

    .line 481
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    invoke-virtual {v0}, Lcom/sonymobile/calibration/ui/AutoFitTextureView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLpTextureView:Landroid/view/ViewGroup$LayoutParams;

    .line 482
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    invoke-virtual {v0}, Lcom/sonymobile/calibration/ui/AutoFitTextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureIndex:I

    .line 483
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLayoutMain:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->removeView(Landroid/view/View;)V

    .line 485
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->closeCamera()V

    .line 486
    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->stopBackgroundThread()V

    .line 487
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mSpiritLevelMonitor:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->setCameraAccessor(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;)V

    .line 488
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mSpiritLevelMonitor:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    invoke-virtual {v0, p0}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->unregisterSpiritLevelListener(Lcom/sonymobile/calibration/util/SpiritLevelMonitor$SpiritLevelListener;)V

    .line 489
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 4

    .line 466
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLayoutMain:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sonymobile/calibration/ui/AutoFitTextureView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    .line 467
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLayoutMain:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    iget v2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureIndex:I

    iget-object v3, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLpTextureView:Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1, v2, v3}, Landroidx/constraintlayout/widget/ConstraintLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 468
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLayoutMain:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V

    .line 470
    :cond_0
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 471
    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->startBackgroundThread()V

    .line 472
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    invoke-virtual {v0, v1}, Lcom/sonymobile/calibration/ui/AutoFitTextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 473
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mSpiritLevelMonitor:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    new-instance v1, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;

    invoke-direct {v1, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->setCameraAccessor(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment$CameraAccessor;)V

    .line 474
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mSpiritLevelMonitor:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    invoke-virtual {v0, p0}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->registerSpiritLevelListener(Lcom/sonymobile/calibration/util/SpiritLevelMonitor$SpiritLevelListener;)V

    return-void
.end method

.method public onSpiritLevelChanged(IFF)V
    .locals 0

    .line 905
    iput p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mOrientation:I

    .line 906
    iput p3, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mRollAngle:F

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 5

    .line 431
    sget p2, Lcom/sonymobile/calibration/lib/R$id;->texture:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    iput-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mTextureView:Lcom/sonymobile/calibration/ui/AutoFitTextureView;

    .line 432
    sget p2, Lcom/sonymobile/calibration/lib/R$id;->calibration_main:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mLayoutMain:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 433
    sget p2, Lcom/sonymobile/calibration/lib/R$id;->calibrate:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCalibrate:Landroid/widget/TextView;

    .line 434
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 435
    sget p2, Lcom/sonymobile/calibration/lib/R$id;->reset:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mReset:Landroid/widget/TextView;

    .line 436
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 437
    sget p2, Lcom/sonymobile/calibration/lib/R$id;->back:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBack:Landroid/widget/ImageView;

    .line 438
    iget-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mOnClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 439
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/calibration/util/SpiritLevelMonitor;->getInstance(Landroid/content/Context;)Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mSpiritLevelMonitor:Lcom/sonymobile/calibration/util/SpiritLevelMonitor;

    .line 440
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string p2, "camera"

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/camera2/CameraManager;

    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    .line 441
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 443
    :try_start_0
    iget-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    invoke-virtual {p2}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    move-result-object p2

    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    .line 444
    iget-object v3, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    .line 445
    invoke-virtual {v3, v2}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v3

    .line 446
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v3, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_0

    .line 447
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    goto :goto_1

    .line 450
    :cond_0
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p2

    .line 453
    invoke-virtual {p2}, Landroid/hardware/camera2/CameraAccessException;->printStackTrace()V

    .line 455
    :cond_1
    new-instance p2, Lcom/sonymobile/calibration/util/CameraServiceMonitor;

    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundHandler:Landroid/os/Handler;

    invoke-direct {p2, v0, p1}, Lcom/sonymobile/calibration/util/CameraServiceMonitor;-><init>(Landroid/os/Handler;Ljava/util/List;)V

    iput-object p2, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraServiceMonitor:Lcom/sonymobile/calibration/util/CameraServiceMonitor;

    .line 456
    iget-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mCameraManager:Landroid/hardware/camera2/CameraManager;

    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->mBackgroundHandler:Landroid/os/Handler;

    invoke-virtual {p1, p2, p0}, Landroid/hardware/camera2/CameraManager;->registerAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V

    return-void
.end method
