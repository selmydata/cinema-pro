package com.sonymobile.cinemapro.configuration;

/* JADX INFO: loaded from: classes.dex */
public enum UserSettingSelectability {
    INVALID(false),
    FIXED(false),
    UNAVAILABLE(false),
    SELECTABLE(true),
    FORCE_CHANGED(true);

    public static final String TAG = "UserSettingSelectability";
    private final boolean mIsUpdatable;

    UserSettingSelectability(boolean z) {
        this.mIsUpdatable = z;
    }

    public boolean isUpdatable() {
        return this.mIsUpdatable;
    }

    public static UserSettingSelectability getSelectability(int i) {
        if (i == 0) {
            return INVALID;
        }
        if (i == 1) {
            return FIXED;
        }
        return SELECTABLE;
    }
}
