package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.util.BufferReader;
import com.sonyericsson.album.video.player.subtitle.cff.util.ValueReader;
import java.io.EOFException;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class MovieFragmentBox {
    private static final int BOX_HEADER_SIZE = 8;
    private static final String TRACK_FRAGMENT_BOX = "traf";
    private final List<TrackFragmentBox> mTrafBox;

    public List<TrackFragmentBox> getTrafBox() {
        return this.mTrafBox;
    }

    private MovieFragmentBox(List<TrackFragmentBox> list) {
        this.mTrafBox = list;
    }

    static MovieFragmentBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        ArrayList arrayList = new ArrayList();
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
                if (ValueReader.readFourCC(buffer).equals(TRACK_FRAGMENT_BOX)) {
                    arrayList.add(TrackFragmentBox.parse(fileChannel, j3));
                } else {
                    fileChannel.position(fileChannel.position() + j3);
                }
            } catch (EOFException unused) {
            }
        }
        return new MovieFragmentBox(arrayList);
    }
}
