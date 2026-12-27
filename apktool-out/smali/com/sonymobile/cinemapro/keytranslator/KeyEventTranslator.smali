.class public Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator;
.super Ljava/lang/Object;
.source "KeyEventTranslator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static translateKeyCode(I)Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;
    .locals 6

    const/4 v0, 0x4

    if-eq p0, v0, :cond_10

    const/16 v1, 0x1b

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq p0, v1, :cond_b

    const/16 v1, 0x42

    if-eq p0, v1, :cond_a

    const/16 v1, 0x50

    if-eq p0, v1, :cond_9

    const/16 v1, 0x52

    if-eq p0, v1, :cond_8

    packed-switch p0, :pswitch_data_0

    .line 134
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->NONE:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto/16 :goto_0

    .line 89
    :pswitch_0
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v5, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 90
    invoke-virtual {v1, v5}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    if-nez v1, :cond_0

    .line 92
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->OFF:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto/16 :goto_0

    .line 95
    :cond_0
    sget-object v5, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$VolumeKey:[I

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ordinal()I

    move-result v1

    aget v1, v5, v1

    if-eq v1, v4, :cond_7

    if-eq v1, v3, :cond_6

    const/16 v3, 0x19

    if-eq v1, v2, :cond_4

    if-eq v1, v0, :cond_2

    const/4 p0, 0x5

    if-eq v1, p0, :cond_1

    .line 122
    const-string p0, "Volume key parameter is invalid state."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 123
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->OFF:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto/16 :goto_0

    .line 119
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->OFF:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto/16 :goto_0

    :cond_2
    if-ne p0, v3, :cond_3

    .line 113
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ZOOM_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto/16 :goto_0

    .line 115
    :cond_3
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ZOOM_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto/16 :goto_0

    :cond_4
    if-ne p0, v3, :cond_5

    .line 106
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_DOWN:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto/16 :goto_0

    .line 108
    :cond_5
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MANUAL_FOCUS_UP:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto/16 :goto_0

    .line 102
    :cond_6
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->VOLUME:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto/16 :goto_0

    .line 97
    :cond_7
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->RECORDING:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 98
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->VOLUME_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    .line 99
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->toString()Ljava/lang/String;

    move-result-object v1

    .line 98
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setCaptureTrigger(Ljava/lang/String;)V

    goto :goto_0

    .line 131
    :cond_8
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->MENU:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto :goto_0

    .line 128
    :cond_9
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->FOCUS:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto :goto_0

    .line 55
    :cond_a
    :pswitch_1
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->ENTER:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto :goto_0

    .line 58
    :cond_b
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 59
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    if-nez p0, :cond_c

    .line 61
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->RECORDING:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 62
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->CAMERA_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    .line 63
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->toString()Ljava/lang/String;

    move-result-object v1

    .line 62
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setCaptureTrigger(Ljava/lang/String;)V

    goto :goto_0

    .line 66
    :cond_c
    sget-object v0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$1;->$SwitchMap$com$sonymobile$cinemapro$setting$parameters$CameraKey:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->ordinal()I

    move-result p0

    aget p0, v0, p0

    if-eq p0, v4, :cond_f

    if-eq p0, v3, :cond_e

    if-eq p0, v2, :cond_d

    .line 81
    const-string p0, "Camera key parameter is invalid state."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 82
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->RECORDING:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto :goto_0

    .line 78
    :cond_d
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->OFF:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    goto :goto_0

    .line 73
    :cond_e
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->GRAB:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 74
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->CAMERA_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    .line 75
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->toString()Ljava/lang/String;

    move-result-object v1

    .line 74
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setCaptureTrigger(Ljava/lang/String;)V

    goto :goto_0

    .line 68
    :cond_f
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->RECORDING:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    .line 69
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->CAMERA_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    .line 70
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->toString()Ljava/lang/String;

    move-result-object v1

    .line 69
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setCaptureTrigger(Ljava/lang/String;)V

    goto :goto_0

    .line 51
    :cond_10
    sget-object p0, Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;->BACK:Lcom/sonymobile/cinemapro/keytranslator/KeyEventTranslator$TranslatedKeyCode;

    :goto_0
    return-object p0

    :pswitch_data_0
    .packed-switch 0x17
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
