package com.sonymobile.album.cinema.p003ui.screengrab;

import android.net.Uri;
import com.sonymobile.album.cinema.p003ui.common.ContentItem;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;

/* JADX INFO: loaded from: classes.dex */
class ScreenGrabItem extends ContentItem {
    public final long dateAdded;
    public final int size;

    public ScreenGrabItem(long j, Uri uri, String str, String str2, String str3, String str4, String str5, long j2, long j3, long j4, int i, int i2, int i3, int i4, boolean z, ContentRecordSettingsItem contentRecordSettingsItem) {
        super(j, uri, str, str2, str3, str4, str5, j2, j4, i, i2, i4, 0L, z, contentRecordSettingsItem);
        this.dateAdded = j3;
        this.size = i3;
    }
}
