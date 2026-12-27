.class synthetic Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;
.super Ljava/lang/Object;
.source "UserSettingResource.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$AwbLock:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$FocusRange:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MfHdrMode:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$PeakingColor:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoCodec:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoHdr:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoStabilizer:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WbMode:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I


# direct methods
.method static constructor <clinit>()V
    .locals 23

    .line 682
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_25:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_32:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_40:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    const/4 v3, 0x4

    :try_start_3
    sget-object v4, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_50:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    const/4 v4, 0x5

    :try_start_4
    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_64:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    const/4 v5, 0x6

    :try_start_5
    sget-object v6, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v7, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_80:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v7

    aput v5, v6, v7
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    const/4 v6, 0x7

    :try_start_6
    sget-object v7, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v8, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_100:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v8

    aput v6, v7, v8
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    const/16 v7, 0x8

    :try_start_7
    sget-object v8, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_125:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v9

    aput v7, v8, v9
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    const/16 v8, 0x9

    :try_start_8
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_160:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v10

    aput v8, v9, v10
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    const/16 v9, 0xa

    :try_start_9
    sget-object v10, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_200:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v11

    aput v9, v10, v11
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    const/16 v10, 0xb

    :try_start_a
    sget-object v11, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v12, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_250:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v12}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v12

    aput v10, v11, v12
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    const/16 v11, 0xc

    :try_start_b
    sget-object v12, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v13, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_320:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v13}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v13

    aput v11, v12, v13
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    const/16 v12, 0xd

    :try_start_c
    sget-object v13, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v14, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_400:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v14}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v14

    aput v12, v13, v14
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    const/16 v13, 0xe

    :try_start_d
    sget-object v14, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_500:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual {v15}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v15

    aput v13, v14, v15
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    const/16 v14, 0xf

    :try_start_e
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v16, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_640:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual/range {v16 .. v16}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v16

    aput v14, v15, v16
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    :catch_e
    const/16 v15, 0x10

    :try_start_f
    sget-object v16, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v17, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_800:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual/range {v17 .. v17}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v17

    aput v15, v16, v17
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    :catch_f
    const/16 v16, 0x11

    :try_start_10
    sget-object v17, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v18, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_1000:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual/range {v18 .. v18}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v18

    aput v16, v17, v18
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    :catch_10
    const/16 v17, 0x12

    :try_start_11
    sget-object v18, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v19, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_1250:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual/range {v19 .. v19}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v19

    aput v17, v18, v19
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    :catch_11
    const/16 v18, 0x13

    :try_start_12
    sget-object v19, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v20, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_1600:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual/range {v20 .. v20}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v20

    aput v18, v19, v20
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_12

    :catch_12
    const/16 v19, 0x14

    :try_start_13
    sget-object v20, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_2000:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v21

    aput v19, v20, v21
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_13} :catch_13

    :catch_13
    :try_start_14
    sget-object v20, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_2500:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v21

    const/16 v22, 0x15

    aput v22, v20, v21
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_14} :catch_14

    :catch_14
    :try_start_15
    sget-object v20, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iso:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ISO_3200:Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;->ordinal()I

    move-result v21

    const/16 v22, 0x16

    aput v22, v20, v21
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_15} :catch_15

    .line 554
    :catch_15
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$PeakingColor:[I

    :try_start_16
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->WHITE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_16} :catch_16

    :catch_16
    :try_start_17
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$PeakingColor:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->RED:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_17
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_17} :catch_17

    :catch_17
    :try_start_18
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$PeakingColor:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->YELLOW:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->ordinal()I

    move-result v21

    aput v2, v15, v21
    :try_end_18
    .catch Ljava/lang/NoSuchFieldError; {:try_start_18 .. :try_end_18} :catch_18

    :catch_18
    :try_start_19
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$PeakingColor:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->BLUE:Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;->ordinal()I

    move-result v21

    aput v3, v15, v21
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_19} :catch_19

    .line 541
    :catch_19
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    :try_start_1a
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_1a} :catch_1a

    :catch_1a
    :try_start_1b
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1b .. :try_end_1b} :catch_1b

    .line 503
    :catch_1b
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram:[I

    :try_start_1c
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->LUMINANCE:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1c .. :try_end_1c} :catch_1c

    :catch_1c
    :try_start_1d
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Histogram:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_1d} :catch_1d

    .line 490
    :catch_1d
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual:[I

    :try_start_1e
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1f
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MeteredManual:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_1f} :catch_1f

    .line 477
    :catch_1f
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoStabilizer:[I

    :try_start_20
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_20
    .catch Ljava/lang/NoSuchFieldError; {:try_start_20 .. :try_end_20} :catch_20

    :catch_20
    :try_start_21
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoStabilizer:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_21 .. :try_end_21} :catch_21

    .line 460
    :catch_21
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$AwbLock:[I

    :try_start_22
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_22} :catch_22

    .line 447
    :catch_22
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WbMode:[I

    :try_start_23
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->TEMPERATURE:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_23
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_23} :catch_23

    :catch_23
    :try_start_24
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WbMode:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->PRESET:Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_24
    .catch Ljava/lang/NoSuchFieldError; {:try_start_24 .. :try_end_24} :catch_24

    .line 306
    :catch_24
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$FocusRange:[I

    :try_start_25
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->AF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_25
    .catch Ljava/lang/NoSuchFieldError; {:try_start_25 .. :try_end_25} :catch_25

    :catch_25
    :try_start_26
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$FocusRange:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->MF:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_26
    .catch Ljava/lang/NoSuchFieldError; {:try_start_26 .. :try_end_26} :catch_26

    :catch_26
    :try_start_27
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$FocusRange:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->DEFAULT:Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->ordinal()I

    move-result v21

    aput v2, v15, v21
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_27} :catch_27

    .line 293
    :catch_27
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MfHdrMode:[I

    :try_start_28
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_28} :catch_28

    :catch_28
    :try_start_29
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$MfHdrMode:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_29
    .catch Ljava/lang/NoSuchFieldError; {:try_start_29 .. :try_end_29} :catch_29

    .line 280
    :catch_29
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoHdr:[I

    :try_start_2a
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_2a} :catch_2a

    :catch_2a
    :try_start_2b
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoHdr:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_2b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2b .. :try_end_2b} :catch_2b

    .line 269
    :catch_2b
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoCodec:[I

    :try_start_2c
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->H265:Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_2c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2c .. :try_end_2c} :catch_2c

    .line 230
    :catch_2c
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    :try_start_2d
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_1_6:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_2d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2d .. :try_end_2d} :catch_2d

    :catch_2d
    :try_start_2e
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_1_7:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2e .. :try_end_2e} :catch_2e

    :catch_2e
    :try_start_2f
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_0:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result v21

    aput v2, v15, v21
    :try_end_2f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2f .. :try_end_2f} :catch_2f

    :catch_2f
    :try_start_30
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_2:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result v21

    aput v3, v15, v21
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_30} :catch_30

    :catch_30
    :try_start_31
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_3:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result v21

    aput v4, v15, v21
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_31} :catch_31

    :catch_31
    :try_start_32
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_4:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result v21

    aput v5, v15, v21
    :try_end_32
    .catch Ljava/lang/NoSuchFieldError; {:try_start_32 .. :try_end_32} :catch_32

    :catch_32
    :try_start_33
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_2_8:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result v21

    aput v6, v15, v21
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_33} :catch_33

    :catch_33
    :try_start_34
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Iris:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->F_4_0:Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;->ordinal()I

    move-result v21

    aput v7, v15, v21
    :try_end_34
    .catch Ljava/lang/NoSuchFieldError; {:try_start_34 .. :try_end_34} :catch_34

    .line 191
    :catch_34
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    :try_start_35
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->INCANDESCENT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_35
    .catch Ljava/lang/NoSuchFieldError; {:try_start_35 .. :try_end_35} :catch_35

    :catch_35
    :try_start_36
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->FLUORESCENT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_36
    .catch Ljava/lang/NoSuchFieldError; {:try_start_36 .. :try_end_36} :catch_36

    :catch_36
    :try_start_37
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->DAYLIGHT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v2, v15, v21
    :try_end_37
    .catch Ljava/lang/NoSuchFieldError; {:try_start_37 .. :try_end_37} :catch_37

    :catch_37
    :try_start_38
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CLOUDY_DAYLIGHT:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v3, v15, v21
    :try_end_38
    .catch Ljava/lang/NoSuchFieldError; {:try_start_38 .. :try_end_38} :catch_38

    :catch_38
    :try_start_39
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->SHADE:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v4, v15, v21
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_39} :catch_39

    :catch_39
    :try_start_3a
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->AUTO:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v5, v15, v21
    :try_end_3a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3a .. :try_end_3a} :catch_3a

    :catch_3a
    :try_start_3b
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v6, v15, v21
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3b .. :try_end_3b} :catch_3b

    :catch_3b
    :try_start_3c
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v7, v15, v21
    :try_end_3c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3c .. :try_end_3c} :catch_3c

    :catch_3c
    :try_start_3d
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->CUSTOM3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v8, v15, v21
    :try_end_3d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3d .. :try_end_3d} :catch_3d

    :catch_3d
    :try_start_3e
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE1:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v9, v15, v21
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3f
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE2:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v10, v15, v21
    :try_end_3f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3f .. :try_end_3f} :catch_3f

    :catch_3f
    :try_start_40
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->TEMPERATURE3:Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->ordinal()I

    move-result v21

    aput v11, v15, v21
    :try_end_40
    .catch Ljava/lang/NoSuchFieldError; {:try_start_40 .. :try_end_40} :catch_40

    .line 170
    :catch_40
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    :try_start_41
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_41
    .catch Ljava/lang/NoSuchFieldError; {:try_start_41 .. :try_end_41} :catch_41

    :catch_41
    :try_start_42
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_25:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_42
    .catch Ljava/lang/NoSuchFieldError; {:try_start_42 .. :try_end_42} :catch_42

    :catch_42
    :try_start_43
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_30:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v21

    aput v2, v15, v21
    :try_end_43
    .catch Ljava/lang/NoSuchFieldError; {:try_start_43 .. :try_end_43} :catch_43

    :catch_43
    :try_start_44
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v21

    aput v3, v15, v21
    :try_end_44
    .catch Ljava/lang/NoSuchFieldError; {:try_start_44 .. :try_end_44} :catch_44

    :catch_44
    :try_start_45
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v21

    aput v4, v15, v21
    :try_end_45
    .catch Ljava/lang/NoSuchFieldError; {:try_start_45 .. :try_end_45} :catch_45

    :catch_45
    :try_start_46
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->CAPTURE_FPS_120:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result v21

    aput v5, v15, v21
    :try_end_46
    .catch Ljava/lang/NoSuchFieldError; {:try_start_46 .. :try_end_46} :catch_46

    .line 151
    :catch_46
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps:[I

    :try_start_47
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_24:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_47
    .catch Ljava/lang/NoSuchFieldError; {:try_start_47 .. :try_end_47} :catch_47

    :catch_47
    :try_start_48
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_25:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_48
    .catch Ljava/lang/NoSuchFieldError; {:try_start_48 .. :try_end_48} :catch_48

    :catch_48
    :try_start_49
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_30:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->ordinal()I

    move-result v21

    aput v2, v15, v21
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_49} :catch_49

    :catch_49
    :try_start_4a
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_60:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->ordinal()I

    move-result v21

    aput v3, v15, v21
    :try_end_4a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4a .. :try_end_4a} :catch_4a

    :catch_4a
    :try_start_4b
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Fps:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->FPS_119_88:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->ordinal()I

    move-result v21

    aput v4, v15, v21
    :try_end_4b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4b .. :try_end_4b} :catch_4b

    .line 99
    :catch_4b
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    :try_start_4c
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_1644:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_4c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4c .. :try_end_4c} :catch_4c

    :catch_4c
    :try_start_4d
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->UHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_4d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4d .. :try_end_4d} :catch_4d

    :catch_4d
    :try_start_4e
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_2520_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v21

    aput v2, v15, v21
    :try_end_4e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4e .. :try_end_4e} :catch_4e

    :catch_4e
    :try_start_4f
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->QUHD:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v21

    aput v3, v15, v21
    :try_end_4f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4f .. :try_end_4f} :catch_4f

    :catch_4f
    :try_start_50
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_3840_2160:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v21

    aput v4, v15, v21
    :try_end_50
    .catch Ljava/lang/NoSuchFieldError; {:try_start_50 .. :try_end_50} :catch_50

    :catch_50
    :try_start_51
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->_1920_1080:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result v21

    aput v5, v15, v21
    :try_end_51
    .catch Ljava/lang/NoSuchFieldError; {:try_start_51 .. :try_end_51} :catch_51

    .line 36
    :catch_51
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->values()[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v15

    array-length v15, v15

    new-array v15, v15, [I

    sput-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    :try_start_52
    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v1, v15, v21
    :try_end_52
    .catch Ljava/lang/NoSuchFieldError; {:try_start_52 .. :try_end_52} :catch_52

    :catch_52
    :try_start_53
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v0, v15, v21
    :try_end_53
    .catch Ljava/lang/NoSuchFieldError; {:try_start_53 .. :try_end_53} :catch_53

    :catch_53
    :try_start_54
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v2, v15, v21
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_54 .. :try_end_54} :catch_54

    :catch_54
    :try_start_55
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v3, v15, v21
    :try_end_55
    .catch Ljava/lang/NoSuchFieldError; {:try_start_55 .. :try_end_55} :catch_55

    :catch_55
    :try_start_56
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v4, v15, v21
    :try_end_56
    .catch Ljava/lang/NoSuchFieldError; {:try_start_56 .. :try_end_56} :catch_56

    :catch_56
    :try_start_57
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v5, v15, v21
    :try_end_57
    .catch Ljava/lang/NoSuchFieldError; {:try_start_57 .. :try_end_57} :catch_57

    :catch_57
    :try_start_58
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v6, v15, v21
    :try_end_58
    .catch Ljava/lang/NoSuchFieldError; {:try_start_58 .. :try_end_58} :catch_58

    :catch_58
    :try_start_59
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v7, v15, v21
    :try_end_59
    .catch Ljava/lang/NoSuchFieldError; {:try_start_59 .. :try_end_59} :catch_59

    :catch_59
    :try_start_5a
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_CODEC:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v8, v15, v21
    :try_end_5a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5a .. :try_end_5a} :catch_5a

    :catch_5a
    :try_start_5b
    sget-object v15, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v21, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual/range {v21 .. v21}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v21

    aput v9, v15, v21
    :try_end_5b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5b .. :try_end_5b} :catch_5b

    :catch_5b
    :try_start_5c
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v15, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v15}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v15

    aput v10, v9, v15
    :try_end_5c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5c .. :try_end_5c} :catch_5c

    :catch_5c
    :try_start_5d
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    aput v11, v9, v10
    :try_end_5d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5d .. :try_end_5d} :catch_5d

    :catch_5d
    :try_start_5e
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WB_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    aput v12, v9, v10
    :try_end_5e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5e .. :try_end_5e} :catch_5e

    :catch_5e
    :try_start_5f
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->AWB_LOCK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    aput v13, v9, v10
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5f .. :try_end_5f} :catch_5f

    :catch_5f
    :try_start_60
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    aput v14, v9, v10
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_60} :catch_60

    :catch_60
    :try_start_61
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->METERED_MANUAL:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    const/16 v11, 0x10

    aput v11, v9, v10
    :try_end_61
    .catch Ljava/lang/NoSuchFieldError; {:try_start_61 .. :try_end_61} :catch_61

    :catch_61
    :try_start_62
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->HISTOGRAM:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    aput v16, v9, v10
    :try_end_62
    .catch Ljava/lang/NoSuchFieldError; {:try_start_62 .. :try_end_62} :catch_62

    :catch_62
    :try_start_63
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    aput v17, v9, v10
    :try_end_63
    .catch Ljava/lang/NoSuchFieldError; {:try_start_63 .. :try_end_63} :catch_63

    :catch_63
    :try_start_64
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING_COLOR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    aput v18, v9, v10
    :try_end_64
    .catch Ljava/lang/NoSuchFieldError; {:try_start_64 .. :try_end_64} :catch_64

    :catch_64
    :try_start_65
    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    aput v19, v9, v10
    :try_end_65
    .catch Ljava/lang/NoSuchFieldError; {:try_start_65 .. :try_end_65} :catch_65

    .line 39
    :catch_65
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    move-result-object v9

    array-length v9, v9

    new-array v9, v9, [I

    sput-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    :try_start_66
    sget-object v10, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_01:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result v10

    aput v1, v9, v10
    :try_end_66
    .catch Ljava/lang/NoSuchFieldError; {:try_start_66 .. :try_end_66} :catch_66

    :catch_66
    :try_start_67
    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_02:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result v9

    aput v0, v1, v9
    :try_end_67
    .catch Ljava/lang/NoSuchFieldError; {:try_start_67 .. :try_end_67} :catch_67

    :catch_67
    :try_start_68
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_03:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_68
    .catch Ljava/lang/NoSuchFieldError; {:try_start_68 .. :try_end_68} :catch_68

    :catch_68
    :try_start_69
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_04:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_69
    .catch Ljava/lang/NoSuchFieldError; {:try_start_69 .. :try_end_69} :catch_69

    :catch_69
    :try_start_6a
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_05:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result v1

    aput v4, v0, v1
    :try_end_6a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6a .. :try_end_6a} :catch_6a

    :catch_6a
    :try_start_6b
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_06:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result v1

    aput v5, v0, v1
    :try_end_6b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6b .. :try_end_6b} :catch_6b

    :catch_6b
    :try_start_6c
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_07:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result v1

    aput v6, v0, v1
    :try_end_6c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6c .. :try_end_6c} :catch_6c

    :catch_6c
    :try_start_6d
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->LOOK_08:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result v1

    aput v7, v0, v1
    :try_end_6d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6d .. :try_end_6d} :catch_6d

    :catch_6d
    :try_start_6e
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingResource$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Look:[I

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Look;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/Look;->ordinal()I

    move-result v1

    aput v8, v0, v1
    :try_end_6e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6e .. :try_end_6e} :catch_6e

    :catch_6e
    return-void
.end method
