package com.sonymobile.cinemapro.common.util.media;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;

/* JADX INFO: compiled from: CinemaMediaItemData.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\u0018\u00002\u00020\u0001B)\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0006R\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\nR\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\b\"\u0004\b\f\u0010\nR\u001c\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\b\"\u0004\b\u000e\u0010\n¨\u0006\u000f"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;", "", "volumeName", "", "relativePath", "displayName", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getDisplayName", "()Ljava/lang/String;", "setDisplayName", "(Ljava/lang/String;)V", "getRelativePath", "setRelativePath", "getVolumeName", "setVolumeName", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class CinemaMediaItemData {
    private String displayName;
    private String relativePath;
    private String volumeName;

    public CinemaMediaItemData() {
        this(null, null, null, 7, null);
    }

    public CinemaMediaItemData(String str, String str2, String str3) {
        this.volumeName = str;
        this.relativePath = str2;
        this.displayName = str3;
    }

    public /* synthetic */ CinemaMediaItemData(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3);
    }

    public final String getVolumeName() {
        return this.volumeName;
    }

    public final void setVolumeName(String str) {
        this.volumeName = str;
    }

    public final String getRelativePath() {
        return this.relativePath;
    }

    public final void setRelativePath(String str) {
        this.relativePath = str;
    }

    public final String getDisplayName() {
        return this.displayName;
    }

    public final void setDisplayName(String str) {
        this.displayName = str;
    }
}
