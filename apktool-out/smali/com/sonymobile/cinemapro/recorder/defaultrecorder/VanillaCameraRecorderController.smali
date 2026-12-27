.class public Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;
.super Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;
.source "VanillaCameraRecorderController.java"


# static fields
.field private static final TRACE:Z = true


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/recorder/utility/Accessor;Lcom/sonymobile/cinemapro/recorder/RecorderInterface;Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;JLandroid/os/Handler;IZZZZZ)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/recorder/utility/Accessor<",
            "Lcom/sonymobile/cinemapro/device/CameraActionSound;",
            ">;",
            "Lcom/sonymobile/cinemapro/recorder/RecorderInterface;",
            "Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;",
            "J",
            "Landroid/os/Handler;",
            "IZZZZZ)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p7

    move-object/from16 v5, p4

    move-wide/from16 v6, p5

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    .line 78
    invoke-direct/range {v0 .. v12}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/recorder/utility/Accessor;Lcom/sonymobile/cinemapro/recorder/RecorderInterface;Landroid/os/Handler;Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;JIZZZZ)V

    .line 90
    const-string v0, "VanillaCameraRecorderController() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    if-eqz p13, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->disableAdjustRecordingTimeByRecorderNotification()V

    .line 101
    :cond_0
    const-string v0, "VanillaCameraRecorderController() X"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    return-void
.end method

.method private static trace(Ljava/lang/String;)V
    .locals 0

    .line 32
    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected prepareInternal(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;)Z
    .locals 1

    .line 106
    const-string v0, "prepareInternal() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    .line 108
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->prepareInternal(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 109
    const-string p0, "prepareInternal() X failed"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 113
    :cond_0
    const-string p0, "prepareInternal() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method protected startInternal()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    .line 119
    const-string v0, "startInternal() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    .line 121
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->startRecorder()Z

    move-result p0

    if-nez p0, :cond_0

    .line 122
    const-string p0, "startInternal() X failed"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 126
    :cond_0
    const-string p0, "startInternal() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method protected startRecorder()Z
    .locals 2

    .line 137
    :try_start_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->startInternal()Z

    move-result p0
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 139
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-nez v1, :cond_0

    .line 140
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->notifyError()V

    const/4 p0, 0x0

    :goto_0
    return p0

    .line 139
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method

.method protected stopInternal()Z
    .locals 1

    .line 147
    const-string v0, "stopInternal() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    .line 149
    invoke-super {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->stopInternal()Z

    move-result p0

    if-nez p0, :cond_0

    .line 150
    const-string p0, "stopInternal() X failed"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 154
    :cond_0
    const-string p0, "stopInternal() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/VanillaCameraRecorderController;->trace(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method
