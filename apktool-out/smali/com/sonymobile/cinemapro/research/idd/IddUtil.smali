.class public Lcom/sonymobile/cinemapro/research/idd/IddUtil;
.super Ljava/lang/Object;
.source "IddUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/research/idd/IddUtil$JsonStringBuilder;,
        Lcom/sonymobile/cinemapro/research/idd/IddUtil$ValueMap;
    }
.end annotation


# static fields
.field private static final EMPTY_STRING:Ljava/lang/String; = ""

.field private static final IDD_CLASS_NAME:Ljava/lang/String; = "com.sonyericsson.idd.api.Idd"

.field private static final IDD_DUMP_ENABLE:Z = false

.field private static final IDD_LUMINANCE:Ljava/lang/String; = "LUMINANCE"

.field private static final IDD_METHOD_NAME:Ljava/lang/String; = "addEvent"

.field private static final IDD_ON:Ljava/lang/String; = "ON"

.field private static final IDD_TRUE:Ljava/lang/String; = "true"

.field private static final KEY_ABGM_AB:Ljava/lang/String; = "AB"

.field private static final KEY_ABGM_GM:Ljava/lang/String; = "GM"

.field private static final KEY_ACTION:Ljava/lang/String; = "action"

.field private static final KEY_AFKEY:Ljava/lang/String; = "afkey"

.field private static final KEY_CHANGELOCATION:Ljava/lang/String; = "change_location"

.field private static final KEY_DESTINATIONTO_SAVE:Ljava/lang/String; = "destination_to_save"

.field private static final KEY_ENVIRONMENT:Ljava/lang/String; = "environment"

.field private static final KEY_IS_RECORDING:Ljava/lang/String; = "is_recording"

.field private static final KEY_IS_RESUMED:Ljava/lang/String; = "is_resumed"

.field private static final KEY_LABEL:Ljava/lang/String; = "label"

.field private static final KEY_LAUNCHEDBY:Ljava/lang/String; = "launched_by"

.field private static final KEY_MEMORYORRECALL:Ljava/lang/String; = "memory_or_recall"

.field private static final KEY_MODE:Ljava/lang/String; = "mode"

.field private static final KEY_SETTING:Ljava/lang/String; = "setting"

.field private static final KEY_TALKBACK:Ljava/lang/String; = "talkback"

.field private static final KEY_TARGET:Ljava/lang/String; = "target"

.field private static final KEY_TYPE:Ljava/lang/String; = "type"

.field private static final KEY_VALUE_AFTER:Ljava/lang/String; = "after"

.field private static final KEY_VALUE_BEFORE:Ljava/lang/String; = "before"

.field public static final TAG:Ljava/lang/String; = "IddUtil"

.field private static final TYPE_AUTO_POWER_OFF_EVENT:Ljava/lang/String; = "AUTO_POWER_OFF_NOTIFICATION"

.field private static final TYPE_AWB_LOCK_EVENT:Ljava/lang/String; = "AWB_LOCK"

.field private static final TYPE_CALIBRATION_FINISH_EVENT:Ljava/lang/String; = "CALIBRATION_FINISH"

.field private static final TYPE_CHANGE_ABGM_EVENT:Ljava/lang/String; = "CHANGE_ABGM"

.field private static final TYPE_CHANGE_SETTING_EVENT:Ljava/lang/String; = "CHANGE_SETTING_EVENT"

.field private static final TYPE_CREATE_PROJECT_EVENT:Ljava/lang/String; = "CREATE_PROJECT_EVENT"

.field private static final TYPE_FOCUS_CHANGED_EVENT:Ljava/lang/String; = "FOCUS_CHANGED_EVENT"

.field private static final TYPE_GRAB_EVENT:Ljava/lang/String; = "GRAB_EVENT"

.field private static final TYPE_LAUNCH_EVENT:Ljava/lang/String; = "LAUNCH_EVENT"

.field private static final TYPE_MEMORY_EVENT:Ljava/lang/String; = "MEMORY_EVENT"

.field private static final TYPE_RESET_ABGM_EVENT:Ljava/lang/String; = "RESET_ABGM"

.field private static final TYPE_SET_CWB_EVENT:Ljava/lang/String; = "SET_CWB"

.field private static final TYPE_THERMAL_ERROR_EVENT:Ljava/lang/String; = "THERMAL_ERROR"

.field private static final TYPE_VIDEO_EVENT:Ljava/lang/String; = "VIDEO_EVENT"

.field private static final VALUE_MODE:Ljava/lang/String; = "CINEMA"

.field private static mEnableSendIdd:Z = true

.field private static mIsIddSupportAlreadyChecked:Z = false

.field private static mIsIddSupported:Z = false

.field private static mLaunchedBy:Ljava/lang/String; = ""

.field private static mPackageName:Ljava/lang/String; = ""

.field private static mVersionCode:I = 0x0

.field private static mVersionName:Ljava/lang/String; = ""


# direct methods
.method static bridge synthetic -$$Nest$sfgetmLaunchedBy()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static canSendIdd()Z
    .locals 1

    .line 128
    sget-boolean v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mEnableSendIdd:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->checkIddSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static checkIddSupported()Z
    .locals 6

    .line 108
    sget-boolean v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mIsIddSupportAlreadyChecked:Z

    if-eqz v0, :cond_0

    .line 109
    sget-boolean v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mIsIddSupported:Z

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 112
    sput-boolean v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mIsIddSupported:Z

    const/4 v1, 0x1

    .line 114
    :try_start_0
    const-string v2, "com.sonyericsson.idd.api.Idd"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "addEvent"

    new-array v4, v1, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Object;

    aput-object v5, v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 115
    sput-boolean v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mIsIddSupported:Z

    .line 116
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v2, :cond_1

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "Idd.addEvent is supported"

    aput-object v3, v2, v0

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 118
    :catch_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_1

    const-string v0, "Idd.addEvent is not supported"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 120
    :cond_1
    :goto_0
    sput-boolean v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mIsIddSupportAlreadyChecked:Z

    .line 121
    sget-boolean v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mIsIddSupported:Z

    return v0
.end method

.method public static getErrorDialogNumber(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;)I
    .locals 1

    .line 1511
    sget-object v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil$1;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result p0

    aget p0, v0, p0

    packed-switch p0, :pswitch_data_0

    const p0, 0x7fffffff

    return p0

    :pswitch_0
    const/16 p0, 0x270f

    return p0

    :pswitch_1
    const/16 p0, 0x32

    return p0

    :pswitch_2
    const/16 p0, 0x31

    return p0

    :pswitch_3
    const/16 p0, 0x2f

    return p0

    :pswitch_4
    const/16 p0, 0x2d

    return p0

    :pswitch_5
    const/16 p0, 0x2a

    return p0

    :pswitch_6
    const/16 p0, 0x29

    return p0

    :pswitch_7
    const/16 p0, 0x28

    return p0

    :pswitch_8
    const/16 p0, 0x27

    return p0

    :pswitch_9
    const/16 p0, 0x26

    return p0

    :pswitch_a
    const/16 p0, 0x25

    return p0

    :pswitch_b
    const/16 p0, 0x23

    return p0

    :pswitch_c
    const/16 p0, 0x22

    return p0

    :pswitch_d
    const/16 p0, 0x18

    return p0

    :pswitch_e
    const/16 p0, 0x17

    return p0

    :pswitch_f
    const/16 p0, 0x16

    return p0

    :pswitch_10
    const/16 p0, 0x15

    return p0

    :pswitch_11
    const/16 p0, 0x14

    return p0

    :pswitch_12
    const/16 p0, 0x13

    return p0

    :pswitch_13
    const/16 p0, 0x12

    return p0

    :pswitch_14
    const/16 p0, 0x11

    return p0

    :pswitch_15
    const/16 p0, 0xf

    return p0

    :pswitch_16
    const/16 p0, 0xd

    return p0

    :pswitch_17
    const/16 p0, 0xc

    return p0

    :pswitch_18
    const/16 p0, 0xa

    return p0

    :pswitch_19
    const/16 p0, 0x9

    return p0

    :pswitch_1a
    const/16 p0, 0x8

    return p0

    :pswitch_1b
    const/4 p0, 0x7

    return p0

    :pswitch_1c
    const/4 p0, 0x6

    return p0

    :pswitch_1d
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_1f
    const/4 p0, 0x3

    return p0

    :pswitch_20
    const/4 p0, 0x2

    return p0

    :pswitch_21
    const/4 p0, 0x1

    return p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getProbeAfkey(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;
    .locals 6

    .line 1588
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "CENTER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_1
    const-string v0, "VOL_MINUS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v3

    goto :goto_1

    :sswitch_2
    const-string v0, "POS_B"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v5

    goto :goto_1

    :sswitch_3
    const-string v0, "POS_A"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_4
    const-string v0, "DOWN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_5
    const-string v0, "UP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_6
    const-string v0, "VOL_PLUS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v4

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_6

    if-eq p0, v5, :cond_5

    if-eq p0, v4, :cond_4

    if-eq p0, v3, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    .line 1603
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->CENTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 1600
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->DOWN:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 1598
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->UP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 1596
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->VOL_MINUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 1594
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->VOL_PLUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 1592
    :cond_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->POS_B:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    .line 1590
    :cond_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;->POS_A:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x403e165a -> :sswitch_6
        0xa9b -> :sswitch_5
        0x201ca2 -> :sswitch_4
        0x48c84f6 -> :sswitch_3
        0x48c84f7 -> :sswitch_2
        0x384f8dc4 -> :sswitch_1
        0x7645c055 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getProbeAudioLevel(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;
    .locals 2

    .line 1095
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x5067a326

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    const-string v0, "LEVEL_9"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x8

    goto/16 :goto_1

    :pswitch_1
    const-string v0, "LEVEL_8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x7

    goto :goto_1

    :pswitch_2
    const-string v0, "LEVEL_7"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x6

    goto :goto_1

    :pswitch_3
    const-string v0, "LEVEL_6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x5

    goto :goto_1

    :pswitch_4
    const-string v0, "LEVEL_5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xa

    goto :goto_1

    :pswitch_5
    const-string v0, "LEVEL_4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x4

    goto :goto_1

    :pswitch_6
    const-string v0, "LEVEL_3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    goto :goto_1

    :pswitch_7
    const-string v0, "LEVEL_2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto :goto_1

    :pswitch_8
    const-string v0, "LEVEL_1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :pswitch_9
    const-string v0, "LEVEL_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    const-string v0, "LEVEL_10"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x9

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_1

    .line 1118
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_5:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1115
    :pswitch_a
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_10:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1113
    :pswitch_b
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_9:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1111
    :pswitch_c
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_8:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1109
    :pswitch_d
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_7:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1107
    :pswitch_e
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_6:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1105
    :pswitch_f
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_4:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1103
    :pswitch_10
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1101
    :pswitch_11
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1099
    :pswitch_12
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    .line 1097
    :pswitch_13
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;->LEVEL_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x2ef46615
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch
.end method

.method private static getProbeCameraKey(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;
    .locals 3

    .line 1360
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x1eaf722f

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    const v1, 0x1314f

    if-eq v0, v1, :cond_1

    const v1, 0x21824c

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "GRAB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    move p0, v2

    goto :goto_1

    :cond_1
    const-string v0, "OFF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    const-string v0, "RECORDING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x2

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_5

    if-eq p0, v2, :cond_4

    .line 1367
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;->CAMERAKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    return-object p0

    .line 1364
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;->CAMERAKEY_GRAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    return-object p0

    .line 1362
    :cond_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;->CAMERAKEY_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    return-object p0
.end method

.method private static getProbeCaptureTrigger(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;
    .locals 3

    .line 1498
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x5af111db

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    const v1, -0x3f8cf066

    if-eq v0, v1, :cond_1

    const v1, 0x769b556d

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "SW_BUTTON"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x2

    goto :goto_1

    :cond_1
    const-string v0, "VOLUME_KEY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    move p0, v2

    goto :goto_1

    :cond_2
    const-string v0, "CAMERA_KEY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_5

    if-eq p0, v2, :cond_4

    .line 1505
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->SW_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-object p0

    .line 1502
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-object p0

    .line 1500
    :cond_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;->CAMERA_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    return-object p0
.end method

.method private static getProbeChangeAbGmTarget(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
    .locals 1

    .line 913
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "CUSTOM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "CLOUDY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_2
    const-string v0, "INCANDESCENT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_3
    const-string v0, "SHADE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_4
    const-string v0, "AUTO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x9

    goto :goto_1

    :sswitch_5
    const-string v0, "FLUORESCENT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_6
    const-string v0, "DAYLIGHT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_7
    const-string v0, "TEMP_3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto :goto_1

    :sswitch_8
    const-string v0, "TEMP_2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x7

    goto :goto_1

    :sswitch_9
    const-string v0, "TEMP_1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 934
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->WHITEBALANCE_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 931
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 929
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 927
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 925
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->SHADE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 923
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 921
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 919
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->FLUORESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 917
    :pswitch_7
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->INCANDESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 915
    :pswitch_8
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CUSTOM:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6cb85d7a -> :sswitch_9
        -0x6cb85d79 -> :sswitch_8
        -0x6cb85d78 -> :sswitch_7
        -0x5d8a7d06 -> :sswitch_6
        -0xe4557b8 -> :sswitch_5
        0x1ed5af -> :sswitch_4
        0x4b3560d -> :sswitch_3
        0x522255cf -> :sswitch_2
        0x76a8dce4 -> :sswitch_1
        0x77297f71 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getProbeChangeLocation(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;
    .locals 6

    .line 815
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "PREVIEW_TAB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_1
    const-string v0, "PREVIEW_FOOTER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_2
    const-string v0, "MENU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_3
    const-string v0, "ZOOM_SLIDER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v5

    goto :goto_1

    :sswitch_4
    const-string v0, "VOLUME_KEY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_5
    const-string v0, "AUTO_BUTTON"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v3

    goto :goto_1

    :sswitch_6
    const-string v0, "T_W_BUTTON"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v4

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_6

    if-eq p0, v5, :cond_5

    if-eq p0, v4, :cond_4

    if-eq p0, v3, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    .line 830
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->MENU:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 827
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->PREVIEW_TAB:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 825
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->PREVIEW_FOOTER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 823
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->AUTO_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 821
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->T_W_BUTTON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 819
    :cond_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->ZOOM_SLIDER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    .line 817
    :cond_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;->VOLUME_KEY:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6e16585b -> :sswitch_6
        -0x49b5b03e -> :sswitch_5
        -0x3f8cf066 -> :sswitch_4
        -0x11b31533 -> :sswitch_3
        0x240d5f -> :sswitch_2
        0x1d47ca12 -> :sswitch_1
        0x3370ce5e -> :sswitch_0
    .end sparse-switch
.end method

.method private static getProbeChangeSettingAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;
    .locals 2

    .line 804
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x14042

    if-eq v0, v1, :cond_1

    const v1, 0x760d227a

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "CANCEL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 806
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    return-object p0

    .line 804
    :cond_1
    const-string v0, "SET"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 809
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;->SET:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    return-object p0
.end method

.method private static getProbeCreateProjectAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;
    .locals 3

    .line 836
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x23bce6

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    const v1, 0x760d227a

    if-eq v0, v1, :cond_1

    const v1, 0x76f894fc

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "CREATE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x2

    goto :goto_1

    :cond_1
    const-string v0, "CANCEL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    const-string v0, "LOAD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    move p0, v2

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_5

    if-eq p0, v2, :cond_4

    .line 843
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->CREATE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    return-object p0

    .line 840
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->LOAD:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    return-object p0

    .line 838
    :cond_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;->CANCEL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    return-object p0
.end method

.method private static getProbeDestinationToSave(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;
    .locals 2

    .line 849
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x44c180fc

    if-eq v0, v1, :cond_1

    const v1, 0x50a5b6bd

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "INTERNAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_0

    :cond_1
    const-string v0, "EXTERNAL_CARD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 851
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;->SDCARD:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    return-object p0

    .line 854
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;->EMMC:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    return-object p0
.end method

.method private static getProbeEnvironment(Ljava/util/Map;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;"
        }
    .end annotation

    .line 1423
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object v0

    .line 1424
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 1425
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1426
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1427
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v3, "pull_focus"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto/16 :goto_2

    :sswitch_1
    const-string v3, "is_favorite"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    goto/16 :goto_2

    :sswitch_2
    const-string v3, "zoom"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x9

    goto :goto_2

    :sswitch_3
    const-string v3, "is_dialog_shown"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x7

    goto :goto_2

    :sswitch_4
    const-string v3, "zoom_times"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xa

    goto :goto_2

    :sswitch_5
    const-string v3, "frame_statistics.histogram"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_2

    :sswitch_6
    const-string v3, "frame_statistics.long_frames"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto :goto_2

    :sswitch_7
    const-string v3, "rec_time"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x5

    goto :goto_2

    :sswitch_8
    const-string v3, "capture_trigger"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x8

    goto :goto_2

    :sswitch_9
    const-string v3, "stop_factor"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x6

    goto :goto_2

    :sswitch_a
    const-string v3, "awb_lock"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    move v2, v5

    goto :goto_2

    :cond_0
    :goto_1
    const/4 v2, -0x1

    :goto_2
    const-string v3, "true"

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_0

    .line 1471
    :pswitch_0
    :try_start_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setZoomTimes(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1468
    :pswitch_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setZoom(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1465
    :pswitch_2
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeCaptureTrigger(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setCaptureTrigger(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$CaptureTrigger;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1457
    :pswitch_3
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 1458
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1459
    invoke-virtual {v0, v4}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setIsDialogShown(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1461
    :cond_1
    invoke-virtual {v0, v5}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setIsDialogShown(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1454
    :pswitch_4
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeStopFactor(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setStopFactor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1451
    :pswitch_5
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setRecTime(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1448
    :pswitch_6
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setPullFocus(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1440
    :pswitch_7
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 1441
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1442
    invoke-virtual {v0, v4}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setIsFavorite(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1444
    :cond_2
    invoke-virtual {v0, v5}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setIsFavorite(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1437
    :pswitch_8
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setLongFrames(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1434
    :pswitch_9
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setHistogram(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1429
    :pswitch_a
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ON"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1430
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_3

    .line 1431
    :cond_3
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1429
    :goto_3
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->setAwbLock(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    goto/16 :goto_0

    .line 1477
    :cond_4
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1479
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getProbeEnvironment() found exception: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1480
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 1479
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 1481
    :cond_5
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x60000962 -> :sswitch_a
        -0x5ac8b7d4 -> :sswitch_9
        -0x33ade241 -> :sswitch_8
        -0x3083d2e4 -> :sswitch_7
        -0x1cb79170 -> :sswitch_6
        -0x146d4215 -> :sswitch_5
        -0x11f9dc26 -> :sswitch_4
        0xa604f -> :sswitch_3
        0x3923d3 -> :sswitch_2
        0x12d21d11 -> :sswitch_1
        0x6f75de5e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getProbeFps(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;
    .locals 4

    .line 1139
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "FPS_60"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_1
    const-string v0, "FPS_30"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v3

    goto :goto_1

    :sswitch_2
    const-string v0, "FPS_25"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_3
    const-string v0, "FPS_24"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_4
    const-string v0, "FPS_119_88"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_4

    if-eq p0, v3, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    .line 1150
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->FPS_24:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    return-object p0

    .line 1147
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->FPS_120:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    return-object p0

    .line 1145
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->FPS_60:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    return-object p0

    .line 1143
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->FPS_30:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    return-object p0

    .line 1141
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;->FPS_25:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x38ab8ce4 -> :sswitch_4
        0x7c01b978 -> :sswitch_3
        0x7c01b979 -> :sswitch_2
        0x7c01b993 -> :sswitch_1
        0x7c01b9f0 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getProbeFrameLine(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;
    .locals 4

    .line 1123
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "_16_9"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_1
    const-string v0, "_4_3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_2
    const-string v0, "OFF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_3
    const-string v0, "_2_39_1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_4
    const-string v0, "_2_00_1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_4

    if-eq p0, v3, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    .line 1134
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_16_9:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0

    .line 1131
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->FRAMELINE_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0

    .line 1129
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_4_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0

    .line 1127
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_00_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0

    .line 1125
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;->_2_39_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3ec6942 -> :sswitch_4
        -0x3eaea5c -> :sswitch_3
        0x1314f -> :sswitch_2
        0x2bfe29 -> :sswitch_1
        0x551d57e -> :sswitch_0
    .end sparse-switch
.end method

.method private static getProbeHdrQuality(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;
    .locals 2

    .line 1384
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x9df

    if-eq v0, v1, :cond_1

    const v1, 0x1314f

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "OFF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_0

    :cond_1
    const-string v0, "ON"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1386
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;->HIGH:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    return-object p0

    .line 1389
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;->STANDARD:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    return-object p0
.end method

.method private static getProbeIris(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;
    .locals 2

    .line 882
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x4066032

    if-eq v0, v1, :cond_2

    const v1, 0x40663ea

    if-eq v0, v1, :cond_1

    const v1, 0x4066b6c

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_0

    :pswitch_0
    const-string v0, "F_2_8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x5

    goto/16 :goto_1

    :pswitch_1
    const-string v0, "F_2_7"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 p0, 0xa

    goto/16 :goto_1

    :pswitch_2
    const-string v0, "F_2_6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 p0, 0x9

    goto :goto_1

    :pswitch_3
    const-string v0, "F_2_5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 p0, 0x8

    goto :goto_1

    :pswitch_4
    const-string v0, "F_2_4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x4

    goto :goto_1

    :pswitch_5
    const-string v0, "F_2_3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x3

    goto :goto_1

    :pswitch_6
    const-string v0, "F_2_2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x2

    goto :goto_1

    :pswitch_7
    const-string v0, "F_1_7"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x1

    goto :goto_1

    :pswitch_8
    const-string v0, "F_1_6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    const-string v0, "F_4_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x6

    goto :goto_1

    :cond_1
    const-string v0, "F_2_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/16 p0, 0xb

    goto :goto_1

    :cond_2
    const-string v0, "F_1_9"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x7

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_2

    .line 907
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_2_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 904
    :pswitch_9
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_2_7:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 902
    :pswitch_a
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_2_6:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 900
    :pswitch_b
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_2_5:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 898
    :pswitch_c
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_1_9:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 896
    :pswitch_d
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_4_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 894
    :pswitch_e
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_2_8:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 892
    :pswitch_f
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_2_4:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 890
    :pswitch_10
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_2_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 888
    :pswitch_11
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_2_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 886
    :pswitch_12
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_1_7:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    .line 884
    :pswitch_13
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;->F_1_6:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x406602f
        :pswitch_8
        :pswitch_7
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x40663ec
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
    .end packed-switch
.end method

.method private static getProbeIso(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;
    .locals 1

    .line 1155
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "ISO_AUTO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "ISO_3200"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x15

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "ISO_2500"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x14

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "ISO_2000"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x13

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "ISO_1600"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x12

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "ISO_1250"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x11

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "ISO_1000"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x10

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "ISO_800"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xf

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "ISO_640"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xe

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "ISO_500"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xd

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "ISO_400"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xc

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "ISO_320"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xb

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "ISO_250"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xa

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "ISO_200"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x9

    goto :goto_1

    :sswitch_e
    const-string v0, "ISO_160"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto :goto_1

    :sswitch_f
    const-string v0, "ISO_125"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x7

    goto :goto_1

    :sswitch_10
    const-string v0, "ISO_100"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_11
    const-string v0, "ISO_80"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_12
    const-string v0, "ISO_64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_13
    const-string v0, "ISO_50"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_14
    const-string v0, "ISO_40"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_15
    const-string v0, "ISO_32"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_16
    const-string v0, "ISO_25"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x16

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 1202
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_25:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1199
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_3200:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1197
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_2500:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1195
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_2000:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1193
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_1600:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1191
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_1250:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1189
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_1000:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1187
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_800:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1185
    :pswitch_7
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_640:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1183
    :pswitch_8
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_500:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1181
    :pswitch_9
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_400:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1179
    :pswitch_a
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_320:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1177
    :pswitch_b
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_250:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1175
    :pswitch_c
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_200:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1173
    :pswitch_d
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_160:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1171
    :pswitch_e
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_125:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1169
    :pswitch_f
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_100:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1167
    :pswitch_10
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_80:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1165
    :pswitch_11
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_64:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1163
    :pswitch_12
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_50:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1161
    :pswitch_13
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_40:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1159
    :pswitch_14
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_32:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    .line 1157
    :pswitch_15
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;->ISO_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x7eb747a3 -> :sswitch_16
        -0x7eb74787 -> :sswitch_15
        -0x7eb7476a -> :sswitch_14
        -0x7eb7474b -> :sswitch_13
        -0x7eb74728 -> :sswitch_12
        -0x7eb746ee -> :sswitch_11
        -0x5831b0e9 -> :sswitch_10
        -0x5831b0a6 -> :sswitch_f
        -0x5831b02f -> :sswitch_e
        -0x5831ad28 -> :sswitch_d
        -0x5831ac8d -> :sswitch_c
        -0x5831a929 -> :sswitch_b
        -0x5831a5a6 -> :sswitch_a
        -0x5831a1e5 -> :sswitch_9
        -0x58319da8 -> :sswitch_8
        -0x583196a2 -> :sswitch_7
        0x51fb93f9 -> :sswitch_6
        0x51fb9c16 -> :sswitch_5
        0x51fbaa7f -> :sswitch_4
        0x51fc0858 -> :sswitch_3
        0x51fc1b1d -> :sswitch_2
        0x51fc8439 -> :sswitch_1
        0x52036949 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;
    .locals 2

    .line 757
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IDD: getProbeLaunchBy launchBy = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 758
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x21ecdf

    if-eq v0, v1, :cond_1

    const v1, 0x44687954

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "CINEMA_ARCHIVE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 760
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->CINEMA_ARCHIVE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-object p0

    .line 758
    :cond_1
    const-string v0, "HOME"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 763
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;->HOME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    return-object p0
.end method

.method private static getProbeLens(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;
    .locals 3

    .line 1207
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "LENS_4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :pswitch_1
    const-string v0, "LENS_3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :pswitch_2
    const-string v0, "LENS_2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :pswitch_3
    const-string v0, "LENS_1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    .line 1216
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 1213
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_TELE_PERI:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 1211
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_ULTRA_WIDE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    .line 1209
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;->LENS_TELE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch -0x7a5ea2d0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getProbeLook(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;
    .locals 2

    .line 1221
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x1314f

    if-eq v0, v1, :cond_0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v0, "LOOK_08"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x7

    goto :goto_1

    :pswitch_1
    const-string v0, "LOOK_07"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x6

    goto :goto_1

    :pswitch_2
    const-string v0, "LOOK_06"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x5

    goto :goto_1

    :pswitch_3
    const-string v0, "LOOK_05"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x4

    goto :goto_1

    :pswitch_4
    const-string v0, "LOOK_04"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    goto :goto_1

    :pswitch_5
    const-string v0, "LOOK_03"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto :goto_1

    :pswitch_6
    const-string v0, "LOOK_02"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :pswitch_7
    const-string v0, "LOOK_01"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    const-string v0, "OFF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x8

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_1

    .line 1240
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0

    .line 1237
    :pswitch_8
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_08:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0

    .line 1235
    :pswitch_9
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_07:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0

    .line 1233
    :pswitch_a
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_06:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0

    .line 1231
    :pswitch_b
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_05:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0

    .line 1229
    :pswitch_c
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_04:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0

    .line 1227
    :pswitch_d
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_03:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0

    .line 1225
    :pswitch_e
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_02:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0

    .line 1223
    :pswitch_f
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;->LOOK_01:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x3fa533a1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method

.method private static getProbeMic(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;
    .locals 3

    .line 870
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x3de0ac35

    const/4 v2, 0x1

    if-eq v0, v1, :cond_2

    const/16 v1, 0x986

    if-eq v0, v1, :cond_1

    const v1, 0x2651a4

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "REAR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    move p0, v2

    goto :goto_1

    :cond_1
    const-string v0, "LR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x2

    goto :goto_1

    :cond_2
    const-string v0, "EXTERNAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_5

    if-eq p0, v2, :cond_4

    .line 877
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL_LR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object p0

    .line 874
    :cond_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->INTERNAL_REAR:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object p0

    .line 872
    :cond_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;->EXTERNAL:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    return-object p0
.end method

.method private static getProbePeakingColor(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;
    .locals 3

    .line 1395
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "WHITE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "BLUE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_2
    const-string v0, "RED"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_3
    const-string v0, "YELLOW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    .line 1405
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->BLUE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0

    .line 1401
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->YELLOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0

    .line 1399
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->RED:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0

    .line 1397
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;->WHITE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6430a78c -> :sswitch_3
        0x13c71 -> :sswitch_2
        0x1f285a -> :sswitch_1
        0x4ebd409 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getProbeRecordButtonPosition(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;
    .locals 2

    .line 1373
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x45432e1

    if-eq v0, v1, :cond_1

    const v1, 0x4d36082

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "UPPER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1375
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->UPPER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    return-object p0

    .line 1373
    :cond_1
    const-string v0, "LOWER"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 1378
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;->LOWER:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    return-object p0
.end method

.method private static getProbeRemainingMemory(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;
    .locals 2

    .line 860
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x274acd

    if-eq v0, v1, :cond_1

    const v1, 0x2a9b04ba

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "CAPACITY"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 862
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;->FILE_SIZE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    return-object p0

    .line 860
    :cond_1
    const-string v0, "TIME"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 865
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;->REMAIN_TIME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    return-object p0
.end method

.method private static getProbeSetting(Ljava/util/Map;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;"
        }
    .end annotation

    .line 941
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object v0

    .line 942
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 943
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    .line 944
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 945
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v3, "focus_range"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    goto/16 :goto_2

    :sswitch_1
    const-string v3, "horizontal_level_meter"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x6

    goto/16 :goto_2

    :sswitch_2
    const-string v3, "wind_noise_reduction"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xf

    goto/16 :goto_2

    :sswitch_3
    const-string v3, "histogram"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1f

    goto/16 :goto_2

    :sswitch_4
    const-string v3, "shutter_speed"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xc

    goto/16 :goto_2

    :sswitch_5
    const-string v3, "video_mfhdr"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x17

    goto/16 :goto_2

    :sswitch_6
    const-string v3, "grid_line"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x5

    goto/16 :goto_2

    :sswitch_7
    const-string v3, "peaking_color"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1d

    goto/16 :goto_2

    :sswitch_8
    const-string v3, "record_button_position"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x12

    goto/16 :goto_2

    :sswitch_9
    const-string v3, "wb_mode"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x18

    goto/16 :goto_2

    :sswitch_a
    const-string v3, "audio_level"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto/16 :goto_2

    :sswitch_b
    const-string v3, "destination_to_save"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x13

    goto/16 :goto_2

    :sswitch_c
    const-string v3, "temperature"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x19

    goto/16 :goto_2

    :sswitch_d
    const-string v3, "video_stabilizer"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xd

    goto/16 :goto_2

    :sswitch_e
    const-string v3, "look"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x9

    goto/16 :goto_2

    :sswitch_f
    const-string v3, "lens"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x8

    goto/16 :goto_2

    :sswitch_10
    const-string v3, "iris"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x16

    goto/16 :goto_2

    :sswitch_11
    const-string v3, "disp"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x20

    goto/16 :goto_2

    :sswitch_12
    const-string v3, "mic"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x15

    goto/16 :goto_2

    :sswitch_13
    const-string v3, "iso"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x7

    goto/16 :goto_2

    :sswitch_14
    const-string v3, "fps"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto/16 :goto_2

    :sswitch_15
    const-string v3, "frame_line"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto/16 :goto_2

    :sswitch_16
    const-string v3, "focus_marker"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto/16 :goto_2

    :sswitch_17
    const-string v3, "talkback"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1e

    goto/16 :goto_2

    :sswitch_18
    const-string v3, "peaking"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1c

    goto :goto_2

    :sswitch_19
    const-string v3, "metered_manual"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xa

    goto :goto_2

    :sswitch_1a
    const-string v3, "white_balance"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xe

    goto :goto_2

    :sswitch_1b
    const-string v3, "white_balance_gm"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1b

    goto :goto_2

    :sswitch_1c
    const-string v3, "white_balance_ab"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x1a

    goto :goto_2

    :sswitch_1d
    const-string v3, "remaining_memory"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x14

    goto :goto_2

    :sswitch_1e
    const-string v3, "volume_key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x10

    goto :goto_2

    :sswitch_1f
    const-string v3, "video_size"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xb

    goto :goto_2

    :sswitch_20
    const-string v3, "camera_key"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const/16 v2, 0x11

    goto :goto_2

    :cond_0
    :goto_1
    const/4 v2, -0x1

    :goto_2
    const-string v3, "ON"

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_0

    .line 1077
    :pswitch_0
    :try_start_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1078
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_3

    .line 1079
    :cond_1
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1077
    :goto_3
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setDisp(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1071
    :pswitch_1
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LUMINANCE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1072
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_4

    .line 1073
    :cond_2
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1071
    :goto_4
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setHistogram(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1065
    :pswitch_2
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1066
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_5

    .line 1067
    :cond_3
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1065
    :goto_5
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setTalkback(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1061
    :pswitch_3
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbePeakingColor(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setPeakingColor(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$PeakingColor;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1055
    :pswitch_4
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1056
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_6

    .line 1057
    :cond_4
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 1055
    :goto_6
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setPeaking(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1051
    :pswitch_5
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalanceGm(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1047
    :pswitch_6
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalanceAb(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1043
    :pswitch_7
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setTemperature(I)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1039
    :pswitch_8
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeWhiteBalanceMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalanceMode(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1035
    :pswitch_9
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeHdrQuality(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setHdrQuality(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$HdrQuality;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1031
    :pswitch_a
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeIris(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setIris(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iris;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1027
    :pswitch_b
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeMic(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setMic(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Mic;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1023
    :pswitch_c
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeRemainingMemory(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setRemainingMemory(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RemainingMemory;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1019
    :pswitch_d
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeDestinationToSave(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1015
    :pswitch_e
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeRecordButtonPosition(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;

    move-result-object v1

    .line 1014
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setRecordButtonPosition(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$RecordButtonPosition;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1010
    :pswitch_f
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeCameraKey(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setCameraKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$CameraKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1006
    :pswitch_10
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeVolumeKey(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setVolumeKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1002
    :pswitch_11
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWindNoiseReduction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 999
    :pswitch_12
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeWhiteBalance(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setWhiteBalance(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 994
    :pswitch_13
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 995
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_7

    .line 996
    :cond_5
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 994
    :goto_7
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setVideoStabilizer(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 991
    :pswitch_14
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeShutterSpeed(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setShutterSpeed(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 988
    :pswitch_15
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeVideoSize(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setVideoSize(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 983
    :pswitch_16
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 984
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_8

    .line 985
    :cond_6
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 983
    :goto_8
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setMeteredManual(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 980
    :pswitch_17
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLook(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setLook(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Look;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 977
    :pswitch_18
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLens(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setLens(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Lens;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 974
    :pswitch_19
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeIso(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setIso(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Iso;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 969
    :pswitch_1a
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 970
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_9

    .line 971
    :cond_7
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 969
    :goto_9
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setHorizontalLevelMeter(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 964
    :pswitch_1b
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 965
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_a

    .line 966
    :cond_8
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 964
    :goto_a
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setGridLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 961
    :pswitch_1c
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeFps(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFps(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Fps;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 958
    :pswitch_1d
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFocusRange(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 953
    :pswitch_1e
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 954
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_b

    .line 955
    :cond_9
    sget-object v1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 953
    :goto_b
    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFocusMarker(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 950
    :pswitch_1f
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeFrameLine(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setFrameLine(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$FrameLine;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 947
    :pswitch_20
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeAudioLevel(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->setAudioLevel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$AudioLevel;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    goto/16 :goto_0

    .line 1086
    :cond_a
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1088
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getProbeSetting() found exception: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1089
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 1088
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 1090
    :cond_b
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x77e989bb -> :sswitch_20
        -0x606ee6bb -> :sswitch_1f
        -0x5c856846 -> :sswitch_1e
        -0x57f17496 -> :sswitch_1d
        -0x512535c6 -> :sswitch_1c
        -0x51253501 -> :sswitch_1b
        -0x4680573a -> :sswitch_1a
        -0x43818a03 -> :sswitch_19
        -0x2963795d -> :sswitch_18
        -0x245dfc6d -> :sswitch_17
        -0x193d667f -> :sswitch_16
        -0x1023647a -> :sswitch_15
        0x18ce9 -> :sswitch_14
        0x19885 -> :sswitch_13
        0x1a647 -> :sswitch_12
        0x2f0da2 -> :sswitch_11
        0x317413 -> :sswitch_10
        0x32a0fe -> :sswitch_f
        0x32c69f -> :sswitch_e
        0x1395847 -> :sswitch_d
        0x132cc574 -> :sswitch_c
        0x15bd3d90 -> :sswitch_b
        0x2e60e1db -> :sswitch_a
        0x43ae6a97 -> :sswitch_9
        0x49b89ba8 -> :sswitch_8
        0x4afb52c7 -> :sswitch_7
        0x4c4ef94d -> :sswitch_6
        0x523be1f9 -> :sswitch_5
        0x64d8d575 -> :sswitch_4
        0x66d40164 -> :sswitch_3
        0x68503157 -> :sswitch_2
        0x7660cb73 -> :sswitch_1
        0x7b54ef16 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getProbeShutterSpeed(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;
    .locals 1

    .line 1255
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "D360_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "D300_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "D225_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "D180_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x1b

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "D172_8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "D150_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "D144_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "D112_5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x7

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "D90_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "D72_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x9

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "D56_3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xa

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "D45_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xb

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "D36_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xc

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "D28_1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xd

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "D22_5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xe

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "D18_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0xf

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "D14_1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x10

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "D11_2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x11

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "D9_0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x12

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "D7_2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x13

    goto :goto_1

    :sswitch_14
    const-string v0, "D5_6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x14

    goto :goto_1

    :sswitch_15
    const-string v0, "D4_5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x15

    goto :goto_1

    :sswitch_16
    const-string v0, "D3_6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x16

    goto :goto_1

    :sswitch_17
    const-string v0, "D2_8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x17

    goto :goto_1

    :sswitch_18
    const-string v0, "D2_3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x18

    goto :goto_1

    :sswitch_19
    const-string v0, "D1_8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x19

    goto :goto_1

    :sswitch_1a
    const-string v0, "D1_4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x1a

    goto :goto_1

    :sswitch_1b
    const-string v0, "AUTO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 1312
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D180_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1309
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D1_4:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1307
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D1_8:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1305
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D2_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1303
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D2_8:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1301
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D3_6:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1299
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D4_5:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1297
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D5_6:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1295
    :pswitch_7
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D7_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1293
    :pswitch_8
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D9_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1291
    :pswitch_9
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D11_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1289
    :pswitch_a
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D14_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1287
    :pswitch_b
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D18_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1285
    :pswitch_c
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D22_5:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1283
    :pswitch_d
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D28_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1281
    :pswitch_e
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D36_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1279
    :pswitch_f
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D45_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1277
    :pswitch_10
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D56_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1275
    :pswitch_11
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D72_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1273
    :pswitch_12
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D90_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1271
    :pswitch_13
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D112_5:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1269
    :pswitch_14
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D144_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1267
    :pswitch_15
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D150_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1265
    :pswitch_16
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D172_8:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1263
    :pswitch_17
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D225_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1261
    :pswitch_18
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D300_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1259
    :pswitch_19
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->D360_0:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    .line 1257
    :pswitch_1a
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;->SHUTTERSPEED_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$ShutterSpeed;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x1ed5af -> :sswitch_1b
        0x1face2 -> :sswitch_1a
        0x1face6 -> :sswitch_19
        0x1fb0a2 -> :sswitch_18
        0x1fb0a7 -> :sswitch_17
        0x1fb466 -> :sswitch_16
        0x1fb826 -> :sswitch_15
        0x1fbbe8 -> :sswitch_14
        0x1fc366 -> :sswitch_13
        0x1fcae6 -> :sswitch_12
        0x3d54817 -> :sswitch_11
        0x3d55359 -> :sswitch_10
        0x3d5625c -> :sswitch_f
        0x3d5c03a -> :sswitch_e
        0x3d5d6bc -> :sswitch_d
        0x3d64398 -> :sswitch_c
        0x3d6b436 -> :sswitch_b
        0x3d72c59 -> :sswitch_a
        0x3d80610 -> :sswitch_9
        0x3d8e74c -> :sswitch_8
        0x76d31784 -> :sswitch_7
        0x76d47c1e -> :sswitch_6
        0x76d4e179 -> :sswitch_5
        0x76d5d1c1 -> :sswitch_4
        0x76d63e96 -> :sswitch_3
        0x76e1aea2 -> :sswitch_2
        0x76eecaa0 -> :sswitch_1
        0x76f184da -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getProbeStopFactor(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;
    .locals 2

    .line 1487
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x43e8840a

    if-eq v0, v1, :cond_1

    const v1, -0xf6ad836

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "THERMAL_STOP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1489
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->THERMAL_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    return-object p0

    .line 1487
    :cond_1
    const-string v0, "USER_STOP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 1492
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;->USER_STOP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment$StopOperation;

    return-object p0
.end method

.method private static getProbeThermalErrorAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;
    .locals 2

    .line 769
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "HEATED_OVER_COOLING_LOW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_1
    const-string v0, "FAIL_TO_START"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_2
    const-string v0, "HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_3
    const-string v0, "FORCE_QUIT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_4
    const-string v0, "HEATED_OVER_COOLING_LOW_ON_STARTUP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_5
    const-string v0, "HEATED_OVER_COOLING_ULTRA_LOW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 786
    const-string p0, "IDD: getProbeThermalErrorAction return  default"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 787
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FORCE_QUIT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 778
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 771
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FAIL_TO_START:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 780
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 773
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->FORCE_QUIT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 775
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_LOW_ON_STARTUP:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    .line 783
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;->HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x6a7c3fe0 -> :sswitch_5
        -0x35bd9ed7 -> :sswitch_4
        0x26b44743 -> :sswitch_3
        0x3381717c -> :sswitch_2
        0x3c1cb57f -> :sswitch_1
        0x675bda93 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getProbeThermalErrorLabel(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;
    .locals 2

    .line 793
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x49202553

    if-eq v0, v1, :cond_1

    const v1, 0x4e47ffaa    # 8.388553E8f

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "DURING_PREVIEW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_0

    :cond_1
    const-string v0, "DURING_RECORDING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 795
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;->DURING_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    return-object p0

    .line 798
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;->DURING_PREVIEW:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    return-object p0
.end method

.method private static getProbeVideoSize(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;
    .locals 2

    .line 1245
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x3591226a    # -3913573.5f

    if-eq v0, v1, :cond_1

    const v1, 0x235fc4

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "_3840_1644"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    goto :goto_0

    :cond_1
    const-string v0, "_2520_1080"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1247
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;->_2520_1080:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    return-object p0

    .line 1250
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;->_3840_1644:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VideoSize;

    return-object p0
.end method

.method private static getProbeVolumeKey(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;
    .locals 3

    .line 1345
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "FOCUS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_1
    const-string v0, "OFF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_2
    const-string v0, "RECORDING"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_3
    const-string v0, "VOLUME"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    if-eqz p0, :cond_3

    if-eq p0, v2, :cond_2

    if-eq p0, v1, :cond_1

    .line 1354
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0

    .line 1351
    :cond_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_FOCUS:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0

    .line 1349
    :cond_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_VOLUME:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0

    .line 1347
    :cond_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;->VOLUMEKEY_RECORDING:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$VolumeKey;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x68c224e6 -> :sswitch_3
        -0x1eaf722f -> :sswitch_2
        0x1314f -> :sswitch_1
        0x3ff5cb8 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getProbeWhiteBalance(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;
    .locals 1

    .line 1318
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "CUSTOM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "INCANDESCENT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_2
    const-string v0, "SHADE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_3
    const-string v0, "AUTO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x9

    goto :goto_1

    :sswitch_4
    const-string v0, "FLUORESCENT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_5
    const-string v0, "CLOUDY_DAYLIGHT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_6
    const-string v0, "TEMPERATURE3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto :goto_1

    :sswitch_7
    const-string v0, "TEMPERATURE2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x7

    goto :goto_1

    :sswitch_8
    const-string v0, "TEMPERATURE1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_9
    const-string v0, "DAYLIGHT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 1339
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->WHITEBALANCE_AUTO:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 1336
    :pswitch_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_3:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 1334
    :pswitch_1
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_2:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 1332
    :pswitch_2
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->TEMP_1:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 1330
    :pswitch_3
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->SHADE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 1328
    :pswitch_4
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 1326
    :pswitch_5
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->DAYLIGHT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 1324
    :pswitch_6
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->FLUORESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 1322
    :pswitch_7
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->INCANDESCENT:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    .line 1320
    :pswitch_8
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;->CUSTOM:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5d8a7d06 -> :sswitch_9
        -0x23752ea3 -> :sswitch_8
        -0x23752ea2 -> :sswitch_7
        -0x23752ea1 -> :sswitch_6
        -0x232de80b -> :sswitch_5
        -0xe4557b8 -> :sswitch_4
        0x1ed5af -> :sswitch_3
        0x4b3560d -> :sswitch_2
        0x522255cf -> :sswitch_1
        0x77297f71 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getProbeWhiteBalanceMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;
    .locals 2

    .line 1411
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x72d82921

    if-eq v0, v1, :cond_1

    const v1, -0x6c7fa6ac

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "TEMPERATURE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1413
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;->TEMPERATURE:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    return-object p0

    .line 1411
    :cond_1
    const-string v0, "PRESET"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 1416
    :cond_2
    :goto_0
    sget-object p0, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;->PRESET:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalanceMode;

    return-object p0
.end method

.method public static sendAutoPowerOffEvent(Ljava/lang/String;)V
    .locals 3

    .line 432
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 435
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendAutoPowerOffEvent(): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 440
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    move-result-object v0

    .line 441
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    .line 442
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 443
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    :cond_2
    if-eqz p0, :cond_3

    .line 445
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "true"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x1

    .line 446
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setIsResumed(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    .line 448
    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->setIsResumed(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;

    .line 460
    :goto_0
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAutoPowerOffNotification;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 462
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendProbeData(): Could not send event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 463
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 462
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public static sendAwbLockEvent(Ljava/lang/String;)V
    .locals 2

    .line 402
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 405
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendEventChangedSetting(): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 410
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAwbLocked;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAwbLocked$Builder;

    move-result-object p0

    .line 411
    const-string v0, "CINEMA"

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAwbLocked$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAwbLocked$Builder;

    .line 412
    sget-object v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 413
    sget-object v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAwbLocked$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAwbLocked$Builder;

    .line 424
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAwbLocked$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAwbLocked;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 426
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendProbeData(): Could not send event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 427
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 426
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static sendCalibrationFinishEvent()V
    .locals 3

    .line 468
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 471
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    const-string v0, "sendCalibrationFinishEvent()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 475
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCalibrationFinished;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCalibrationFinished$Builder;

    move-result-object v0

    .line 476
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCalibrationFinished$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCalibrationFinished$Builder;

    .line 477
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 478
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCalibrationFinished$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCalibrationFinished$Builder;

    .line 489
    :cond_2
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCalibrationFinished$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCalibrationFinished;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 491
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendProbeData(): Could not send event: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 492
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 491
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static sendChangeAbGmEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 525
    const-string v0, ""

    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 528
    :cond_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendChangeAbGmEvent(): AB = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", GB = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", target = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 533
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    move-result-object v1

    .line 534
    const-string v2, "CINEMA"

    invoke-virtual {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    .line 535
    sget-object v2, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 536
    sget-object v2, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    :cond_2
    if-nez p0, :cond_3

    move-object p0, v0

    .line 538
    :cond_3
    invoke-virtual {v1, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setAb(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    if-nez p1, :cond_4

    move-object p1, v0

    .line 539
    :cond_4
    invoke-virtual {v1, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setGm(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    if-eqz p2, :cond_5

    .line 541
    invoke-static {p2}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeChangeAbGmTarget(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->setTarget(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$WhiteBalance;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;

    .line 555
    :cond_5
    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmChanged;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 557
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "sendProbeData(): Could not send event: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 558
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 557
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_6
    :goto_0
    return-void
.end method

.method public static sendCreateProjectEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 364
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 367
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendEventChangedSetting(): action = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 372
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    move-result-object v0

    .line 373
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    .line 374
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 375
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    :cond_2
    if-eqz p0, :cond_3

    .line 378
    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeCreateProjectAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$CreateProjectAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    :cond_3
    if-eqz p1, :cond_4

    .line 382
    invoke-static {p1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeDestinationToSave(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->setDestinationToSave(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting$DestinationToSave;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;

    .line 394
    :cond_4
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProProjectCreated;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 396
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "sendProbeData(): Could not send event: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 397
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 396
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public static sendDialogClosedEvent(I)V
    .locals 2

    .line 600
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 603
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendDialogClosedEvent(): dialogNum = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 605
    :cond_1
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->sendDialogClosedEvent(I)V

    return-void
.end method

.method public static sendEventChangedSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 314
    const-string v0, ""

    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 317
    :cond_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendEventChangedSetting(): setting = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", before = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", after = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", action = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", changeLocation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 324
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    move-result-object v1

    .line 325
    const-string v2, "CINEMA"

    invoke-virtual {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    .line 326
    sget-object v2, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 327
    sget-object v2, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    :cond_2
    if-nez p0, :cond_3

    move-object p0, v0

    .line 329
    :cond_3
    invoke-virtual {v1, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setSetting(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    if-nez p1, :cond_4

    move-object p1, v0

    .line 330
    :cond_4
    invoke-virtual {v1, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setBefore(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    if-nez p2, :cond_5

    move-object p2, v0

    .line 331
    :cond_5
    invoke-virtual {v1, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setAfter(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    if-eqz p3, :cond_6

    .line 333
    invoke-static {p3}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeChangeSettingAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeSettingAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    :cond_6
    if-eqz p4, :cond_7

    .line 336
    invoke-static {p4}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeChangeLocation(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->setChangeLocation(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$ChangeLocation;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;

    .line 351
    :cond_7
    invoke-virtual {v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSettingChanged;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 353
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_8

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "sendProbeData(): Could not send event: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 354
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 353
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_8
    :goto_0
    return-void
.end method

.method public static sendEventMemory(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1621
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1624
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendEventMemory(): settings = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", action = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", memoryOrRecall = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1630
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    move-result-object v0

    .line 1631
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    .line 1632
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1633
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    :cond_2
    if-eqz p0, :cond_3

    .line 1636
    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeSetting(Ljava/util/Map;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    :cond_3
    if-eqz p1, :cond_4

    .line 1639
    invoke-virtual {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    :cond_4
    if-eqz p2, :cond_5

    .line 1642
    invoke-virtual {v0, p2}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->setMemoryOrRecall(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;

    .line 1655
    :cond_5
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProMemory;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1657
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "sendProbeData(): Could not send event: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1658
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 1657
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_6
    :goto_0
    return-void
.end method

.method public static sendFocusChangedEvent(Ljava/lang/String;Z)V
    .locals 3

    .line 609
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 612
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendFocusChangedEvent(): afkey = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isRecording = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 616
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    move-result-object v0

    .line 617
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    .line 618
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 619
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    :cond_2
    if-eqz p0, :cond_3

    .line 622
    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeAfkey(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setAfKey(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$AfKey;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    .line 624
    :cond_3
    invoke-virtual {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->setIsRecording(Z)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;

    .line 635
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProFocusChanged;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 637
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "sendProbeData(): Could not send event: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 638
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 637
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public static sendGrabEvent(Ljava/util/Map;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 267
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 270
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendGrabEvent(): env = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", settings = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 274
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    move-result-object v0

    .line 275
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    .line 276
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 277
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    :cond_2
    if-eqz p1, :cond_3

    .line 280
    invoke-static {p1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeSetting(Ljava/util/Map;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    :cond_3
    if-eqz p0, :cond_4

    .line 283
    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeEnvironment(Ljava/util/Map;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->setEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;

    .line 296
    :cond_4
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProPhotoGrabbed;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 298
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "sendProbeData(): Could not send event: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 299
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 298
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public static sendLaunchEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 137
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 140
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendLaunchEvent(): launchedBy = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",TalkBack = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 143
    :cond_1
    sput-object p0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    .line 144
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->setLaunchedBy(Ljava/lang/String;)V

    .line 146
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched$Builder;

    move-result-object p0

    .line 147
    const-string v0, "CINEMA"

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched$Builder;

    .line 148
    sget-object v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 149
    sget-object v0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched$Builder;

    .line 151
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ON"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 152
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->ON:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    goto :goto_0

    .line 153
    :cond_3
    sget-object p1, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;->OFF:Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;

    .line 154
    :goto_0
    invoke-virtual {p0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched$Builder;->setTalkback(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$OnOff;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched$Builder;

    .line 165
    invoke-virtual {p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProLaunched;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 167
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "sendProbeData(): Could not send event: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 168
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 167
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private static sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    .locals 2

    .line 644
    :try_start_0
    invoke-static {p0}, Lcom/sonyericsson/idd/api/Idd;->addEvent(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 646
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendProbeData(): Could not send event: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 647
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 646
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public static sendRecordingEvent(Ljava/util/Map;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 222
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 225
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendRecordingEvent(): env = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", settings = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 230
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    move-result-object v0

    .line 231
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    .line 232
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 233
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    :cond_2
    if-eqz p1, :cond_3

    .line 236
    invoke-static {p1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeSetting(Ljava/util/Map;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setSetting(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProSetting;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    :cond_3
    if-eqz p0, :cond_4

    .line 239
    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeEnvironment(Ljava/util/Map;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->setEnvironment(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProEnvironment;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;

    .line 252
    :cond_4
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProVideoRecorded;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 254
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "sendProbeData(): Could not send event: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 255
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 254
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public static sendResetAbGmEvent()V
    .locals 3

    .line 567
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 573
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    move-result-object v0

    .line 574
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    .line 575
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 576
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;

    .line 587
    :cond_1
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProAbgmReset;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 589
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendProbeData(): Could not send event: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 590
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 589
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static sendSetCwbEvent()V
    .locals 3

    .line 497
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 500
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    const-string v0, "sendSetCwbEvent()"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 503
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCwbSet;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCwbSet$Builder;

    move-result-object v0

    .line 504
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCwbSet$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCwbSet$Builder;

    .line 505
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 506
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCwbSet$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCwbSet$Builder;

    .line 517
    :cond_2
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCwbSet$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCwbSet;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 519
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendProbeData(): Could not send event: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 520
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 519
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public static sendThermalEvent(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 179
    invoke-static {}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->canSendIdd()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 182
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendEvent(): action = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", label = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 187
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;->newBuilder()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    move-result-object v0

    .line 188
    const-string v1, "CINEMA"

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setMode(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    .line 189
    sget-object v1, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mLaunchedBy:Ljava/lang/String;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeLaunchBy(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setLaunchedBy(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProCommon$LaunchedBy;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    if-eqz p0, :cond_2

    .line 191
    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeThermalErrorAction(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setAction(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorAction;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    :cond_2
    if-eqz p1, :cond_3

    .line 194
    invoke-static {p1}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->getProbeThermalErrorLabel(Ljava/lang/String;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->setLabel(Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$ThermalErrorLabel;)Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;

    .line 207
    :cond_3
    invoke-virtual {v0}, Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError$Builder;->build()Lcom/sonyericsson/idd/probe/android/camera/CinemaPro$CinemaProThermalError;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->sendProbeData(Lcom/google/protobuf/GeneratedMessageLite;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 209
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "sendProbeData(): Could not send event: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 210
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 209
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public static setIddEnabled(Z)V
    .locals 0

    .line 1608
    sput-boolean p0, Lcom/sonymobile/cinemapro/research/idd/IddUtil;->mEnableSendIdd:Z

    .line 1609
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon;->setIddEnabled(Z)V

    return-void
.end method
