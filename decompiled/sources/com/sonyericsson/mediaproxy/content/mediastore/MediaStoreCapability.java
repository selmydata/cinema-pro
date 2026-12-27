package com.sonyericsson.mediaproxy.content.mediastore;

import com.sonyericsson.mediaproxy.content.Capability;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class MediaStoreCapability implements Capability {
    private static final int[] ROOT_FILTER = {0, 1, 2, 6};

    @Override // com.sonyericsson.mediaproxy.content.Capability
    public boolean isSyncLyricsSupported() {
        return false;
    }

    @Override // com.sonyericsson.mediaproxy.content.Capability
    public int[] getRootFilter() {
        int[] iArr = ROOT_FILTER;
        return Arrays.copyOf(iArr, iArr.length);
    }
}
