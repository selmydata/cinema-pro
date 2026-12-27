package com.sonyericsson.album.video.player.subtitle.cff.util;

import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public class BitReader {
    private final ByteBuffer mBuffer;
    private final int mInitialPos;
    private int mPosition;

    public BitReader(ByteBuffer byteBuffer) {
        if (byteBuffer == null) {
            throw new IllegalArgumentException("buffer cannot be null");
        }
        this.mBuffer = byteBuffer;
        this.mInitialPos = byteBuffer.position();
        this.mPosition = 0;
    }

    public int readBits(int i) {
        int bits;
        int i2 = this.mBuffer.get(this.mInitialPos + (this.mPosition / 8));
        if (i2 < 0) {
            i2 += 256;
        }
        int i3 = this.mPosition;
        int i4 = 8 - (i3 % 8);
        if (i <= i4) {
            bits = ((i2 << (i3 % 8)) & 255) >> ((i3 % 8) + (i4 - i));
            this.mPosition = i3 + i;
        } else {
            int i5 = i - i4;
            bits = (readBits(i4) << i5) + readBits(i5);
        }
        this.mBuffer.position(this.mInitialPos + ((int) Math.ceil(((double) this.mPosition) / 8.0d)));
        return bits;
    }
}
