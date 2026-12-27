.class synthetic Lcom/sonymobile/cinemapro/controller/StateMachine$4;
.super Ljava/lang/Object;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonyericsson$cameracommon$storage$Storage$StorageState:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$StaticEvent:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$recorder$RecorderController$Result:[I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 2696
    invoke-static {}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->values()[Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonyericsson$cameracommon$storage$Storage$StorageState:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->FULL:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    invoke-virtual {v2}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonyericsson$cameracommon$storage$Storage$StorageState:[I

    sget-object v3, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->REMOVED:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    invoke-virtual {v3}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonyericsson$cameracommon$storage$Storage$StorageState:[I

    sget-object v4, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->UNGRANTED:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    invoke-virtual {v4}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    .line 2432
    :catch_2
    invoke-static {}, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->values()[Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$StaticEvent:[I

    :try_start_3
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->EVENT_ON_RECORDING_STARTED:Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    .line 2248
    :catch_3
    invoke-static {}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->values()[Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    :try_start_4
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_INITIALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v3, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_RESUME:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    :try_start_6
    sget-object v3, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_RESUME_TIMEOUT:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    const/4 v3, 0x4

    :try_start_7
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_FINALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/4 v6, 0x5

    aput v6, v4, v5
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_WARNING:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/4 v6, 0x6

    aput v6, v4, v5
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_WARNING_EXTRA:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/4 v6, 0x7

    aput v6, v4, v5
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_COOLING_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x8

    aput v6, v4, v5
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x9

    aput v6, v4, v5
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    :try_start_d
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_REACH_BATTERY_LIMIT:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0xa

    aput v6, v4, v5
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    :try_start_e
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_REACH_BATTERY_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0xb

    aput v6, v4, v5
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    :catch_e
    :try_start_f
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_BATTERY_LEVEL_CHANGED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0xc

    aput v6, v4, v5
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    :catch_f
    :try_start_10
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_CRITICAL:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0xd

    aput v6, v4, v5
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    :catch_10
    :try_start_11
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_NORMAL:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0xe

    aput v6, v4, v5
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    :catch_11
    :try_start_12
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_EVF_PREPARED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0xf

    aput v6, v4, v5
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_12

    :catch_12
    :try_start_13
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_TAKE_PICTURE_DONE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x10

    aput v6, v4, v5
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_13} :catch_13

    :catch_13
    :try_start_14
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_VIDEO_RECORDING_DONE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x11

    aput v6, v4, v5
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_14} :catch_14

    :catch_14
    :try_start_15
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_STORE_REQUESTED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x12

    aput v6, v4, v5
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_15} :catch_15

    :catch_15
    :try_start_16
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_STORE_COMPLETED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x13

    aput v6, v4, v5
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_16} :catch_16

    :catch_16
    :try_start_17
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_CLEAR_FOCUS:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x14

    aput v6, v4, v5
    :try_end_17
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_17} :catch_17

    :catch_17
    :try_start_18
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_DIALOG_CLOSED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x15

    aput v6, v4, v5
    :try_end_18
    .catch Ljava/lang/NoSuchFieldError; {:try_start_18 .. :try_end_18} :catch_18

    :catch_18
    :try_start_19
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STORAGE_ERROR:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x16

    aput v6, v4, v5
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_19} :catch_19

    :catch_19
    :try_start_1a
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STORAGE_MOUNTED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x17

    aput v6, v4, v5
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_1a} :catch_1a

    :catch_1a
    :try_start_1b
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_SET_TOUCHED_POSITION:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x18

    aput v6, v4, v5
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1b .. :try_end_1b} :catch_1b

    :catch_1b
    :try_start_1c
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_RECORDING_ERROR:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x19

    aput v6, v4, v5
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1c .. :try_end_1c} :catch_1c

    :catch_1c
    :try_start_1d
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_SWITCH_CAMERA:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x1a

    aput v6, v4, v5
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1e
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_CAMERA_DEVICE_OPENED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x1b

    aput v6, v4, v5
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1f
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_CAMERA_DEVICE_CLOSED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x1c

    aput v6, v4, v5
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_20
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_CAMERA_ACTIVATED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x1d

    aput v6, v4, v5
    :try_end_20
    .catch Ljava/lang/NoSuchFieldError; {:try_start_20 .. :try_end_20} :catch_20

    :catch_20
    :try_start_21
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x1e

    aput v6, v4, v5
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_21 .. :try_end_21} :catch_21

    :catch_21
    :try_start_22
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x1f

    aput v6, v4, v5
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_22} :catch_22

    :catch_22
    :try_start_23
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STORAGE_READY_STATE_CHANGED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x20

    aput v6, v4, v5
    :try_end_23
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_23} :catch_23

    :catch_23
    :try_start_24
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_EVF_FINALIZED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x21

    aput v6, v4, v5
    :try_end_24
    .catch Ljava/lang/NoSuchFieldError; {:try_start_24 .. :try_end_24} :catch_24

    :catch_24
    :try_start_25
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_PROJECT_LOAD_TIMEOUT:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x22

    aput v6, v4, v5
    :try_end_25
    .catch Ljava/lang/NoSuchFieldError; {:try_start_25 .. :try_end_25} :catch_25

    :catch_25
    :try_start_26
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_PREPARE_WB_CUSTOM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x23

    aput v6, v4, v5
    :try_end_26
    .catch Ljava/lang/NoSuchFieldError; {:try_start_26 .. :try_end_26} :catch_26

    :catch_26
    :try_start_27
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_WB_CUSTOM_TRIGGER:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x24

    aput v6, v4, v5
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_27} :catch_27

    :catch_27
    :try_start_28
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_WB_CUSTOM_TRIGGER:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x25

    aput v6, v4, v5
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_28} :catch_28

    :catch_28
    :try_start_29
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_MONITOR_POSEROTATION:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x26

    aput v6, v4, v5
    :try_end_29
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_29} :catch_29

    :catch_29
    :try_start_2a
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_MONITOR_POSEROTATION:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x27

    aput v6, v4, v5
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_2a} :catch_2a

    :catch_2a
    :try_start_2b
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_MONITOR_HISTOGRAM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x28

    aput v6, v4, v5
    :try_end_2b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2b .. :try_end_2b} :catch_2b

    :catch_2b
    :try_start_2c
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_MONITOR_HISTOGRAM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x29

    aput v6, v4, v5
    :try_end_2c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2c .. :try_end_2c} :catch_2c

    :catch_2c
    :try_start_2d
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_START_MONITOR_ZOOM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x2a

    aput v6, v4, v5
    :try_end_2d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2d .. :try_end_2d} :catch_2d

    :catch_2d
    :try_start_2e
    sget-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent:[I

    sget-object v5, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_MONITOR_ZOOM:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->ordinal()I

    move-result v5

    const/16 v6, 0x2b

    aput v6, v4, v5
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2e .. :try_end_2e} :catch_2e

    .line 1935
    :catch_2e
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->values()[Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    move-result-object v4

    array-length v4, v4

    new-array v4, v4, [I

    sput-object v4, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$recorder$RecorderController$Result:[I

    :try_start_2f
    sget-object v5, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->MAX_DURATION_REACHED:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->ordinal()I

    move-result v5

    aput v1, v4, v5
    :try_end_2f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2f .. :try_end_2f} :catch_2f

    :catch_2f
    :try_start_30
    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$recorder$RecorderController$Result:[I

    sget-object v4, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->MAX_FILESIZE_REACHED:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->ordinal()I

    move-result v4

    aput v0, v1, v4
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_30} :catch_30

    :catch_30
    :try_start_31
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$recorder$RecorderController$Result:[I

    sget-object v1, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->SUCCESS:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_31} :catch_31

    :catch_31
    :try_start_32
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$recorder$RecorderController$Result:[I

    sget-object v1, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->FAIL:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_32
    .catch Ljava/lang/NoSuchFieldError; {:try_start_32 .. :try_end_32} :catch_32

    :catch_32
    return-void
.end method
