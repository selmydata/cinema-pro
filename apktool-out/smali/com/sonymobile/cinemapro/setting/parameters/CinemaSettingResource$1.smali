.class synthetic Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;
.super Ljava/lang/Object;
.source "CinemaSettingResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RemainingMemoryFormat:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey:[I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 210
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->values()[Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RemainingMemoryFormat:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->CAPACITY:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RemainingMemoryFormat:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->TIME:Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    .line 186
    :catch_1
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->values()[Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey:[I

    :try_start_2
    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->VOLUME:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    const/4 v2, 0x3

    :try_start_4
    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey:[I

    sget-object v4, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->FOCUS:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    const/4 v3, 0x4

    :try_start_5
    sget-object v4, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey:[I

    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ZOOM:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    const/4 v4, 0x5

    :try_start_6
    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey:[I

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    .line 166
    :catch_6
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->values()[Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    move-result-object v5

    array-length v5, v5

    new-array v5, v5, [I

    sput-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey:[I

    :try_start_7
    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->ordinal()I

    move-result v6

    aput v1, v5, v6
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey:[I

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->GRAB:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->ordinal()I

    move-result v6

    aput v0, v5, v6
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey:[I

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->ordinal()I

    move-result v6

    aput v2, v5, v6
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    .line 148
    :catch_9
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->values()[Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    move-result-object v5

    array-length v5, v5

    new-array v5, v5, [I

    sput-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic:[I

    :try_start_a
    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->REAR:Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->ordinal()I

    move-result v6

    aput v1, v5, v6
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic:[I

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->LR:Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->ordinal()I

    move-result v6

    aput v0, v5, v6
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    .line 120
    :catch_b
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->values()[Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object v5

    array-length v5, v5

    new-array v5, v5, [I

    sput-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed:[I

    :try_start_c
    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_100:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->ordinal()I

    move-result v6

    aput v1, v5, v6
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    :try_start_d
    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed:[I

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->ordinal()I

    move-result v6

    aput v0, v5, v6
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    :try_start_e
    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed:[I

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_1000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->ordinal()I

    move-result v6

    aput v2, v5, v6
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    :catch_e
    :try_start_f
    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed:[I

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_1500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->ordinal()I

    move-result v6

    aput v3, v5, v6
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    :catch_f
    :try_start_10
    sget-object v5, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed:[I

    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_2000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    :catch_10
    const/4 v5, 0x6

    :try_start_11
    sget-object v6, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed:[I

    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_2500:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->ordinal()I

    move-result v7

    aput v5, v6, v7
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    :catch_11
    const/4 v6, 0x7

    :try_start_12
    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FocusSpeed:[I

    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->_3000:Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->ordinal()I

    move-result v8

    aput v6, v7, v8
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_12

    .line 102
    :catch_12
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->values()[Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    move-result-object v7

    array-length v7, v7

    new-array v7, v7, [I

    sput-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine:[I

    :try_start_13
    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ON:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ordinal()I

    move-result v8

    aput v1, v7, v8
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_13} :catch_13

    :catch_13
    :try_start_14
    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$GridLine:[I

    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->ordinal()I

    move-result v8

    aput v0, v7, v8
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_14} :catch_14

    .line 78
    :catch_14
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->values()[Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    move-result-object v7

    array-length v7, v7

    new-array v7, v7, [I

    sput-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    :try_start_15
    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_39_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v8

    aput v1, v7, v8
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_15} :catch_15

    :catch_15
    :try_start_16
    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_2_00_1:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v8

    aput v0, v7, v8
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_16} :catch_16

    :catch_16
    :try_start_17
    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_16_9:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v8

    aput v2, v7, v8
    :try_end_17
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_17} :catch_17

    :catch_17
    :try_start_18
    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->_4_3:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v8

    aput v3, v7, v8
    :try_end_18
    .catch Ljava/lang/NoSuchFieldError; {:try_start_18 .. :try_end_18} :catch_18

    :catch_18
    :try_start_19
    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$FrameLine:[I

    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->ordinal()I

    move-result v8

    aput v4, v7, v8
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_19} :catch_19

    .line 42
    :catch_19
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->values()[Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object v7

    array-length v7, v7

    new-array v7, v7, [I

    sput-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    :try_start_1a
    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_0:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v8

    aput v1, v7, v8
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_1a} :catch_1a

    :catch_1a
    :try_start_1b
    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_1:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v8

    aput v0, v7, v8
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1b .. :try_end_1b} :catch_1b

    :catch_1b
    :try_start_1c
    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v8, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_2:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v8

    aput v2, v7, v8
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1c .. :try_end_1c} :catch_1c

    :catch_1c
    :try_start_1d
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v7, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_3:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v7

    aput v3, v2, v7
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1e
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_4:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v3

    aput v4, v2, v3
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1f
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_5:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v3

    aput v5, v2, v3
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_20
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_6:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v3

    aput v6, v2, v3
    :try_end_20
    .catch Ljava/lang/NoSuchFieldError; {:try_start_20 .. :try_end_20} :catch_20

    :catch_20
    :try_start_21
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_7:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v3

    const/16 v4, 0x8

    aput v4, v2, v3
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_21 .. :try_end_21} :catch_21

    :catch_21
    :try_start_22
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_8:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v3

    const/16 v4, 0x9

    aput v4, v2, v3
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_22} :catch_22

    :catch_22
    :try_start_23
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_9:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v3

    const/16 v4, 0xa

    aput v4, v2, v3
    :try_end_23
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_23} :catch_23

    :catch_23
    :try_start_24
    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$AudioLevel:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->LEVEL_10:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->ordinal()I

    move-result v3

    const/16 v4, 0xb

    aput v4, v2, v3
    :try_end_24
    .catch Ljava/lang/NoSuchFieldError; {:try_start_24 .. :try_end_24} :catch_24

    .line 24
    :catch_24
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->values()[Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    :try_start_25
    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->LOWER:Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_25
    .catch Ljava/lang/NoSuchFieldError; {:try_start_25 .. :try_end_25} :catch_25

    :catch_25
    :try_start_26
    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/CinemaSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->UPPER:Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_26
    .catch Ljava/lang/NoSuchFieldError; {:try_start_26 .. :try_end_26} :catch_26

    :catch_26
    return-void
.end method
