package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.util.BufferReader;
import com.sonyericsson.album.video.player.subtitle.cff.util.ValueReader;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.text.ParseException;

/* JADX INFO: loaded from: classes.dex */
public final class MovieFragmentRandomAccessOffsetBox {
    private final int mFlags;
    private final long mSize;
    private final int mVersion;

    public int getVersion() {
        return this.mVersion;
    }

    public int getFlags() {
        return this.mFlags;
    }

    public long getSize() {
        return this.mSize;
    }

    private MovieFragmentRandomAccessOffsetBox(int i, int i2, long j) {
        this.mVersion = i;
        this.mFlags = i2;
        this.mSize = j;
    }

    static MovieFragmentRandomAccessOffsetBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        ByteBuffer buffer = BufferReader.readBuffer(fileChannel, j);
        int uInt8 = ValueReader.readUInt8(buffer);
        int uInt24 = ValueReader.readUInt24(buffer);
        long uInt32 = ValueReader.readUInt32(buffer);
        if (buffer.position() < j) {
            throw new ParseException("Mandatory boxes are not found!", (int) j);
        }
        return new MovieFragmentRandomAccessOffsetBox(uInt8, uInt24, uInt32);
    }
}
