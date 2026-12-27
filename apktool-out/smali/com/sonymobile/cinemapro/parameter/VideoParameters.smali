.class public Lcom/sonymobile/cinemapro/parameter/VideoParameters;
.super Lcom/sonymobile/cinemapro/parameter/MainParameters;
.source "VideoParameters.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/parameter/MainParameters;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;)V

    return-void
.end method


# virtual methods
.method public getTargetParameters()Ljava/util/EnumMap;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/EnumMap<",
            "Lcom/sonymobile/cinemapro/configuration/UserSettingKey;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;",
            ">;"
        }
    .end annotation

    .line 35
    new-instance v0, Ljava/util/EnumMap;

    const-class v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-direct {v0, v1}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    .line 37
    iget-object v1, p0, Lcom/sonymobile/cinemapro/parameter/VideoParameters;->mHolders:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 38
    iget-object v3, p0, Lcom/sonymobile/cinemapro/parameter/VideoParameters;->mHolders:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->get()Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    if-nez v3, :cond_0

    .line 41
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] getTargetParameters() invalid value of key: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 43
    :cond_0
    invoke-virtual {v0, v2, v3}, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method protected prepare()V
    .locals 0

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;)V
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/VideoParameters;->mCapturingModeParams:Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/parameter/CapturingModeParams;->mVideoCodec:Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValueHolder;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method protected updateSelectability()V
    .locals 0

    return-void
.end method
