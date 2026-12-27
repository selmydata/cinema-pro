.class public Lcom/sonymobile/cinemapro/setting/CinemaSettings;
.super Ljava/lang/Object;
.source "CinemaSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetCommand;,
        Lcom/sonymobile/cinemapro/setting/CinemaSettings$SetCommand;,
        Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetOptionsCommand;,
        Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;
    }
.end annotation


# static fields
.field private static final sGetCommandMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetCommand;",
            ">;"
        }
    .end annotation
.end field

.field private static final sGetOptionsCommandMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetOptionsCommand;",
            ">;"
        }
    .end annotation
.end field

.field private static sInstance:Lcom/sonymobile/cinemapro/setting/CinemaSettings;

.field private static final sSetCommandMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettings$SetCommand;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mHandlersMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;",
            "Landroid/os/Handler;",
            ">;"
        }
    .end annotation
.end field

.field private final mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mPreferences:Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;

.field private final mSetValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmPreferences(Lcom/sonymobile/cinemapro/setting/CinemaSettings;)Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mPreferences:Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidAudioLevel(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidAudioLevel(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidCameraKey(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidCameraKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidCapturingMode(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidCapturingMode(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidDisp(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidDisp(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidFocusLabelPosition(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;I)Ljava/lang/Integer;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidFocusLabelPosition(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidFocusSpeed(Lcom/sonymobile/cinemapro/setting/CinemaSettings;F)Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidFocusSpeed(F)Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidFrameLine(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidFrameLine(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidGridLine(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/GridLine;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidGridLine(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidLastStorageType(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidLastStorageType(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidMicKey(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/Mic;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidMicKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidRecordButtonPosition(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidRecordButtonPosition(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidRemainingMemoryFormat(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidRemainingMemoryFormat(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcorrectToValidVolumeKey(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToValidVolumeKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->sGetCommandMap:Ljava/util/HashMap;

    .line 39
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VERSION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$1;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$1;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$2;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$2;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$3;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$3;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_1ST:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$4;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$4;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_2ND:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$5;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$5;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_PROJECT_NAME:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$6;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$6;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_STORAGE_TYPE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$7;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$7;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_PROJECT_STARTED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$8;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$8;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_CAPTURING_MODE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$9;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$9;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_TUTORIAL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$10;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$10;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$11;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$11;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$12;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$12;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$13;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$13;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$14;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$14;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DISP:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$15;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$15;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$16;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$16;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DO_NOT_SHOW_AGAIN_SLOW_VIDEO_RESTRICTION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$17;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$17;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DO_NOT_SHOW_AGAIN_HIGH_TEMP_WARNING:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$18;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$18;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DO_NOT_SHOW_AGAIN_HDR_HIGH_QUALITY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$19;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$19;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$20;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$20;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$21;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$21;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$22;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$22;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 211
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_CTA_PERMISSION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$23;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$23;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_ACCEPT_CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$24;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$24;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$25;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$25;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->sSetCommandMap:Ljava/util/HashMap;

    .line 237
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VERSION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$26;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$26;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$27;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$27;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_ENABLED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$28;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$28;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_1ST:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$29;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$29;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FOCUS_LABEL_POSITION_2ND:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$30;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$30;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_PROJECT_NAME:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$31;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$31;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_STORAGE_TYPE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$32;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$32;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_PROJECT_STARTED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$33;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$33;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_CAPTURING_MODE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$34;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$34;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_TUTORIAL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$35;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$35;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$36;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$36;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$37;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$37;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$38;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$38;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$39;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$39;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 322
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DISP:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$40;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$40;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$41;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$41;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 334
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DO_NOT_SHOW_AGAIN_SLOW_VIDEO_RESTRICTION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$42;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$42;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DO_NOT_SHOW_AGAIN_HIGH_TEMP_WARNING:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$43;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$43;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DO_NOT_SHOW_AGAIN_HDR_HIGH_QUALITY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$44;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$44;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$45;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$45;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$46;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$46;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$47;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$47;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REQUEST_CTA_PERMISSION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$48;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$48;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_ACCEPT_CTA_PRIVACY_POLICY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$49;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$49;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$50;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$50;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->sGetOptionsCommandMap:Ljava/util/HashMap;

    .line 395
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$51;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$51;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 402
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$52;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$52;-><init>()V

    .line 403
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$53;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$53;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$54;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$54;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DISP:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$55;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$55;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$56;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$56;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$57;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$57;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$58;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$58;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$59;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$59;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    new-instance v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$60;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$60;-><init>()V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 469
    new-instance v0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->sInstance:Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 480
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 473
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 476
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mHandlersMap:Ljava/util/Map;

    .line 478
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mSetValues:Ljava/util/Map;

    .line 481
    new-instance v0, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;

    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mPreferences:Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;

    return-void
.end method

.method private correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 735
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getDefault()Ljava/lang/Object;

    move-result-object v0

    .line 736
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    return-object v0
.end method

.method private correctToValidAudioLevel(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;
    .locals 8

    if-eqz p1, :cond_1

    .line 659
    :try_start_0
    invoke-static {p1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    .line 660
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 661
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v2, v4

    .line 662
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->getAudioLevelValue()D

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    cmpl-double v6, v6, v0

    if-nez v6, :cond_0

    return-object v5

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 667
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid type for double. value : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 670
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    return-object p0
.end method

.method private correctToValidCameraKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;
    .locals 5

    .line 704
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    .line 705
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 706
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 710
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_CAMERA_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    return-object p0
.end method

.method private correctToValidCapturingMode(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;
    .locals 5

    .line 628
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->values()[Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 629
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 633
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_CAPTURING_MODE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    return-object p0
.end method

.method private correctToValidDisp(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/Disp;
    .locals 5

    .line 674
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DISP:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    .line 675
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 676
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/Disp;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 680
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_DISP:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/Disp;

    return-object p0
.end method

.method private correctToValidFocusLabelPosition(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;I)Ljava/lang/Integer;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "Ljava/lang/Integer;",
            ">;I)",
            "Ljava/lang/Integer;"
        }
    .end annotation

    if-ltz p2, :cond_0

    const/16 v0, 0x3e7

    if-gt p2, v0, :cond_0

    .line 622
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 624
    :cond_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0
.end method

.method private correctToValidFocusSpeed(F)Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;
    .locals 5

    .line 684
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    .line 685
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 686
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;->getFocusSpeedValue()F

    move-result v4

    cmpl-float v4, v4, p1

    if-nez v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 690
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_PULL_FOCUS_SPEED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;

    return-object p0
.end method

.method private correctToValidFrameLine(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;
    .locals 5

    .line 637
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    .line 638
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 639
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 643
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_FRAME_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;

    return-object p0
.end method

.method private correctToValidGridLine(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/GridLine;
    .locals 5

    .line 647
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    .line 648
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 649
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 653
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_GRID_LINE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/GridLine;

    return-object p0
.end method

.method private correctToValidLastStorageType(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 5

    .line 603
    invoke-static {}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->values()[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 604
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 608
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_STORAGE_TYPE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method private correctToValidMicKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/Mic;
    .locals 5

    .line 694
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    .line 695
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 696
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 700
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    return-object p0
.end method

.method private correctToValidRecordButtonPosition(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;
    .locals 5

    .line 612
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->values()[Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 613
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 617
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_RECORD_BUTTON_POSITION:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;

    return-object p0
.end method

.method private correctToValidRemainingMemoryFormat(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;
    .locals 5

    .line 724
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 725
    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    .line 726
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 727
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 731
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;

    return-object p0
.end method

.method private correctToValidVolumeKey(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;
    .locals 5

    .line 714
    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    .line 715
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 716
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->name()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 720
    :cond_1
    sget-object p1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_VOLUME_KEY:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->correctToDefault(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object p0
.end method

.method public static declared-synchronized getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;
    .locals 3

    const-class v0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    monitor-enter v0

    .line 490
    :try_start_0
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettingsMigrator;->isCompleted()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 491
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->sInstance:Lcom/sonymobile/cinemapro/setting/CinemaSettings;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 494
    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Invoked when migrate has not completed."

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private onSettingChanged(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 589
    iget-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;

    .line 590
    iget-object v2, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mHandlersMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    if-eqz v2, :cond_0

    .line 592
    new-instance v3, Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;

    invoke-direct {v3, p0, v1, p1, p2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$61;-><init>(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public declared-synchronized apply()V
    .locals 5

    monitor-enter p0

    .line 539
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mSetValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 540
    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->sSetCommandMap:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/setting/CinemaSettings$SetCommand;

    if-nez v2, :cond_0

    goto :goto_0

    .line 544
    :cond_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mPreferences:Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mSetValues:Ljava/util/Map;

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v3, v1, v4}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$SetCommand;->setValue(Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    goto :goto_0

    .line 546
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mPreferences:Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/preference/CinemaProPreferences;->apply()V

    .line 547
    iget-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mSetValues:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 548
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;)TT;"
        }
    .end annotation

    const-string v0, "key : "

    monitor-enter p0

    .line 507
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mSetValues:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 508
    iget-object v1, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mSetValues:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    .line 510
    :cond_0
    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->sGetCommandMap:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetCommand;

    if-eqz v1, :cond_1

    .line 512
    invoke-interface {v1, p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetCommand;->getValue(Lcom/sonymobile/cinemapro/setting/CinemaSettings;Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 515
    :goto_0
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " , value : "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aput-object p1, v2, v0

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 516
    :cond_2
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;)[TT;"
        }
    .end annotation

    .line 559
    sget-object p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->sGetOptionsCommandMap:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetOptionsCommand;

    if-eqz p0, :cond_0

    .line 561
    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings$GetOptionsCommand;->getOptions(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    .line 563
    new-array p0, p0, [Ljava/lang/Object;

    return-object p0
.end method

.method public registerCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;Landroid/os/Handler;)V
    .locals 1

    .line 574
    iget-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    .line 575
    iget-object p0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mHandlersMap:Ljava/util/Map;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public declared-synchronized set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key<",
            "TT;>;TT;)V"
        }
    .end annotation

    const-string v0, "key : "

    monitor-enter p0

    .line 527
    :try_start_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " , value : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_2

    if-nez p2, :cond_1

    goto :goto_0

    .line 531
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mSetValues:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 532
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->onSettingChanged(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 533
    monitor-exit p0

    return-void

    .line 529
    :cond_2
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public unregisterCinemaSettingChangedListener(Lcom/sonymobile/cinemapro/setting/CinemaSettings$CinemaSettingChangedListener;)V
    .locals 1

    .line 584
    iget-object v0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 585
    iget-object p0, p0, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->mHandlersMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
