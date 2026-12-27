package com.sonyericsson.album.video.common;

import android.text.TextUtils;
import java.util.Locale;
import java.util.MissingResourceException;

/* JADX INFO: loaded from: classes.dex */
public class Language {
    public static final String UNDEFINED_LANGUAGE_CODE = "und";

    public static String getISO3Code() {
        try {
            return Locale.getDefault().getISO3Language();
        } catch (MissingResourceException unused) {
            Logger.m70w("Cannot get getISO3Language()");
            return null;
        }
    }

    public static String convertToLanguageNameFromIso3(String str) {
        String displayLanguage = new Locale(str).getDisplayLanguage();
        return !TextUtils.isEmpty(displayLanguage) ? displayLanguage : str;
    }
}
