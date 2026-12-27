.class public interface abstract Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;
.super Ljava/lang/Object;
.source "UserSettingsLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;
    }
.end annotation


# virtual methods
.method public abstract clearMasterData()V
.end method

.method public abstract getSharedPreferencesAccessor()Lcom/sonymobile/cinemapro/setting/SharedPreferencesAccessor;
.end method

.method public abstract getUserSettingParameters(Landroid/content/Context;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/parameter/ModeIndependentParams;Z)Lcom/sonymobile/cinemapro/parameter/Parameters;
.end method

.method public abstract load()V
.end method

.method public abstract registerLoadCompletedListener(Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;)V
.end method

.method public abstract release()V
.end method

.method public abstract save(Ljava/util/Map;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            "Lcom/sonymobile/cinemapro/parameter/Parameters;",
            ">;",
            "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;",
            ")V"
        }
    .end annotation
.end method

.method public abstract unregisterLoadCompletedListener(Lcom/sonymobile/cinemapro/setting/UserSettingsLoader$OnLoadCompletedListener;)V
.end method
