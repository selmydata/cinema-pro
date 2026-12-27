.class public Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;
.super Ljava/lang/Object;
.source "CinemaMrPreferences.java"


# static fields
.field public static final INVALID_SAVED_TIME:Ljava/lang/Long;

.field private static final KEY_SUFFIX_CAMERA:Ljava/lang/String; = "_camera"

.field private static final KEY_SUFFIX_COMMON:Ljava/lang/String; = "_common"

.field private static final KEY_SUFFIX_TIME:Ljava/lang/String; = "_saved_time"

.field private static final PREFERENCE_NAME_CINEMA_MR_SETTING:Ljava/lang/String; = "mr_preferences"


# instance fields
.field private mEditor:Landroid/content/SharedPreferences$Editor;

.field private final mGson:Lcom/google/gson/Gson;

.field private final mIsAutoApply:Z

.field private final mPreferences:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/16 v0, -0x1

    .line 24
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->INVALID_SAVED_TIME:Ljava/lang/Long;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Z)V
    .locals 2

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mGson:Lcom/google/gson/Gson;

    .line 42
    const-string v0, "mr_preferences"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mPreferences:Landroid/content/SharedPreferences;

    .line 44
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mIsAutoApply:Z

    return-void
.end method

.method private getEditor(Landroid/content/SharedPreferences;)Landroid/content/SharedPreferences$Editor;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mEditor:Landroid/content/SharedPreferences$Editor;

    if-nez v0, :cond_0

    .line 154
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mEditor:Landroid/content/SharedPreferences$Editor;

    .line 156
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mEditor:Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method

.method private getLong(Landroid/content/SharedPreferences;Ljava/lang/String;J)J
    .locals 0

    .line 123
    :try_start_0
    invoke-interface {p1, p2, p3, p4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    .line 125
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid type for long. key : "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-wide p3
.end method

.method private getString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 114
    :try_start_0
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 116
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Invalid type for string. key : "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-object p3
.end method

.method private setLong(Landroid/content/SharedPreferences;Ljava/lang/String;J)V
    .locals 1

    .line 138
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getEditor(Landroid/content/SharedPreferences;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p2, p3, p4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 139
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mIsAutoApply:Z

    if-eqz p2, :cond_0

    .line 140
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getEditor(Landroid/content/SharedPreferences;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private setString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getEditor(Landroid/content/SharedPreferences;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 99
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mIsAutoApply:Z

    if-eqz p1, :cond_0

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->apply()V

    :cond_0
    return-void
.end method


# virtual methods
.method apply()V
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mPreferences:Landroid/content/SharedPreferences;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getEditor(Landroid/content/SharedPreferences;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method getMrCameraSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;
    .locals 3

    .line 48
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 52
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 53
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_camera"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mGson:Lcom/google/gson/Gson;

    new-instance v2, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;-><init>()V

    .line 54
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->checkNullToDefault()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 52
    invoke-direct {p0, v0, p1, v1}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 56
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mGson:Lcom/google/gson/Gson;

    const-class v0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    invoke-virtual {p0, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;->checkNullToDefault()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;

    move-result-object p0

    return-object p0
.end method

.method getMrCommonSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;
    .locals 3

    .line 60
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mPreferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 64
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 65
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_common"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mGson:Lcom/google/gson/Gson;

    new-instance v2, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    invoke-direct {v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;-><init>()V

    .line 66
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->checkNullToDefault()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 64
    invoke-direct {p0, v0, p1, v1}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 68
    iget-object p0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mGson:Lcom/google/gson/Gson;

    const-class v0, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    invoke-virtual {p0, p1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;->checkNullToDefault()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;

    move-result-object p0

    return-object p0
.end method

.method getSavedTime(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;)J
    .locals 3

    .line 82
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mPreferences:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 83
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_saved_time"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->INVALID_SAVED_TIME:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 82
    invoke-direct {p0, v0, p1, v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->getLong(Landroid/content/SharedPreferences;Ljava/lang/String;J)J

    move-result-wide p0

    return-wide p0
.end method

.method setMrCameraSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;)V
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mPreferences:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 73
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_camera"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mGson:Lcom/google/gson/Gson;

    invoke-virtual {v1, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 72
    invoke-direct {p0, v0, p1, p2}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->setString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method setMrCommonSettings(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mPreferences:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 78
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_common"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mGson:Lcom/google/gson/Gson;

    invoke-virtual {v1, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 77
    invoke-direct {p0, v0, p1, p2}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->setString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method setSavedTime(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/Long;)V
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->mPreferences:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/mr/setting/SlotItem;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_saved_time"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-direct {p0, v0, p1, v1, v2}, Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;->setLong(Landroid/content/SharedPreferences;Ljava/lang/String;J)V

    return-void
.end method
