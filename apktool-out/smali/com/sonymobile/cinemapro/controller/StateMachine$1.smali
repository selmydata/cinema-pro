.class Lcom/sonymobile/cinemapro/controller/StateMachine$1;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/storage/Storage$OnStoreCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    .line 298
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private createContentRecordSettingsItem()Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;
    .locals 26

    move-object/from16 v0, p0

    .line 344
    iget-object v1, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 345
    iget-object v2, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 346
    iget-object v3, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v3

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 347
    iget-object v4, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v4}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v4

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v4, v5}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    .line 348
    iget-object v5, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v5

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v5, v6}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 349
    iget-object v6, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v6}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v6

    sget-object v7, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 350
    invoke-interface {v6, v7}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v6

    check-cast v6, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    .line 351
    iget-object v7, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v7}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v7

    sget-object v8, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v7, v8}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v7

    check-cast v7, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    .line 352
    iget-object v8, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v8}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v8

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 353
    invoke-interface {v8, v9}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v8

    check-cast v8, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 354
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getAbGmValue(Ljava/lang/String;)[F

    move-result-object v9

    .line 355
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getTemperature(Ljava/lang/String;)F

    move-result v8

    .line 357
    sget-object v10, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    if-eq v7, v10, :cond_0

    iget-object v10, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v10}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v10

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 358
    invoke-interface {v10, v11}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v10

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    if-ne v10, v11, :cond_0

    .line 359
    iget-object v10, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v10}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object v10

    iget-object v11, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    .line 360
    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v11

    const v12, 0x7f1002ce

    .line 359
    invoke-static {v10, v11, v8, v12}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getTemperatureDisplayText(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FI)Ljava/lang/String;

    move-result-object v8

    goto :goto_0

    .line 363
    :cond_0
    const-string v8, ""

    :goto_0
    move-object/from16 v18, v8

    const/4 v8, 0x0

    aget v19, v9, v8

    const/4 v8, 0x1

    .line 364
    aget v20, v9, v8

    .line 365
    iget-object v8, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v8}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v8

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v8, v9}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v8

    check-cast v8, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    .line 366
    iget-object v9, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v9}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v9

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 367
    invoke-interface {v9, v10}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v9

    check-cast v9, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    .line 368
    iget-object v10, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v10}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v10

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v10, v11}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v10

    check-cast v10, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    .line 369
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioLevel()Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v11

    .line 370
    new-instance v25, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    .line 371
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->toString()Ljava/lang/String;

    move-result-object v1

    .line 372
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->toString()Ljava/lang/String;

    move-result-object v12

    .line 373
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->toString()Ljava/lang/String;

    move-result-object v13

    .line 374
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->toString()Ljava/lang/String;

    move-result-object v14

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object v0

    .line 375
    invoke-static {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;->getMiddleStringResId(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 376
    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->toString()Ljava/lang/String;

    move-result-object v16

    .line 377
    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->toString()Ljava/lang/String;

    move-result-object v17

    .line 381
    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->getIsoValue()I

    move-result v21

    .line 382
    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;->getShutterSpeedValue()F

    move-result v22

    .line 383
    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->toString()Ljava/lang/String;

    move-result-object v23

    .line 384
    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->toString()Ljava/lang/String;

    move-result-object v24

    move-object/from16 v10, v25

    move-object v11, v1

    invoke-direct/range {v10 .. v24}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIFLjava/lang/String;Ljava/lang/String;)V

    return-object v25
.end method

.method private createContentValue(Lcom/sonyericsson/cameracommon/storage/SavingRequest;ZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)Landroid/content/ContentValues;
    .locals 3

    .line 399
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectRelativePath()Ljava/lang/String;

    move-result-object p0

    .line 400
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x0

    .line 401
    new-array v2, v1, [Ljava/lang/String;

    invoke-static {p0, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    .line 402
    invoke-virtual {p1}, Lcom/sonyericsson/cameracommon/storage/SavingRequest;->getRelativeFilePath()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {p1, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/nio/file/Path;->relativize(Ljava/nio/file/Path;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object p0

    .line 401
    const-string p1, "_data"

    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    const-string p0, "flagged"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 404
    const-string p0, "look"

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getLook()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    const-string p0, "resolution"

    .line 406
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getResolution()Ljava/lang/String;

    move-result-object p1

    .line 405
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    const-string p0, "project_fps"

    .line 408
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getProjectFps()Ljava/lang/String;

    move-result-object p1

    .line 407
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    const-string p0, "fps"

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getFps()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    const-string p0, "lens"

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getLens()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    const-string p0, "stabilizer"

    .line 412
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getStabilizer()Ljava/lang/String;

    move-result-object p1

    .line 411
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    const-string p0, "white_balance"

    .line 414
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getWhiteBalance()Ljava/lang/String;

    move-result-object p1

    .line 413
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    const-string p0, "temperature"

    .line 416
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getTemperature()Ljava/lang/String;

    move-result-object p1

    .line 415
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getAb()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const-string p1, "ab"

    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 418
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getGm()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const-string p1, "gm"

    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 419
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getIso()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "iso"

    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 421
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getShutterAngle()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    .line 420
    const-string p1, "shutter_angle"

    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    .line 422
    const-string p0, "focus"

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getFocus()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    const-string p0, "audio_level"

    .line 424
    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getAudioLevel()Ljava/lang/String;

    move-result-object p1

    .line 423
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private notifyResult(Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;)V
    .locals 2

    .line 335
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$1$1;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$1$1;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$1;Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private saveContentParams(Lcom/sonyericsson/cameracommon/storage/SavingRequest;ZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V
    .locals 1

    .line 389
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 392
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->createContentValue(Lcom/sonyericsson/cameracommon/storage/SavingRequest;ZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)Landroid/content/ContentValues;

    move-result-object p1

    .line 393
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object p2

    iget-object p3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p3

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v0

    .line 394
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectName()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mgetCurrentStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    invoke-virtual {p2, p3, v0, p1, p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->insert(Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I

    return-void
.end method


# virtual methods
.method public onStoreCompleted(Landroid/net/Uri;Lcom/sonyericsson/cameracommon/storage/SavingRequest;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 3

    .line 302
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->createContentRecordSettingsItem()Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    move-result-object v0

    .line 304
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoke uri:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", request:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", savedStorage:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", isFlagged:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmMarkInFlag(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", look:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 306
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getLook()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", resolution:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 307
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getResolution()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", projectFps:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 308
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getProjectFps()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", fps:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 309
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getFps()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", lens:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 310
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getLens()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", stabilizer:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 311
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getStabilizer()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", whiteBalance:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 312
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getWhiteBalance()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", temperature:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 313
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getTemperature()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", ab:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 314
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getAb()F

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", gm:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 315
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getGm()F

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", iso:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 316
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getIso()I

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", shutterAngle:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 317
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getShutterAngle()F

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", focusRange:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 318
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getFocus()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ", AudioLevel:"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    .line 319
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;->getAudioLevel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    .line 304
    invoke-static {p3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 321
    :cond_0
    iget-object p3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmMarkInFlag(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z

    move-result p3

    invoke-direct {p0, p2, p3, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->saveContentParams(Lcom/sonyericsson/cameracommon/storage/SavingRequest;ZLcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;)V

    .line 322
    new-instance p3, Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;

    sget-object v0, Lcom/sonyericsson/cameracommon/mediasaving/MediaSavingResult;->SUCCESS:Lcom/sonyericsson/cameracommon/mediasaving/MediaSavingResult;

    invoke-direct {p3, v0, p1, p2}, Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;-><init>(Lcom/sonyericsson/cameracommon/mediasaving/MediaSavingResult;Landroid/net/Uri;Lcom/sonyericsson/cameracommon/storage/SavingRequest;)V

    invoke-direct {p0, p3}, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->notifyResult(Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;)V

    .line 323
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->setMarkInFlag(Z)V

    return-void
.end method

.method public onStoreFailed(Landroid/net/Uri;Lcom/sonyericsson/cameracommon/storage/SavingRequest;I)V
    .locals 2

    .line 328
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoke uri:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", request:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", reason:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 330
    :cond_0
    new-instance p3, Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;

    sget-object v0, Lcom/sonyericsson/cameracommon/mediasaving/MediaSavingResult;->FAIL:Lcom/sonyericsson/cameracommon/mediasaving/MediaSavingResult;

    invoke-direct {p3, v0, p1, p2}, Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;-><init>(Lcom/sonyericsson/cameracommon/mediasaving/MediaSavingResult;Landroid/net/Uri;Lcom/sonyericsson/cameracommon/storage/SavingRequest;)V

    invoke-direct {p0, p3}, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->notifyResult(Lcom/sonyericsson/cameracommon/mediasaving/StoreDataResult;)V

    .line 331
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$1;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->setMarkInFlag(Z)V

    return-void
.end method
