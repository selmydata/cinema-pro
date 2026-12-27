package com.sonymobile.cinemapro.util.capability;

import android.content.SharedPreferences;
import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
public abstract class CapabilityItem<T> {
    public static final String TAG = "CapabilityItem";
    private final String mName;
    private final T mValue;

    abstract T getDefaultValue();

    T read(SharedPreferences sharedPreferences, String str) {
        return null;
    }

    void write(SharedPreferences.Editor editor) {
    }

    CapabilityItem(String str, T t) {
        this.mName = str;
        this.mValue = t;
        if (CamLog.VERBOSE) {
            CamLog.m77d(str, " value: " + t);
        }
    }

    CapabilityItem(String str, SharedPreferences sharedPreferences) {
        this.mName = str;
        this.mValue = read(sharedPreferences, str);
    }

    public final String getName() {
        return this.mName;
    }

    public final T get() {
        T t = this.mValue;
        return t == null ? getDefaultValue() : t;
    }
}
