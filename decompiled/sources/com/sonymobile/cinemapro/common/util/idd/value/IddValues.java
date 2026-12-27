package com.sonymobile.cinemapro.common.util.idd.value;

import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
public class IddValues {
    public static <T> String toString(T t, T t2) {
        return t != null ? t.toString() : t2.toString();
    }

    public static <E extends Enum<E>> E valueOf(Class<E> cls, String str) {
        return (E) valueOf(cls, str, null);
    }

    public static <E extends Enum<E>> E valueOf(String str, E e) {
        return (E) valueOf(e.getDeclaringClass(), str, e);
    }

    public static <E extends Enum<E>> E valueOf(Class<E> cls, String str, E e) {
        if (str == null) {
            if (CamLog.DEBUG) {
                CamLog.m85w("IddValues#valueOf: value is null.");
            }
            return e;
        }
        try {
            return (E) Enum.valueOf(cls, str);
        } catch (IllegalArgumentException unused) {
            if (CamLog.DEBUG) {
                CamLog.m85w("IddValues#valueOf: value is illegal.");
            }
            return e;
        }
    }
}
