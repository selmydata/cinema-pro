.class public interface abstract Lcom/sonymobile/cinemapro/setting/UserSettings;
.super Ljava/lang/Object;
.source "UserSettings.java"


# virtual methods
.method public abstract applyCapturingMode()V
.end method

.method public abstract changeCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
.end method

.method public abstract clearCachedUserSetting()V
.end method

.method public abstract clearSavedUserSetting()V
.end method

.method public abstract commit()V
.end method

.method public abstract get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
.end method

.method public abstract get(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
.end method

.method public abstract getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;
.end method

.method public abstract getFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)F
.end method

.method public abstract getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I
.end method

.method public abstract getMaxVideoSize(Lcom/sonyericsson/cameracommon/storage/Storage;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/util/MaxVideoSize;
.end method

.method public abstract getOptions(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)[Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;
.end method

.method public abstract getParameters()Lcom/sonymobile/cinemapro/parameter/Parameters;
.end method

.method public abstract isLimitForSizeOrDuration()Z
.end method

.method public abstract prepare(Landroid/content/Context;)V
.end method

.method public abstract register(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;)V
.end method

.method public abstract release()V
.end method

.method public abstract resetTempParameters()V
.end method

.method public abstract set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
.end method

.method public abstract setExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;)V
.end method

.method public abstract setFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;F)V
.end method

.method public abstract setInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;I)V
.end method
