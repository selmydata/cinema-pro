package com.sonymobile.album.cinema.common.util;

/* JADX INFO: loaded from: classes.dex */
public class Flags {
    private static int calc(int i, int i2, int i3) {
        return (i & (~i3)) | (i2 & i3);
    }

    public static int add(int i, int i2) {
        return calc(i, i2, i2);
    }

    public static int clear(int i, int i2) {
        return calc(i, 0, i2);
    }
}
