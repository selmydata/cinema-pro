package com.sonymobile.cinemapro.common.util.storage;

import com.sonymobile.cinemapro.util.capability.CameraStaticParameters;
import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: StorageType.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\t\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0017\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nj\u0002\b\u000bj\u0002\b\fj\u0002\b\r¨\u0006\u000e"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/storage/StorageType;", "", "tag", "", "tabIndex", "", "(Ljava/lang/String;ILjava/lang/String;I)V", "getTabIndex", "()I", "getTag", "()Ljava/lang/String;", "INTERNAL", "EXTERNAL_CARD", CameraStaticParameters.SENSOR_NAME_UNKNOWN, "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public enum StorageType {
    INTERNAL("internal", 0),
    EXTERNAL_CARD("external_sd", 1),
    UNKNOWN("", -1);

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
    private final int tabIndex;
    private final String tag;

    public static EnumEntries<StorageType> getEntries() {
        return $ENTRIES;
    }

    StorageType(String str, int i) {
        this.tag = str;
        this.tabIndex = i;
    }

    public final int getTabIndex() {
        return this.tabIndex;
    }

    public final String getTag() {
        return this.tag;
    }
}
