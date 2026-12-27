package com.sonyericsson.mediaproxy.content.genie;

import com.sonyericsson.mediaproxy.content.Capability;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class GenieCapability implements Capability {
    private static final int[] ROOT_FILTER = {0, 1, 2, 3, 4, 5, 6, 7, 8};

    @Override // com.sonyericsson.mediaproxy.content.Capability
    public boolean isSyncLyricsSupported() {
        return true;
    }

    @Override // com.sonyericsson.mediaproxy.content.Capability
    public int[] getRootFilter() {
        int[] iArr = ROOT_FILTER;
        return Arrays.copyOf(iArr, iArr.length);
    }
}
