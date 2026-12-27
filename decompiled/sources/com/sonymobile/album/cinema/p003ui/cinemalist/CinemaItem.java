package com.sonymobile.album.cinema.p003ui.cinemalist;

import android.net.Uri;
import android.text.TextUtils;
import com.sonymobile.album.cinema.p003ui.common.ComparableItem;
import com.sonymobile.album.cinema.p003ui.common.ContentItem;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;

/* JADX INFO: loaded from: classes.dex */
class CinemaItem extends ContentItem implements ComparableItem {
    public CinemaItem(long j, Uri uri, String str, String str2, String str3, String str4, String str5, long j2, long j3, int i, int i2, long j4, boolean z, ContentRecordSettingsItem contentRecordSettingsItem) {
        super(j, uri, str, str2, str3, str4, str5, j2, j3, i, i2, 0, j4, z, contentRecordSettingsItem);
    }

    @Override // java.lang.Comparable
    public int compareTo(ComparableItem comparableItem) {
        if (!(comparableItem instanceof CinemaItem)) {
            return 0;
        }
        CinemaItem cinemaItem = (CinemaItem) comparableItem;
        int iCompare = Long.compare(cinemaItem.dateTaken, this.dateTaken);
        return iCompare != 0 ? iCompare : this.displayName.compareTo(cinemaItem.displayName);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.ComparableItem
    public boolean isSameContentOf(ComparableItem comparableItem) {
        if (!(comparableItem instanceof CinemaItem)) {
            return false;
        }
        CinemaItem cinemaItem = (CinemaItem) comparableItem;
        return TextUtils.equals(this.displayName, cinemaItem.displayName) && this.flagged == cinemaItem.flagged;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.ComparableItem
    public boolean isSameItemOf(ComparableItem comparableItem) {
        if (comparableItem instanceof CinemaItem) {
            return TextUtils.equals(this.displayName, ((CinemaItem) comparableItem).displayName);
        }
        return false;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.ComparableItem
    public boolean isSameTypeOf(ComparableItem comparableItem) {
        return comparableItem instanceof CinemaItem;
    }
}
