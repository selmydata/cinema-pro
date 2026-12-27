.class public Lcom/sonymobile/cinemapro/recorder/RecorderFactory;
.super Ljava/lang/Object;
.source "RecorderFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;
    }
.end annotation


# static fields
.field private static MIN_VIDEO_DURATION_MILLIS:J = 0xbb8L


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Landroid/content/Context;Lcom/sonymobile/cinemapro/recorder/utility/Accessor;Landroid/os/Handler;Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;Z)Lcom/sonymobile/cinemapro/recorder/RecorderController;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/recorder/utility/Accessor<",
            "Lcom/sonymobile/cinemapro/device/CameraActionSound;",
            ">;",
            "Landroid/os/Handler;",
            "Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;",
            "Z)",
            "Lcom/sonymobile/cinemapro/recorder/RecorderController;"
        }
    .end annotation

    .line 59
    invoke-static {p3}, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->-$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;)Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    move-result-object v2

    invoke-static {p3}, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->-$$Nest$fgetmProgressNotificationIntervalMillis(Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;)I

    move-result v4

    invoke-static {p3}, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->-$$Nest$fgetmIsShutterSoundOn(Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;)Z

    move-result v6

    invoke-static {p3}, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;->-$$Nest$fgetmVideoStabilizationMode(Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "intelligent_active"

    .line 67
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v5, p4

    .line 59
    invoke-static/range {v0 .. v7}, Lcom/sonymobile/cinemapro/recorder/RecorderFactory;->createDefault(Landroid/content/Context;Lcom/sonymobile/cinemapro/recorder/utility/Accessor;Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;Landroid/os/Handler;IZZZ)Lcom/sonymobile/cinemapro/recorder/RecorderController;

    move-result-object p0

    return-object p0
.end method

.method private static createDefault(Landroid/content/Context;Lcom/sonymobile/cinemapro/recorder/utility/Accessor;Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;Landroid/os/Handler;IZZZ)Lcom/sonymobile/cinemapro/recorder/RecorderController;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/recorder/utility/Accessor<",
            "Lcom/sonymobile/cinemapro/device/CameraActionSound;",
            ">;",
            "Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;",
            "Landroid/os/Handler;",
            "IZZZ)",
            "Lcom/sonymobile/cinemapro/recorder/RecorderController;"
        }
    .end annotation

    move/from16 v0, p5

    move/from16 v13, p7

    .line 86
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Create recorder : VanillaCameraRecorderController progress-interval:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v8, p4

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " useSOMCMediaRecorder:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " shutter-sound:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v12, p6

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " intelligent-active:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 94
    new-instance v14, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;

    new-instance v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;

    const/4 v1, 0x2

    move-object v2, p0

    invoke-direct {v3, p0, v1, v0, v13}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;-><init>(Landroid/content/Context;IZZ)V

    sget-wide v5, Lcom/sonymobile/cinemapro/recorder/RecorderFactory;->MIN_VIDEO_DURATION_MILLIS:J

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v9, 0x1

    move-object v0, v14

    move-object v1, p0

    move-object/from16 v2, p1

    move-object/from16 v4, p2

    move-object/from16 v7, p3

    invoke-direct/range {v0 .. v13}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/recorder/utility/Accessor;Lcom/sonymobile/cinemapro/recorder/RecorderInterface;Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;JLandroid/os/Handler;IZZZZZ)V

    return-object v14
.end method
