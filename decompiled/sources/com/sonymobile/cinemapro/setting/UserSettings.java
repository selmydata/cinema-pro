package com.sonymobile.cinemapro.setting;

import android.content.Context;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.ExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.parameter.Parameters;
import com.sonymobile.cinemapro.util.MaxVideoSize;

/* JADX INFO: loaded from: classes.dex */
public interface UserSettings {
    void applyCapturingMode();

    void changeCapturingMode(CapturingMode capturingMode);

    void clearCachedUserSetting();

    void clearSavedUserSetting();

    void commit();

    UserSettingValue get(UserSettingKey userSettingKey);

    UserSettingValue get(CapturingMode capturingMode, UserSettingKey userSettingKey);

    ExtensionData getExtensionValue(UserSettingKey userSettingKey);

    float getFloat(UserSettingKey userSettingKey);

    int getInt(UserSettingKey userSettingKey);

    MaxVideoSize getMaxVideoSize(Storage storage, StorageType storageType);

    UserSettingValue[] getOptions(UserSettingKey userSettingKey);

    Parameters getParameters();

    boolean isLimitForSizeOrDuration();

    void prepare(Context context);

    void register(UserSettingApplicable userSettingApplicable);

    void release();

    void resetTempParameters();

    void set(UserSettingValue userSettingValue);

    void setExtensionValue(UserSettingKey userSettingKey, ExtensionData extensionData);

    void setFloat(UserSettingKey userSettingKey, float f);

    void setInt(UserSettingKey userSettingKey, int i);
}
