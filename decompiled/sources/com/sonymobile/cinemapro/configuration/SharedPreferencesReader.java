package com.sonymobile.cinemapro.configuration;

import android.content.SharedPreferences;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class SharedPreferencesReader {
    public static final String TAG = "SharedPreferencesReader";
    private SharedPreferences mPreferences;

    public SharedPreferencesReader(SharedPreferences sharedPreferences) {
        this.mPreferences = sharedPreferences;
    }

    public Map<String, String> readStringMap(List<?> list, String str) {
        HashMap map = new HashMap();
        if (this.mPreferences != null) {
            for (Object obj : list) {
                String string = this.mPreferences.getString(str + obj.toString(), null);
                if (string != null) {
                    map.put(obj.toString(), string);
                }
            }
        }
        return map;
    }

    public String readString(String str, String str2) {
        SharedPreferences sharedPreferences = this.mPreferences;
        return sharedPreferences == null ? str2 : sharedPreferences.getString(str, str2);
    }

    public boolean readBoolean(String str, boolean z) {
        SharedPreferences sharedPreferences = this.mPreferences;
        return sharedPreferences == null ? z : sharedPreferences.getBoolean(str, z);
    }

    public int readInt(String str, int i) {
        SharedPreferences sharedPreferences = this.mPreferences;
        return sharedPreferences == null ? i : sharedPreferences.getInt(str, i);
    }

    public Long readLong(String str, long j) {
        SharedPreferences sharedPreferences = this.mPreferences;
        if (sharedPreferences == null) {
            return Long.valueOf(j);
        }
        return Long.valueOf(sharedPreferences.getLong(str, j));
    }
}
