.class public Lcom/sonymobile/cinemapro/parameter/UserSettingManager;
.super Ljava/lang/Object;
.source "UserSettingManager.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/setting/UserSettings;


# static fields
.field public static final TAG:Ljava/lang/String; = "UserSettingManager"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

.field private final mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

.field private final mLoadCompletedListener:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;

.field private volatile mParametersEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Lcom/sonymobile/cinemapro/parameter/Parameters;",
            ">;"
        }
    .end annotation
.end field

.field private final mUserSettingApplicableEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;",
            ">;"
        }
    .end annotation
.end field

.field private final mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager$1;-><init>(Lcom/sonymobile/cinemapro/parameter/UserSettingManager;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mLoadCompletedListener:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;

    .line 73
    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mContext:Landroid/content/Context;

    .line 74
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/CinemaProApplication;

    .line 75
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUserSettingsLoader()Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    .line 76
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingApplicableEntries:Ljava/util/List;

    .line 77
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    .line 78
    new-instance p1, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    .line 79
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->clear()V

    return-void
.end method

.method private applyChangedValues(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">;)V"
        }
    .end annotation

    .line 306
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 307
    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingApplicableEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;

    .line 308
    invoke-interface {v1, v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V

    goto :goto_1

    .line 310
    :cond_1
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "set: applied(key, value) = ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 311
    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 310
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 314
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 315
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingApplicableEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;

    .line 316
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;->commit()V

    goto :goto_2

    :cond_3
    return-void
.end method

.method private applyExtraSettings(Lcom/sonymobile/cinemapro/parameter/Parameters;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/parameter/Parameters;",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 153
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 154
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 155
    invoke-interface {p2, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private clearParametersEntries(Z)V
    .locals 4

    .line 207
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/parameter/Parameters;

    if-nez p1, :cond_1

    .line 208
    iget-object v2, v1, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object v3, v3, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    if-eq v2, v3, :cond_0

    .line 209
    :cond_1
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->clearHolder()V

    goto :goto_0

    .line 212
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    if-nez p1, :cond_3

    .line 214
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    return-void
.end method

.method private isNeededToLoad(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Z
    .locals 0

    .line 146
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isSaved()Z

    move-result p0

    if-nez p0, :cond_0

    .line 147
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->isCommon()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private loadCurrentCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 6

    if-nez p1, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->needReload(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 108
    :cond_1
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->LOAD_USER_SETTING_CURRENT:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 112
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    .line 113
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-interface {v1, v2, p1, v3, v0}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;->getUserSettingParameters(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;Z)Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object v0

    .line 117
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->values()[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 118
    invoke-direct {p0, v4}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->isNeededToLoad(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 119
    iget-object v5, v0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mHolders:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 123
    :cond_3
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->setDefaultToNonExistentVideoSize(Lcom/sonymobile/cinemapro/parameter/Parameters;)V

    .line 125
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->getType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    .line 126
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->setupVideoOption(Lcom/sonymobile/cinemapro/parameter/Parameters;)V

    .line 130
    :cond_4
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->commit()V

    .line 132
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->LOAD_USER_SETTING_CURRENT:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    return-void
.end method

.method private loadModeSeparateParameters(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 4

    .line 399
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    const/4 v3, 0x0

    invoke-interface {v0, v1, p1, v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;->getUserSettingParameters(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;Z)Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object v0

    .line 402
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mIris:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->IRIS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/parameter/Parameters;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/Iris;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 405
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mZoomRatio:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;

    .line 407
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->isHybridZoomSupported(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 408
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mZoomRatio:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    .line 409
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getHybridZoomRatioRange(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/util/Range;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 408
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->setFloat(F)V

    goto :goto_0

    .line 411
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mZoomRatio:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    .line 412
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;->getInitialFloatValue()F

    move-result p1

    .line 411
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->setFloat(F)V

    :goto_0
    return-void
.end method

.method private needReload(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Z
    .locals 2

    .line 141
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    .line 142
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method private setDefaultToNonExistentVideoSize(Lcom/sonymobile/cinemapro/parameter/Parameters;)V
    .locals 6

    .line 178
    new-instance p0, Lcom/sonymobile/cinemapro/ActionMode;

    iget-object v0, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 179
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->getType()I

    move-result v0

    iget-object v1, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 180
    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/ActionMode;-><init>(ILcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    .line 181
    iget-object v0, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 182
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-nez v3, :cond_2

    .line 187
    iget-object p0, p0, Lcom/sonymobile/cinemapro/ActionMode;->mCameraId:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getDefaultValue(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V

    :cond_2
    return-void
.end method

.method private setupVideoOption(Lcom/sonymobile/cinemapro/parameter/Parameters;)V
    .locals 0

    .line 161
    iget-object p0, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p0

    .line 162
    iget-object p1, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->setOptions([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method private suspend()V
    .locals 3

    .line 199
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object v2, v2, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-interface {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;->save(Ljava/util/Map;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    const/4 v0, 0x0

    .line 203
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->clearParametersEntries(Z)V

    return-void
.end method

.method private updateVideoOption(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 0

    .line 166
    invoke-static {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getOptions(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)[Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p1

    .line 167
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->setOptions([Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method


# virtual methods
.method public applyCapturingMode()V
    .locals 2

    .line 377
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    .line 378
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getTargetParameters()Ljava/util/EnumMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/EnumMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 379
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->commit()V

    .line 380
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->applyChangedValues(Ljava/util/List;)V

    .line 381
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->updateVideoOption(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 384
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->clearAllSettings()V

    .line 385
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getTargetParameters()Ljava/util/EnumMap;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/EnumMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    .line 386
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAllSettingsValue(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public changeCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 4

    .line 339
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "change capturing mode to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 341
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    if-nez v0, :cond_0

    .line 345
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->loadCurrentCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 347
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/parameter/Parameters;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    goto :goto_0

    .line 349
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1, p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->copy(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    .line 350
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->loadModeSeparateParameters(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 351
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->capturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V

    .line 358
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->resolveSettings()V

    .line 359
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/parameter/Parameters;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->init()V

    .line 360
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->updateFocusParameters()V

    .line 362
    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->values()[Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 365
    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {v3, v2}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getOptions(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    array-length v3, v3

    .line 366
    invoke-static {v3}, Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;->getSelectability(I)Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->setSelectability(Lcom/sonymobile/cinemapro/configuration/UserSettingSelectability;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 368
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->updateSelectability()V

    return-void
.end method

.method public clearCachedUserSetting()V
    .locals 1

    const/4 v0, 0x1

    .line 426
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->clearParametersEntries(Z)V

    return-void
.end method

.method public clearSavedUserSetting()V
    .locals 1

    .line 418
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;->clearMasterData()V

    .line 419
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;->release()V

    .line 421
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;->load()V

    return-void
.end method

.method public commit()V
    .locals 0

    .line 392
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->suspend()V

    return-void
.end method

.method public get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0

    .line 251
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 254
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method public get(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 261
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mParametersEntries:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/parameter/Parameters;

    .line 262
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/parameter/Parameters;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0

    .line 264
    :cond_0
    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method public getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;
    .locals 0

    .line 463
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->getParameters()Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object p0

    return-object p0
.end method

.method public getFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)F
    .locals 0

    .line 275
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->getParameters()Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)F

    move-result p0

    return p0
.end method

.method public getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I
    .locals 0

    .line 270
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->getParameters()Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I

    move-result p0

    return p0
.end method

.method public getMaxVideoSize(Lcom/sonyericsson/cameracommon/storage/Storage;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/util/MaxVideoSize;
    .locals 0

    .line 431
    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->create(Lcom/sonyericsson/cameracommon/storage/Storage;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/util/MaxVideoSize;

    move-result-object p0

    return-object p0
.end method

.method public getOptions(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
    .locals 0

    .line 245
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getOptions(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    return-object p0
.end method

.method public getParameters()Lcom/sonymobile/cinemapro/parameter/Parameters;
    .locals 0

    .line 235
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    return-object p0
.end method

.method public isLimitForSizeOrDuration()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public prepare(Landroid/content/Context;)V
    .locals 0

    .line 84
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mLoadCompletedListener:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;

    invoke-interface {p1, p0}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;->registerLoadCompletedListener(Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;)V

    return-void
.end method

.method public register(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingApplicableEntries:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public release()V
    .locals 2

    .line 222
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    const-string v0, "release() is called."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 223
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingLoader:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mLoadCompletedListener:Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;->unregisterLoadCompletedListener(Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;)V

    const/4 v0, 0x1

    .line 225
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->clearParametersEntries(Z)V

    .line 227
    iget-object v0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mUserSettingApplicableEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 228
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mIndependentParams:Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;->clear()V

    return-void
.end method

.method public resetTempParameters()V
    .locals 0

    .line 441
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/Parameters;->resetTempParameters()V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 4

    .line 280
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 282
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v1, :cond_0

    .line 283
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "set("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 291
    :cond_0
    invoke-interface {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getKey()Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    if-ne v1, v2, :cond_1

    .line 292
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_LAST_CAPTURING_MODE:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    move-object v3, p1

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 293
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v3

    .line 292
    invoke-virtual {v1, v2, v3}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 297
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-interface {p1, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->apply(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V

    .line 299
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->getChangedValues()Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 300
    iget-object p1, p0, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->mCurrentParameters:Lcom/sonymobile/cinemapro/parameter/Parameters;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/parameter/Parameters;->commit()V

    .line 301
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->applyChangedValues(Ljava/util/List;)V

    return-void
.end method

.method setDefaultToNonExistentVideoSize(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/parameter/Parameters;",
            ">;)V"
        }
    .end annotation

    .line 171
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/parameter/Parameters;

    .line 172
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->setDefaultToNonExistentVideoSize(Lcom/sonymobile/cinemapro/parameter/Parameters;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V
    .locals 0

    .line 452
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->getParameters()Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/parameter/Parameters;->setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V

    return-void
.end method

.method public setFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;F)V
    .locals 0

    .line 332
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->getParameters()Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/parameter/Parameters;->setFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;F)V

    return-void
.end method

.method public setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V
    .locals 0

    .line 323
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/parameter/UserSettingManager;->getParameters()Lcom/sonymobile/cinemapro/parameter/Parameters;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/parameter/Parameters;->setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V

    .line 325
    sget-object p0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    if-ne p1, p0, :cond_0

    .line 326
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setFocusRangeIntValue(I)V

    :cond_0
    return-void
.end method
