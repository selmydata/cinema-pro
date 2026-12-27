.class synthetic Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;
.super Ljava/lang/Object;
.source "RecordingFrameFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 946
    invoke-static {}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->values()[Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_FULL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x2

    :try_start_1
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    sget-object v3, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_FULL_SD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v2, 0x3

    :try_start_2
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId:[I

    sget-object v4, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->MEMORY_UNAVAILABLE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    .line 918
    :catch_2
    invoke-static {}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->values()[Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    move-result-object v3

    array-length v3, v3

    new-array v3, v3, [I

    sput-object v3, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

    :try_start_3
    sget-object v4, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->PRESSED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->ordinal()I

    move-result v4

    aput v1, v3, v4
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

    sget-object v4, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->RELEASED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->ordinal()I

    move-result v4

    aput v0, v3, v4
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v3, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState:[I

    sget-object v4, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->CANCELED:Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;->ordinal()I

    move-result v4

    aput v2, v3, v4
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    .line 760
    :catch_5
    invoke-static {}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->values()[Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    :try_start_6
    sget-object v3, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_6

    :catch_6
    :try_start_7
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode:[I

    sget-object v3, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_7
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_7} :catch_7

    .line 594
    :catch_7
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->values()[Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    :try_start_8
    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->LOWER:Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_8} :catch_8

    :catch_8
    :try_start_9
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition:[I

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->UPPER:Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_9
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_9} :catch_9

    .line 467
    :catch_9
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    :try_start_a
    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ON:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a .. :try_end_a} :catch_a

    :catch_a
    :try_start_b
    sget-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking:[I

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->OFF:Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;->ordinal()I

    move-result v3

    aput v0, v2, v3
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b .. :try_end_b} :catch_b

    .line 456
    :catch_b
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->values()[Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    move-result-object v2

    array-length v2, v2

    new-array v2, v2, [I

    sput-object v2, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp:[I

    :try_start_c
    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ON:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ordinal()I

    move-result v3

    aput v1, v2, v3
    :try_end_c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_c} :catch_c

    :catch_c
    :try_start_d
    sget-object v1, Lcom/sonymobile/cinemapro/view/fragment/RecordingFrameFragment$14;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp:[I

    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->ordinal()I

    move-result v2

    aput v0, v1, v2
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_d} :catch_d

    :catch_d
    return-void
.end method
