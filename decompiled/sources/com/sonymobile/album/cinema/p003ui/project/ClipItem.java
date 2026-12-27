package com.sonymobile.album.cinema.p003ui.project;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import com.sonymobile.album.cinema.common.app.LazyLoader;
import com.sonymobile.album.cinema.common.app.LazyLoaderManager;
import com.sonymobile.album.cinema.p003ui.common.ComparableItem;
import com.sonymobile.album.cinema.p003ui.common.ContentItem;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;

/* JADX INFO: loaded from: classes.dex */
class ClipItem extends ContentItem implements ComparableItem {
    public String captureRate;

    public ClipItem(long j, Uri uri, String str, String str2, String str3, String str4, String str5, long j2, long j3, int i, int i2, long j4, boolean z, String str6, ContentRecordSettingsItem contentRecordSettingsItem) {
        super(j, uri, str, str2, str3, str4, str5, j2, j3, i, i2, 0, j4, z, contentRecordSettingsItem);
        this.captureRate = str6;
    }

    @Override // java.lang.Comparable
    public int compareTo(ComparableItem comparableItem) {
        if (!(comparableItem instanceof ClipItem)) {
            return 0;
        }
        ClipItem clipItem = (ClipItem) comparableItem;
        int iCompare = Long.compare(clipItem.dateTaken, this.dateTaken);
        return iCompare != 0 ? iCompare : clipItem.displayName.compareTo(this.displayName);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.ComparableItem
    public boolean isSameContentOf(ComparableItem comparableItem) {
        if (!(comparableItem instanceof ClipItem)) {
            return false;
        }
        ClipItem clipItem = (ClipItem) comparableItem;
        return TextUtils.equals(this.displayName, clipItem.displayName) && this.flagged == clipItem.flagged;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.ComparableItem
    public boolean isSameItemOf(ComparableItem comparableItem) {
        if (comparableItem instanceof ClipItem) {
            return TextUtils.equals(this.displayName, ((ClipItem) comparableItem).displayName);
        }
        return false;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.ComparableItem
    public boolean isSameTypeOf(ComparableItem comparableItem) {
        return comparableItem instanceof ClipItem;
    }

    public CaptureRateLoader createCaptureRateLoader(Context context) {
        return new CaptureRateLoader(context, this);
    }

    public String getCaptureRateCacheKey() {
        return this.f170id + Constants.CINEMA_FILENAME_SEPARATOR + getContentKey();
    }

    public void loadCaptureRate(LazyLoaderManager lazyLoaderManager, LazyLoader<ClipItem> lazyLoader, LazyLoaderManager.LazyLoaderCallbacks<ClipItem> lazyLoaderCallbacks, String str) {
        lazyLoaderManager.submit(str + getCaptureRateCacheKey(), lazyLoader, lazyLoaderCallbacks);
    }
}
