package com.sonymobile.cinemapro.common.util.storage;

import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: GrantCheckResult.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\b\u0005\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002j\u0002\b\u0003j\u0002\b\u0004j\u0002\b\u0005¨\u0006\u0006"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/storage/GrantCheckResult;", "", "(Ljava/lang/String;I)V", "GRANTED", "UNGRANTED", "READ_ONLY", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public enum GrantCheckResult {
    GRANTED,
    UNGRANTED,
    READ_ONLY;

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());

    public static EnumEntries<GrantCheckResult> getEntries() {
        return $ENTRIES;
    }
}
