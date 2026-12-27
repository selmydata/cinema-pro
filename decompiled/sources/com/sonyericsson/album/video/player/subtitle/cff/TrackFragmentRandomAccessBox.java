package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.entries.TrackFragmentRandomAccessBoxEntry;
import com.sonyericsson.album.video.player.subtitle.cff.util.BufferReader;
import com.sonyericsson.album.video.player.subtitle.cff.util.ValueReader;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class TrackFragmentRandomAccessBox {
    private static final int LENGTH_SIZE_OF_SAMPLE_NUM = 3;
    private static final int LENGTH_SIZE_OF_TRAF_NUM = 63;
    private static final int LENGTH_SIZE_OF_TRUN_NUM = 12;
    private final List<TrackFragmentRandomAccessBoxEntry> mEntries;
    private final int mFlags;
    private final int mLengthSizeOfSampleNum;
    private final int mLengthSizeOfTrafNum;
    private final int mLengthSizeOfTrunNum;
    private final long mTrackId;
    private final int mVersion;

    public int getVersion() {
        return this.mVersion;
    }

    public int getFlags() {
        return this.mFlags;
    }

    public long getTrackId() {
        return this.mTrackId;
    }

    public int getLengthSizeOfTrafNum() {
        return this.mLengthSizeOfTrafNum;
    }

    public int getLengthSizeOfTrunNum() {
        return this.mLengthSizeOfTrunNum;
    }

    public int getLengthSizeOfSampleNum() {
        return this.mLengthSizeOfSampleNum;
    }

    public long getNumberOfEntry() {
        return this.mEntries.size();
    }

    public List<TrackFragmentRandomAccessBoxEntry> getEntries() {
        return this.mEntries;
    }

    private TrackFragmentRandomAccessBox(int i, int i2, long j, int i3, int i4, int i5, List<TrackFragmentRandomAccessBoxEntry> list) {
        this.mVersion = i;
        this.mFlags = i2;
        this.mTrackId = j;
        this.mLengthSizeOfTrafNum = i3;
        this.mLengthSizeOfTrunNum = i4;
        this.mLengthSizeOfSampleNum = i5;
        this.mEntries = list;
    }

    static TrackFragmentRandomAccessBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        int i;
        long uInt32;
        long uInt33;
        ByteBuffer buffer = BufferReader.readBuffer(fileChannel, j);
        int uInt8 = ValueReader.readUInt8(buffer);
        int uInt24 = ValueReader.readUInt24(buffer);
        long uInt34 = ValueReader.readUInt32(buffer);
        long uInt35 = ValueReader.readUInt32(buffer);
        int i2 = (((int) (63 & uInt35)) >> 4) + 1;
        int i3 = (((int) (12 & uInt35)) >> 2) + 1;
        int i4 = ((int) (uInt35 & 3)) + 1;
        long uInt36 = ValueReader.readUInt32(buffer);
        ArrayList arrayList = new ArrayList();
        int i5 = 0;
        while (true) {
            i = i2;
            if (i5 >= uInt36) {
                break;
            }
            if (uInt8 == 1) {
                uInt32 = ValueReader.readUInt64(buffer);
                uInt33 = ValueReader.readUInt64(buffer);
            } else {
                uInt32 = ValueReader.readUInt32(buffer);
                uInt33 = ValueReader.readUInt32(buffer);
            }
            i2 = i;
            arrayList.add(new TrackFragmentRandomAccessBoxEntry(uInt32, uInt33, ValueReader.readByte(buffer, i2), ValueReader.readByte(buffer, i3), ValueReader.readByte(buffer, i4)));
            i5++;
        }
        if (buffer.position() < j) {
            throw new ParseException("Mandatory boxes are not found!", (int) j);
        }
        return new TrackFragmentRandomAccessBox(uInt8, uInt24, uInt34, i, i3, i4, arrayList);
    }
}
