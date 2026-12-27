package com.sonymobile.album.cinema.p003ui.common;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class ScreenGrabItem implements ComparableItem {

    /* JADX INFO: renamed from: id */
    public final long f171id;
    public final String latestScreenGrabDisplayName;
    public final int latestScreenGrabOrientation;
    public final int numberOfScreenGrabs;
    public final String screenGrabRelativePath;
    public final String screenGrabVolumeName;

    public ScreenGrabItem(long j, String str, int i, int i2, String str2, String str3) {
        this.f171id = j;
        this.latestScreenGrabDisplayName = str;
        this.latestScreenGrabOrientation = i;
        this.numberOfScreenGrabs = i2;
        this.screenGrabVolumeName = str2;
        this.screenGrabRelativePath = str3;
    }

    @Override // java.lang.Comparable
    public int compareTo(ComparableItem comparableItem) {
        if (comparableItem instanceof ScreenGrabItem) {
            return this.screenGrabRelativePath.compareTo(((ScreenGrabItem) comparableItem).screenGrabRelativePath);
        }
        return 0;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.ComparableItem
    public boolean isSameContentOf(ComparableItem comparableItem) {
        if (!(comparableItem instanceof ScreenGrabItem)) {
            return false;
        }
        ScreenGrabItem screenGrabItem = (ScreenGrabItem) comparableItem;
        return TextUtils.equals(this.latestScreenGrabDisplayName, screenGrabItem.latestScreenGrabDisplayName) && this.latestScreenGrabOrientation == screenGrabItem.latestScreenGrabOrientation;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.ComparableItem
    public boolean isSameItemOf(ComparableItem comparableItem) {
        if (comparableItem instanceof ScreenGrabItem) {
            return TextUtils.equals(this.screenGrabRelativePath, ((ScreenGrabItem) comparableItem).screenGrabRelativePath);
        }
        return false;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.ComparableItem
    public boolean isSameTypeOf(ComparableItem comparableItem) {
        return comparableItem instanceof ScreenGrabItem;
    }
}
