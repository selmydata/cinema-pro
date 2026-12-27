package com.sonyericsson.album.video.player.subtitle.cff.util;

import java.io.EOFException;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.ReadableByteChannel;

/* JADX INFO: loaded from: classes.dex */
public final class BufferReader {
    private BufferReader() {
    }

    public static ByteBuffer readBuffer(ReadableByteChannel readableByteChannel, long j) throws IOException {
        int i;
        if (readableByteChannel == null || j < 0) {
            throw new IllegalArgumentException("Args cannot be null");
        }
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate((int) j);
        int iRemaining = byteBufferAllocate.remaining();
        int i2 = 0;
        do {
            i = readableByteChannel.read(byteBufferAllocate);
            if (-1 == i) {
                break;
            }
            i2 += i;
        } while (i2 != iRemaining);
        if (i == -1) {
            throw new EOFException("End of file");
        }
        byteBufferAllocate.rewind();
        if (byteBufferAllocate.capacity() == j) {
            return byteBufferAllocate;
        }
        throw new IllegalStateException("Read buffer is incomplete");
    }
}
