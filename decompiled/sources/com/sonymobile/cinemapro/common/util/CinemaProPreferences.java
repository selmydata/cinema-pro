package com.sonymobile.cinemapro.common.util;

import android.content.Context;
import android.content.SharedPreferences;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class CinemaProPreferences {
    private static final String CINEMAPRO_PREFERENCES_NAME = "cinema_pro_preferences";
    private static final String KEY_ACCEPT_CTA_PRIVACY_POLICY = "accept_cta_privacy_policy";
    private static final String LAST_PROJECT_NAME = "last_project_name";
    private static final String LAST_STORAGE_TYPE = "last_storage_type";

    public static void setLastProjectName(Context context, String str) {
        getCinemaProPreferences(context).edit().putString(LAST_PROJECT_NAME, str).apply();
    }

    public static String getLastProjectName(Context context) {
        return getCinemaProPreferences(context).getString(LAST_PROJECT_NAME, null);
    }

    public static void setLastStorageType(Context context, StorageType storageType) {
        getCinemaProPreferences(context).edit().putString(LAST_STORAGE_TYPE, storageType.name()).apply();
    }

    public static StorageType getLastStorageType(Context context) {
        return Objects.equals(getCinemaProPreferences(context).getString(LAST_STORAGE_TYPE, StorageType.INTERNAL.name()), StorageType.INTERNAL.name()) ? StorageType.INTERNAL : StorageType.EXTERNAL_CARD;
    }

    private static SharedPreferences getCinemaProPreferences(Context context) {
        return context.getSharedPreferences(CINEMAPRO_PREFERENCES_NAME, 0);
    }

    public static boolean getPrivacyPolicyValue(Context context) {
        return getCinemaProPreferences(context).getBoolean("accept_cta_privacy_policy", true);
    }
}
