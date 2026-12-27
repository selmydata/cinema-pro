package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.util.BufferReader;
import com.sonyericsson.album.video.player.subtitle.cff.util.ValueReader;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.text.ParseException;

/* JADX INFO: loaded from: classes.dex */
public final class MovieHeaderBox {
    private final long mCreationTime;
    private final long mDuration;
    private final int mFlags;
    private final long[] mMatrix;
    private final long mModificationTime;
    private final long mNextTrackId;
    private final double mRate;
    private final long mTimescale;
    private final int mVersion;
    private final float mVolume;

    public int getVersion() {
        return this.mVersion;
    }

    public int getFlags() {
        return this.mFlags;
    }

    public long getCreationTime() {
        return this.mCreationTime;
    }

    public long getModificationTime() {
        return this.mModificationTime;
    }

    public long getTimescale() {
        return this.mTimescale;
    }

    public long getDuration() {
        return this.mDuration;
    }

    public double getRate() {
        return this.mRate;
    }

    public float getVolume() {
        return this.mVolume;
    }

    public long getMatrix(int i) {
        long[] jArr = this.mMatrix;
        if (jArr != null) {
            return jArr[i];
        }
        return -1L;
    }

    public long getNextTrackId() {
        return this.mNextTrackId;
    }

    private MovieHeaderBox(Builder builder) {
        this.mVersion = builder.mVersion;
        this.mFlags = builder.mFlags;
        this.mCreationTime = builder.mCreationTime;
        this.mModificationTime = builder.mModificationTime;
        this.mTimescale = builder.mTimescale;
        this.mDuration = builder.mDuration;
        this.mRate = builder.mRate;
        this.mVolume = builder.mVolume;
        this.mMatrix = builder.mMatrix;
        this.mNextTrackId = builder.mNextTrackId;
    }

    static MovieHeaderBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        long uInt32;
        long uInt33;
        long uInt34;
        long uInt35;
        ByteBuffer buffer = BufferReader.readBuffer(fileChannel, j);
        int uInt8 = ValueReader.readUInt8(buffer);
        int uInt24 = ValueReader.readUInt24(buffer);
        if (uInt8 == 1) {
            uInt32 = ValueReader.readUInt64(buffer);
            uInt33 = ValueReader.readUInt64(buffer);
            uInt34 = ValueReader.readUInt32(buffer);
            uInt35 = ValueReader.readUInt64(buffer);
        } else {
            uInt32 = ValueReader.readUInt32(buffer);
            uInt33 = ValueReader.readUInt32(buffer);
            uInt34 = ValueReader.readUInt32(buffer);
            uInt35 = ValueReader.readUInt32(buffer);
        }
        double fixedPoint1616 = ValueReader.readFixedPoint1616(buffer);
        float fixedPoint88 = ValueReader.readFixedPoint88(buffer);
        ValueReader.readUInt16(buffer);
        ValueReader.readUInt32(buffer);
        ValueReader.readUInt32(buffer);
        long[] jArr = new long[9];
        for (int i = 0; i < 9; i++) {
            jArr[i] = ValueReader.readUInt32(buffer);
        }
        buffer.getInt();
        buffer.getInt();
        buffer.getInt();
        buffer.getInt();
        buffer.getInt();
        buffer.getInt();
        long uInt36 = ValueReader.readUInt32(buffer);
        if (buffer.position() < j) {
            throw new ParseException("Mandatory boxes are not found!", (int) j);
        }
        Builder builder = new Builder();
        builder.setVersion(uInt8);
        builder.setFlags(uInt24);
        builder.setCreationTime(uInt32);
        builder.setModificationTime(uInt33);
        builder.setTimescale(uInt34);
        builder.setDuration(uInt35);
        builder.setRate(fixedPoint1616);
        builder.setVolume(fixedPoint88);
        builder.setMatrix(jArr);
        builder.setNextTrackId(uInt36);
        return new MovieHeaderBox(builder);
    }

    private static class Builder {
        private long mCreationTime;
        private long mDuration;
        private int mFlags;
        private long[] mMatrix;
        private long mModificationTime;
        private long mNextTrackId;
        private double mRate;
        private long mTimescale;
        private int mVersion;
        private float mVolume;

        private Builder() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setVersion(int i) {
            this.mVersion = i;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setFlags(int i) {
            this.mFlags = i;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setCreationTime(long j) {
            this.mCreationTime = j;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setModificationTime(long j) {
            this.mModificationTime = j;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setTimescale(long j) {
            this.mTimescale = j;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setDuration(long j) {
            this.mDuration = j;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setRate(double d) {
            this.mRate = d;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setVolume(float f) {
            this.mVolume = f;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setMatrix(long[] jArr) {
            this.mMatrix = jArr;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setNextTrackId(long j) {
            this.mNextTrackId = j;
        }
    }
}
