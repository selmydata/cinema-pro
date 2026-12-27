package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.util.BufferReader;
import com.sonyericsson.album.video.player.subtitle.cff.util.ValueReader;
import java.io.EOFException;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.text.ParseException;

/* JADX INFO: loaded from: classes.dex */
public final class TrackBox {
    private static final int BOX_HEADER_SIZE = 8;
    private static final String TRACK_HEADER_BOX = "tkhd";
    private final TrackHeaderBox mTkhdBox;

    public TrackHeaderBox getTkhdBox() {
        return this.mTkhdBox;
    }

    private TrackBox(TrackHeaderBox trackHeaderBox) {
        this.mTkhdBox = trackHeaderBox;
    }

    static TrackBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        TrackHeaderBox trackHeaderBox = null;
        long j2 = 0;
        while (j2 < j) {
            try {
                ByteBuffer buffer = BufferReader.readBuffer(fileChannel, 8L);
                long uInt32 = ValueReader.readUInt32(buffer);
                if (uInt32 <= 0) {
                    throw new ParseException("Box size is cannot read!", (int) (fileChannel.position() - 8));
                }
                long j3 = uInt32 - 8;
                j2 += uInt32;
                if (ValueReader.readFourCC(buffer).equals(TRACK_HEADER_BOX)) {
                    trackHeaderBox = TrackHeaderBox.parse(fileChannel, j3);
                } else {
                    fileChannel.position(fileChannel.position() + j3);
                }
            } catch (EOFException unused) {
            }
        }
        if (trackHeaderBox == null) {
            throw new ParseException("Mandatory boxes are not found!", (int) j);
        }
        return new TrackBox(trackHeaderBox);
    }
}
