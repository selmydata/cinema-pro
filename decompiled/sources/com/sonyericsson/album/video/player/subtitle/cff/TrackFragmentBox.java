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
public final class TrackFragmentBox {
    private static final int BOX_HEADER_SIZE = 8;
    private static final String SUB_SAMPLE_INFORMATION_BOX = "subs";
    private static final String TRACK_FRAGMENT_BASE_MEDIA_DECODE_TIME_BOX = "tfdt";
    private static final String TRACK_FRAGMENT_RUN_BOX = "trun";
    private final ByteBuffer mSubsBox;
    private final TrackFragmentBaseMediaDecodeTimeBox mTfdtBox;
    private final List<TrackFragmentRunBox> mTrunBox;

    public TrackFragmentBaseMediaDecodeTimeBox getTfdtBox() {
        return this.mTfdtBox;
    }

    public List<TrackFragmentRunBox> getTrunBox() {
        return this.mTrunBox;
    }

    public ByteBuffer getSubsBox() {
        return this.mSubsBox;
    }

    private TrackFragmentBox(TrackFragmentBaseMediaDecodeTimeBox trackFragmentBaseMediaDecodeTimeBox, List<TrackFragmentRunBox> list, ByteBuffer byteBuffer) {
        this.mTfdtBox = trackFragmentBaseMediaDecodeTimeBox;
        this.mTrunBox = list;
        this.mSubsBox = byteBuffer;
    }

    static TrackFragmentBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        ArrayList arrayList = new ArrayList();
        TrackFragmentBaseMediaDecodeTimeBox trackFragmentBaseMediaDecodeTimeBox = null;
        long j2 = 0;
        ByteBuffer buffer = null;
        while (j2 < j) {
            try {
                ByteBuffer buffer2 = BufferReader.readBuffer(fileChannel, 8L);
                long uInt32 = ValueReader.readUInt32(buffer2);
                if (uInt32 <= 0) {
                    throw new ParseException("Box size is cannot read!", (int) (fileChannel.position() - 8));
                }
                String fourCC = ValueReader.readFourCC(buffer2);
                long j3 = uInt32 - 8;
                j2 += uInt32;
                if (fourCC.equals(TRACK_FRAGMENT_BASE_MEDIA_DECODE_TIME_BOX)) {
                    trackFragmentBaseMediaDecodeTimeBox = TrackFragmentBaseMediaDecodeTimeBox.parse(fileChannel, j3);
                } else if (fourCC.equals(TRACK_FRAGMENT_RUN_BOX)) {
                    arrayList.add(TrackFragmentRunBox.parse(fileChannel, j3));
                } else if (fourCC.equals(SUB_SAMPLE_INFORMATION_BOX)) {
                    buffer = BufferReader.readBuffer(fileChannel, j3);
                } else {
                    fileChannel.position(fileChannel.position() + j3);
                }
            } catch (EOFException unused) {
            }
        }
        return new TrackFragmentBox(trackFragmentBaseMediaDecodeTimeBox, arrayList, buffer);
    }
}
