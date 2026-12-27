package com.sonymobile.cinemapro.preference;

import android.content.Context;
import android.content.SharedPreferences;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CinemaProPreferences {
    private static final String PREFERENCE_NAME = "cinema_pro_preferences";
    private final SharedPreferences mPreferences;
    private SharedPreferences.Editor mPreferencesEditor;

    public CinemaProPreferences(Context context) {
        this.mPreferences = context.getSharedPreferences(PREFERENCE_NAME, 0);
    }

    public String getString(String str, String str2) {
        try {
            return this.mPreferences.getString(str, str2);
        } catch (ClassCastException unused) {
            CamLog.m79e("Invalid type for string. key : " + str);
            return str2;
        }
    }

    public void setString(String str, String str2) {
        getEditor().putString(str, str2);
    }

    public int getInt(String str, int i) {
        try {
            return this.mPreferences.getInt(str, i);
        } catch (ClassCastException unused) {
            CamLog.m79e("Invalid type for int. key : " + str);
            return i;
        }
    }

    public void setInt(String str, int i) {
        getEditor().putInt(str, i);
    }

    public float getFloat(String str, float f) {
        try {
            return this.mPreferences.getFloat(str, f);
        } catch (ClassCastException unused) {
            CamLog.m79e("Invalid type for float. key : " + str);
            return f;
        }
    }

    public void setFloat(String str, float f) {
        getEditor().putFloat(str, f);
    }

    public boolean getBoolean(String str, boolean z) {
        try {
            return this.mPreferences.getBoolean(str, z);
        } catch (ClassCastException unused) {
            CamLog.m79e("Invalid type for boolean. key : " + str);
            return z;
        }
    }

    public void setBoolean(String str, boolean z) {
        getEditor().putBoolean(str, z);
    }

    public void apply() {
        getEditor().apply();
    }

    public void remove(String str) {
        getEditor().remove(str);
    }

    public Map<String, ?> getAll() {
        return this.mPreferences.getAll();
    }

    private SharedPreferences.Editor getEditor() {
        if (this.mPreferencesEditor == null) {
            this.mPreferencesEditor = this.mPreferences.edit();
        }
        return this.mPreferencesEditor;
    }
}
