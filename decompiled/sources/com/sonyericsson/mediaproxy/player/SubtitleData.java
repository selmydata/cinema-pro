package com.sonyericsson.mediaproxy.player;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class SubtitleData {
    private final byte[] mData;
    private final long mDurationUs;
    private final long mStartTimeUs;
    private final int mTrackIndex;

    public SubtitleData(int i, long j, long j2, byte[] bArr, int i2) {
        if (bArr == null || i2 <= 0) {
            throw new IllegalArgumentException("SubtitleData must not be null or empty!");
        }
        this.mTrackIndex = i;
        this.mStartTimeUs = j;
        this.mDurationUs = j2;
        this.mData = Arrays.copyOf(bArr, i2);
    }

    public int getTrackIndex() {
        return this.mTrackIndex;
    }

    public long getStartTimeUs() {
        return this.mStartTimeUs;
    }

    public long getDurationUs() {
        return this.mDurationUs;
    }

    public byte[] getData() {
        byte[] bArr = this.mData;
        return Arrays.copyOf(bArr, bArr.length);
    }
}
