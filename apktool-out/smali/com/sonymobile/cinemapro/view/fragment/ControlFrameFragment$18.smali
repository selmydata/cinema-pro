.class synthetic Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;
.super Ljava/lang/Object;
.source "ControlFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 1681
    invoke-static {}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->values()[Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->GRAB:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    sget-object v3, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    sget-object v4, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    .line 1605
    :catch_2
    invoke-static {}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->values()[Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    :try_start_3
    sget-object v4, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING_AFTER_REC:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    sget-object v4, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_SETTING_DUE_TO_PROJECT_FPS_SETTING_AFTER_REC:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    sget-object v4, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->UNABLE_TO_SELECT_PROJECT_SETTING_DUE_TO_AFTER_REC:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    .line 1465
    :catch_5
    invoke-static {}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->values()[Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

    :try_start_6
    sget-object v4, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->PRESSED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

    sget-object v4, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->RELEASED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    :catch_7
    :try_start_8
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

    sget-object v4, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->CANCELED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    .line 1226
    :catch_8
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->values()[Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    :try_start_9
    sget-object v4, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->LOWER:Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    :catch_9
    :try_start_a
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    sget-object v4, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->UPPER:Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    .line 836
    :catch_a
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->values()[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    :try_start_b
    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_HDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    :catch_b
    :try_start_c
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_CODEC:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    :try_start_d
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    const/4 v3, 0x4

    :try_start_e
    sget-object v4, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v5

    aput v3, v4, v5
    :try_end_e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_e} :catch_e

    :catch_e
    const/4 v4, 0x5

    :try_start_f
    sget-object v5, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v6, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v6

    aput v4, v5, v6
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_f} :catch_f

    :catch_f
    const/4 v5, 0x6

    :try_start_10
    sget-object v6, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v7, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LOOK:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v7

    aput v5, v6, v7
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_10} :catch_10

    :catch_10
    const/4 v6, 0x7

    :try_start_11
    sget-object v7, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v8, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v8

    aput v6, v7, v8
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_11} :catch_11

    :catch_11
    const/16 v7, 0x8

    :try_start_12
    sget-object v8, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v9, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v9

    aput v7, v8, v9
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_12} :catch_12

    :catch_12
    const/16 v8, 0x9

    :try_start_13
    sget-object v9, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v10, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v10

    aput v8, v9, v10
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_13} :catch_13

    :catch_13
    const/16 v9, 0xa

    :try_start_14
    sget-object v10, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v11

    aput v9, v10, v11
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_14} :catch_14

    :catch_14
    :try_start_15
    sget-object v10, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v11

    const/16 v12, 0xb

    aput v12, v10, v11
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_15} :catch_15

    :catch_15
    :try_start_16
    sget-object v10, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v11

    const/16 v12, 0xc

    aput v12, v10, v11
    :try_end_16
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_16} :catch_16

    :catch_16
    :try_start_17
    sget-object v10, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    sget-object v11, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->PEAKING:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v11

    const/16 v12, 0xd

    aput v12, v10, v11
    :try_end_17
    .catch Ljava/lang/NoSuchFieldError; {:try_start_17 .. :try_end_17} :catch_17

    .line 787
    :catch_17
    invoke-static {}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->values()[Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    move-result-object v10

    array-length v10, v10

    new-array v10, v10, [I

    sput-object v10, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    :try_start_18
    sget-object v11, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_INTERNAL_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v11

    aput v1, v10, v11
    :try_end_18
    .catch Ljava/lang/NoSuchFieldError; {:try_start_18 .. :try_end_18} :catch_18

    :catch_18
    :try_start_19
    sget-object v10, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    sget-object v11, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_SD_STORAGE_FULL:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v11

    aput v0, v10, v11
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_19} :catch_19

    :catch_19
    :try_start_1a
    sget-object v10, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    sget-object v11, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_SD_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v11

    aput v2, v10, v11
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_1a} :catch_1a

    :catch_1a
    :try_start_1b
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    sget-object v10, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CLIP_MAX_RECORD:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v10

    aput v3, v2, v10
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1b .. :try_end_1b} :catch_1b

    :catch_1b
    :try_start_1c
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CLIP_MAX_GRAB:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v3

    aput v4, v2, v3
    :try_end_1c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1c .. :try_end_1c} :catch_1c

    :catch_1c
    :try_start_1d
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_INTERNAL_STORAGE_REMOVED:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v3

    aput v5, v2, v3
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1e
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_UNKNOWN:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v3

    aput v6, v2, v3
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_1e} :catch_1e

    :catch_1e
    :try_start_1f
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_PEAKING_ON:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v3

    aput v7, v2, v3
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_20
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURE_PREPARING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v3

    aput v8, v2, v3
    :try_end_20
    .catch Ljava/lang/NoSuchFieldError; {:try_start_20 .. :try_end_20} :catch_20

    :catch_20
    :try_start_21
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState:[I

    sget-object v3, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->UNAVAILABLE_CAPTURING:Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;->ordinal()I

    move-result v3

    aput v9, v2, v3
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_21 .. :try_end_21} :catch_21

    .line 527
    :catch_21
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    :try_start_22
    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_22} :catch_22

    :catch_22
    :try_start_23
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_23
    .catch Ljava/lang/NoSuchFieldError; {:try_start_23 .. :try_end_23} :catch_23

    .line 516
    :catch_23
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->values()[Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp:[I

    :try_start_24
    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ON:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_24
    .catch Ljava/lang/NoSuchFieldError; {:try_start_24 .. :try_end_24} :catch_24

    :catch_24
    :try_start_25
    sget-object v1, Lcom/sonymobile/cinemapro/view/fragment/ControlFrameFragment$18;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp:[I

    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_25
    .catch Ljava/lang/NoSuchFieldError; {:try_start_25 .. :try_end_25} :catch_25

    :catch_25
    return-void
.end method
