package com.sonymobile.album.cinema.p003ui.common;

import android.net.Uri;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;

/* JADX INFO: loaded from: classes.dex */
public class ContentItem {
    public final ContentRecordSettingsItem contentRecordSettingsItem;
    public final long dateModified;
    public final long dateTaken;
    public final String displayName;
    public final long duration;
    public final boolean flagged;
    public final int height;

    /* JADX INFO: renamed from: id */
    public final long f170id;
    public final String mimeType;
    public final int orientation;
    public final String relativePath;
    public final String title;
    public final Uri uri;
    public final String volumeName;
    public final int width;

    public ContentItem(long j, Uri uri, String str, String str2, String str3, String str4, String str5, long j2, long j3, int i, int i2, int i3, long j4, boolean z, ContentRecordSettingsItem contentRecordSettingsItem) {
        this.f170id = j;
        this.uri = uri;
        this.volumeName = str;
        this.relativePath = str2;
        this.displayName = str3;
        this.mimeType = str4;
        this.title = str5;
        this.dateTaken = j2;
        this.dateModified = j3;
        this.width = i;
        this.height = i2;
        this.orientation = i3;
        this.duration = j4;
        this.flagged = z;
        this.contentRecordSettingsItem = contentRecordSettingsItem;
    }

    public String getContentKey() {
        return this.uri.getPath();
    }
}
