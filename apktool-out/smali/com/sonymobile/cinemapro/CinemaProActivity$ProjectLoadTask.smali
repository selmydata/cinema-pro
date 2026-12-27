.class Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProjectLoadTask"
.end annotation


# instance fields
.field private final mProjectName:Ljava/lang/String;

.field private final mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method static bridge synthetic -$$Nest$fgetmStartPickerActivityState(Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;)Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    return-object p0
.end method

.method private constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V
    .locals 0

    .line 3083
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3084
    iput-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mProjectName:Ljava/lang/String;

    .line 3085
    iput-object p3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 3086
    iput-object p4, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V

    return-void
.end method

.method private adjustSettingValueIfNeeded()V
    .locals 3

    .line 3219
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 3220
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 3221
    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v2, :cond_0

    .line 3223
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v1

    .line 3224
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 3227
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 3228
    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 3229
    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v0

    .line 3230
    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getOptions([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object v0

    .line 3232
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method private getSettings(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 12

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 3135
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 3136
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 3137
    iget-object v2, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->fpsSetting:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->valueOf(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-result-object v2

    .line 3138
    iget-object v3, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoCodecSetting:Ljava/lang/String;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;->value(Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;

    move-result-object v3

    .line 3139
    iget-object v4, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoHdrSetting:Ljava/lang/String;

    invoke-static {v1, v4}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->valueOf(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v4

    .line 3140
    iget-object p1, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->videoSizeSetting:Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->valueOf(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Ljava/lang/String;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p1

    .line 3142
    iget-object v5, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v5}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmLoadProjectName(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 3143
    invoke-static {v6}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mgetLastProjectName(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v5}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmLoadStorageType(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v5

    iget-object v8, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v8}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mgetLastStorageType(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v8

    if-ne v5, v8, :cond_1

    move v5, v6

    goto :goto_0

    :cond_1
    move v5, v7

    .line 3145
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    sget-object v8, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->NONE:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x4

    if-eq p0, v8, :cond_3

    if-nez v5, :cond_3

    .line 3146
    invoke-static {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    if-eqz v2, :cond_2

    .line 3149
    invoke-static {p0, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getOptions([Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)[Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object p0

    .line 3150
    aget-object v0, p0, v7

    :cond_2
    const/4 p0, 0x5

    .line 3153
    new-array p0, p0, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aput-object v2, p0, v7

    aput-object v0, p0, v6

    aput-object v3, p0, v10

    aput-object v4, p0, v9

    aput-object p1, p0, v11

    return-object p0

    .line 3156
    :cond_3
    new-array p0, v11, [Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    aput-object v2, p0, v7

    aput-object v3, p0, v6

    aput-object v4, p0, v10

    aput-object p1, p0, v9

    return-object p0
.end method

.method private isValidSettings([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z
    .locals 8

    const/4 p0, 0x0

    if-nez p1, :cond_0

    return p0

    .line 3168
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    move v3, p0

    move-object v2, v1

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v0, :cond_4

    aget-object v5, p1, v3

    if-nez v5, :cond_1

    return p0

    .line 3172
    :cond_1
    sget-object v6, Lcom/sonymobile/cinemapro/CinemaProActivity$20;->$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey:[I

    invoke-interface {v5}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ordinal()I

    move-result v7

    aget v6, v6, v7

    if-eq v6, v4, :cond_3

    const/4 v4, 0x2

    if-eq v6, v4, :cond_2

    goto :goto_1

    .line 3177
    :cond_2
    check-cast v5, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    move-object v2, v5

    goto :goto_1

    .line 3174
    :cond_3
    check-cast v5, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-object v1, v5

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    if-eqz v1, :cond_6

    if-eqz v2, :cond_6

    .line 3184
    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Z

    move-result p1

    if-eqz p1, :cond_5

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne p2, p1, :cond_5

    goto :goto_2

    :cond_5
    return v4

    :cond_6
    :goto_2
    return p0
.end method

.method private updateUserSettings([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 2

    .line 3193
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask$1;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 3092
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mProjectName:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 3093
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 3094
    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mProjectName:Ljava/lang/String;

    invoke-static {v0, v2, v3}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->isProjectInfoExists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 3096
    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 3097
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mProjectName:Ljava/lang/String;

    invoke-static {v0, v2, v3}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->loadProjectInfo(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 3100
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getProjectName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 3101
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v4

    .line 3100
    invoke-static {v0, v3, v4}, Lcom/sonymobile/album/cinema/service/ProjectMigrationService;->migrateProject(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 3103
    :cond_0
    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->getSettings(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    .line 3104
    iget-object v3, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-direct {p0, v0, v3}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->isValidSettings([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 3106
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->adjustSettingValueIfNeeded()V

    goto :goto_1

    .line 3108
    :cond_1
    invoke-direct {p0, v0, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->updateUserSettings([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void

    .line 3111
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    sget-object v2, Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;->NONE:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    if-eq v0, v2, :cond_3

    .line 3113
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mProjectName:Ljava/lang/String;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createProject(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v0

    .line 3114
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->adjustSettingValueIfNeeded()V

    :goto_0
    move-object v1, v0

    goto :goto_1

    .line 3115
    :cond_3
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_PROJECT_STARTED:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    .line 3116
    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_4

    .line 3118
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mProjectName:Ljava/lang/String;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createProject(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v0

    goto :goto_0

    .line 3121
    :cond_4
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->adjustSettingValueIfNeeded()V

    goto :goto_1

    .line 3123
    :cond_5
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mgetLastProjectName(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_6

    .line 3125
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->createProject(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v1

    .line 3127
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ProjectLoadTask;->mStartPickerActivityState:Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$monProjectLoadCompleted(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;Lcom/sonymobile/cinemapro/CinemaProActivity$StartPickerActivityState;)V

    return-void
.end method
