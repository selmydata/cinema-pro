package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.util.BufferReader;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;

/* JADX INFO: loaded from: classes.dex */
final class MediaDataBox {
    private final long mOffset;
    private final long mSize;

    private MediaDataBox(long j, long j2) {
        this.mOffset = j;
        this.mSize = j2;
    }

    long getOffset() {
        return this.mOffset;
    }

    long getSize() {
        return this.mSize;
    }

    ByteBuffer getData(FileChannel fileChannel) throws IOException {
        fileChannel.position(this.mOffset);
        return BufferReader.readBuffer(fileChannel, this.mSize);
    }

    static MediaDataBox parse(FileChannel fileChannel, long j) throws IOException {
        return new MediaDataBox(fileChannel.position(), j);
    }
}
