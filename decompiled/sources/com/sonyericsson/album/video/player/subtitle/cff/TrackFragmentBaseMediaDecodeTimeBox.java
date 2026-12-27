package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.util.BufferReader;
import com.sonyericsson.album.video.player.subtitle.cff.util.ValueReader;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.text.ParseException;

/* JADX INFO: loaded from: classes.dex */
public final class TrackFragmentBaseMediaDecodeTimeBox {
    private final long mBaseMediaDecodeTime;
    private final int mFlags;
    private final int mVersion;

    public int getVersion() {
        return this.mVersion;
    }

    public int getFlags() {
        return this.mFlags;
    }

    public long getBaseMediaDecodeTime() {
        return this.mBaseMediaDecodeTime;
    }

    private TrackFragmentBaseMediaDecodeTimeBox(int i, int i2, long j) {
        this.mVersion = i;
        this.mFlags = i2;
        this.mBaseMediaDecodeTime = j;
    }

    static TrackFragmentBaseMediaDecodeTimeBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        long uInt32;
        ByteBuffer buffer = BufferReader.readBuffer(fileChannel, j);
        int uInt8 = ValueReader.readUInt8(buffer);
        int uInt24 = ValueReader.readUInt24(buffer);
        if (uInt8 == 1) {
            uInt32 = ValueReader.readUInt64(buffer);
        } else {
            uInt32 = ValueReader.readUInt32(buffer);
        }
        if (buffer.position() < j) {
            throw new ParseException("Mandatory boxes are not found!", (int) j);
        }
        return new TrackFragmentBaseMediaDecodeTimeBox(uInt8, uInt24, uInt32);
    }
}
