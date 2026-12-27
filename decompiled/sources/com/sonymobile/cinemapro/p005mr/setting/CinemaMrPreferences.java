package com.sonymobile.cinemapro.p005mr.setting;

import android.content.Context;
import android.content.SharedPreferences;
import com.google.gson.Gson;
import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
public class CinemaMrPreferences {
    public static final Long INVALID_SAVED_TIME = -1L;
    private static final String KEY_SUFFIX_CAMERA = "_camera";
    private static final String KEY_SUFFIX_COMMON = "_common";
    private static final String KEY_SUFFIX_TIME = "_saved_time";
    private static final String PREFERENCE_NAME_CINEMA_MR_SETTING = "mr_preferences";
    private SharedPreferences.Editor mEditor;
    private final Gson mGson = new Gson();
    private final boolean mIsAutoApply;
    private final SharedPreferences mPreferences;

    CinemaMrPreferences(Context context, boolean z) {
        this.mPreferences = context.getSharedPreferences(PREFERENCE_NAME_CINEMA_MR_SETTING, 0);
        this.mIsAutoApply = z;
    }

    MrCameraSettings getMrCameraSettings(SlotItem slotItem) {
        SharedPreferences sharedPreferences = this.mPreferences;
        if (sharedPreferences == null) {
            return null;
        }
        return ((MrCameraSettings) this.mGson.fromJson(getString(sharedPreferences, slotItem.name() + KEY_SUFFIX_CAMERA, this.mGson.toJson(new MrCameraSettings().checkNullToDefault())), MrCameraSettings.class)).checkNullToDefault();
    }

    MrCommonSettings getMrCommonSettings(SlotItem slotItem) {
        SharedPreferences sharedPreferences = this.mPreferences;
        if (sharedPreferences == null) {
            return null;
        }
        return ((MrCommonSettings) this.mGson.fromJson(getString(sharedPreferences, slotItem.name() + KEY_SUFFIX_COMMON, this.mGson.toJson(new MrCommonSettings().checkNullToDefault())), MrCommonSettings.class)).checkNullToDefault();
    }

    void setMrCameraSettings(SlotItem slotItem, MrCameraSettings mrCameraSettings) {
        setString(this.mPreferences, slotItem.name() + KEY_SUFFIX_CAMERA, this.mGson.toJson(mrCameraSettings));
    }

    void setMrCommonSettings(SlotItem slotItem, MrCommonSettings mrCommonSettings) {
        setString(this.mPreferences, slotItem.name() + KEY_SUFFIX_COMMON, this.mGson.toJson(mrCommonSettings));
    }

    long getSavedTime(SlotItem slotItem) {
        return getLong(this.mPreferences, slotItem.name() + KEY_SUFFIX_TIME, INVALID_SAVED_TIME.longValue());
    }

    void setSavedTime(SlotItem slotItem, Long l) {
        setLong(this.mPreferences, slotItem.name() + KEY_SUFFIX_TIME, l.longValue());
    }

    private void setString(SharedPreferences sharedPreferences, String str, String str2) {
        getEditor(sharedPreferences).putString(str, str2);
        if (this.mIsAutoApply) {
            apply();
        }
    }

    private String getString(SharedPreferences sharedPreferences, String str, String str2) {
        try {
            return sharedPreferences.getString(str, str2);
        } catch (ClassCastException unused) {
            CamLog.m79e("Invalid type for string. key : " + str);
            return str2;
        }
    }

    private long getLong(SharedPreferences sharedPreferences, String str, long j) {
        try {
            return sharedPreferences.getLong(str, j);
        } catch (ClassCastException unused) {
            CamLog.m79e("Invalid type for long. key : " + str);
            return j;
        }
    }

    private void setLong(SharedPreferences sharedPreferences, String str, long j) {
        getEditor(sharedPreferences).putLong(str, j);
        if (this.mIsAutoApply) {
            getEditor(sharedPreferences).apply();
        }
    }

    private SharedPreferences.Editor getEditor(SharedPreferences sharedPreferences) {
        if (this.mEditor == null) {
            this.mEditor = sharedPreferences.edit();
        }
        return this.mEditor;
    }

    void apply() {
        getEditor(this.mPreferences).apply();
    }
}
