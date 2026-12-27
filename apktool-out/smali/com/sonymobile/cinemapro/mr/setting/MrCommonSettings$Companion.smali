.class public final Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings$Companion;
.super Ljava/lang/Object;
.source "MrCommonSettings.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings$Companion;",
        "",
        "()V",
        "createCurrentSettings",
        "Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;",
        "settings",
        "Lcom/sonymobile/cinemapro/setting/CinemaSettings;",
        "SomcCinemaPro_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final createCurrentSettings(Lcom/sonymobile/cinemapro/setting/CinemaSettings;)Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;
    .locals 17
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    move-object/from16 v0, p1

    const-string v1, "settings"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    new-instance v1, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    const/16 v15, 0xfff

    const/16 v16, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v2, v1

    invoke-direct/range {v2 .. v16}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;-><init>(Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;Lcom/sonymobile/cinemapro/setting/parameters/GridLine;Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;Lcom/sonymobile/cinemapro/setting/parameters/Mic;Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;Ljava/lang/Integer;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;Ljava/lang/Boolean;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 31
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setFrameLine(Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;)V

    .line 32
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setGridLine(Lcom/sonymobile/cinemapro/setting/parameters/GridLine;)V

    .line 33
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setRemainingMemoryFormat(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)V

    .line 34
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setMic(Lcom/sonymobile/cinemapro/setting/parameters/Mic;)V

    .line 35
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setAudioLevel(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V

    .line 36
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setCameraKey(Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;)V

    .line 37
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setVolumeKey(Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;)V

    .line 38
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setRecordButtonPosition(Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;)V

    .line 39
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_1ST:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setFocusLabelPosition(Ljava/lang/Integer;)V

    .line 40
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_2ND:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setFocusLabelPosition2nd(Ljava/lang/Integer;)V

    .line 41
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setFocusSpeed(Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;)V

    .line 42
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->setFocusLabelEnabled(Ljava/lang/Boolean;)V

    return-object v1
.end method
