package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.entries.SampleFlags;
import com.sonyericsson.album.video.player.subtitle.cff.entries.TrackFragmentRunBoxEntry;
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
public final class TrackFragmentRunBox {
    private static final int DATA_OFFSET_PRESENT = 1;
    private static final int FIRST_SAMPLE_FLAGS_PRESENT = 4;
    private static final int SAMPLE_COMPOSITION_TIME_OFFSET_PRESENT = 2048;
    private static final int SAMPLE_DURATION_PRESENT = 256;
    private static final int SAMPLE_FLAGS_PRESENT = 1024;
    private static final int SAMPLE_SIZE_PRESENT = 512;
    private final int mDataOffset;
    private final List<TrackFragmentRunBoxEntry> mEntries;
    private final SampleFlags mFirstSampleFlags;
    private final int mFlags;
    private final long mSampleCount;
    private final int mVersion;

    public int getVersion() {
        return this.mVersion;
    }

    public int getFlags() {
        return this.mFlags;
    }

    public long getSampleCount() {
        return this.mSampleCount;
    }

    public int getDataOffset() {
        return this.mDataOffset;
    }

    public SampleFlags getFirstSampleFlags() {
        return this.mFirstSampleFlags;
    }

    public List<TrackFragmentRunBoxEntry> getEntries() {
        return this.mEntries;
    }

    private TrackFragmentRunBox(int i, int i2, long j, int i3, SampleFlags sampleFlags, List<TrackFragmentRunBoxEntry> list) {
        this.mVersion = i;
        this.mFlags = i2;
        this.mSampleCount = j;
        this.mDataOffset = i3;
        this.mFirstSampleFlags = sampleFlags;
        this.mEntries = list;
    }

    static TrackFragmentRunBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        ByteBuffer buffer = BufferReader.readBuffer(fileChannel, j);
        int uInt8 = ValueReader.readUInt8(buffer);
        int uInt24 = ValueReader.readUInt24(buffer);
        long uInt32 = ValueReader.readUInt32(buffer);
        int uInt33 = (uInt24 & 1) == 1 ? (int) ValueReader.readUInt32(buffer) : -1;
        SampleFlags sampleFlags = (uInt24 & 4) == 4 ? new SampleFlags(buffer) : null;
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < uInt32; i++) {
            arrayList.add(new TrackFragmentRunBoxEntry((uInt24 & 256) == 256 ? ValueReader.readUInt32(buffer) : -1L, (uInt24 & 512) == 512 ? ValueReader.readUInt32(buffer) : -1L, (uInt24 & 1024) == 1024 ? new SampleFlags(buffer) : null, (uInt24 & 2048) == 2048 ? buffer.getInt() : -1));
        }
        if (buffer.position() < j) {
            throw new ParseException("Mandatory boxes are not found!", (int) j);
        }
        return new TrackFragmentRunBox(uInt8, uInt24, uInt32, uInt33, sampleFlags, arrayList);
    }
}
