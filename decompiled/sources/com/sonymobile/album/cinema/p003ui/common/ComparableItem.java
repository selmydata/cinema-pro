package com.sonymobile.album.cinema.p003ui.common;

/* JADX INFO: loaded from: classes.dex */
public interface ComparableItem extends Comparable<ComparableItem> {
    boolean isSameContentOf(ComparableItem comparableItem);

    boolean isSameItemOf(ComparableItem comparableItem);

    boolean isSameTypeOf(ComparableItem comparableItem);
}
