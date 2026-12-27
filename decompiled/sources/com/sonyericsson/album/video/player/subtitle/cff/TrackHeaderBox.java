package com.sonyericsson.album.video.player.subtitle.cff;

import com.sonyericsson.album.video.player.subtitle.cff.util.BufferReader;
import com.sonyericsson.album.video.player.subtitle.cff.util.ValueReader;
import java.io.IOException;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.text.ParseException;

/* JADX INFO: loaded from: classes.dex */
public final class TrackHeaderBox {
    private final int mAlternativeGroup;
    private final long mCreationTime;
    private final long mDuration;
    private final int mFlags;
    private final double mHeight;
    private final int mLayer;
    private final long[] mMatrix;
    private final long mModificationTime;
    private final long mTrackId;
    private final int mVersion;
    private final float mVolume;
    private final double mWidth;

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

    public long getTrackId() {
        return this.mTrackId;
    }

    public long getDuration() {
        return this.mDuration;
    }

    public int getLayer() {
        return this.mLayer;
    }

    public int getAlternativeGroup() {
        return this.mAlternativeGroup;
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

    public double getWidth() {
        return this.mWidth;
    }

    public double getHeight() {
        return this.mHeight;
    }

    private TrackHeaderBox(Builder builder) {
        this.mVersion = builder.mVersion;
        this.mFlags = builder.mFlags;
        this.mCreationTime = builder.mCreationTime;
        this.mModificationTime = builder.mModificationTime;
        this.mTrackId = builder.mTrackId;
        this.mDuration = builder.mDuration;
        this.mLayer = builder.mLayer;
        this.mAlternativeGroup = builder.mAlternativeGroup;
        this.mVolume = builder.mVolume;
        this.mMatrix = builder.mMatrix;
        this.mWidth = builder.mWidth;
        this.mHeight = builder.mHeight;
    }

    static TrackHeaderBox parse(FileChannel fileChannel, long j) throws IOException, ParseException, BufferUnderflowException {
        return parseFromByteBuffer(BufferReader.readBuffer(fileChannel, j), j);
    }

    public static TrackHeaderBox parseFromByteBuffer(ByteBuffer byteBuffer, long j) throws IOException, ParseException, BufferUnderflowException {
        long uInt32;
        long uInt33;
        long uInt34;
        long uInt35;
        int uInt8 = ValueReader.readUInt8(byteBuffer);
        int uInt24 = ValueReader.readUInt24(byteBuffer);
        if (uInt8 == 1) {
            uInt32 = ValueReader.readUInt64(byteBuffer);
            uInt33 = ValueReader.readUInt64(byteBuffer);
            uInt34 = ValueReader.readUInt32(byteBuffer);
            ValueReader.readUInt32(byteBuffer);
            uInt35 = ValueReader.readUInt64(byteBuffer);
        } else {
            uInt32 = ValueReader.readUInt32(byteBuffer);
            uInt33 = ValueReader.readUInt32(byteBuffer);
            uInt34 = ValueReader.readUInt32(byteBuffer);
            ValueReader.readUInt32(byteBuffer);
            uInt35 = ValueReader.readUInt32(byteBuffer);
        }
        ValueReader.readUInt32(byteBuffer);
        ValueReader.readUInt32(byteBuffer);
        int uInt16 = ValueReader.readUInt16(byteBuffer);
        int uInt17 = ValueReader.readUInt16(byteBuffer);
        float fixedPoint88 = ValueReader.readFixedPoint88(byteBuffer);
        ValueReader.readUInt16(byteBuffer);
        long[] jArr = new long[9];
        for (int i = 0; i < 9; i++) {
            jArr[i] = ValueReader.readUInt32(byteBuffer);
        }
        double fixedPoint1616 = ValueReader.readFixedPoint1616(byteBuffer);
        double fixedPoint1617 = ValueReader.readFixedPoint1616(byteBuffer);
        if (byteBuffer.position() < j) {
            throw new ParseException("Mandatory boxes are not found!", (int) j);
        }
        Builder builder = new Builder();
        builder.setVersion(uInt8);
        builder.setFlags(uInt24);
        builder.setCreationTime(uInt32);
        builder.setModificationTime(uInt33);
        builder.setTrackId(uInt34);
        builder.setDuration(uInt35);
        builder.setLayer(uInt16);
        builder.setAlternativeGroup(uInt17);
        builder.setVolume(fixedPoint88);
        builder.setMatrix(jArr);
        builder.setWidth(fixedPoint1616);
        builder.setHeight(fixedPoint1617);
        return new TrackHeaderBox(builder);
    }

    private static class Builder {
        private int mAlternativeGroup;
        private long mCreationTime;
        private long mDuration;
        private int mFlags;
        private double mHeight;
        private int mLayer;
        private long[] mMatrix;
        private long mModificationTime;
        private long mTrackId;
        private int mVersion;
        private float mVolume;
        private double mWidth;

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
        public void setTrackId(long j) {
            this.mTrackId = j;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setDuration(long j) {
            this.mDuration = j;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setLayer(int i) {
            this.mLayer = i;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setAlternativeGroup(int i) {
            this.mAlternativeGroup = i;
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
        public void setWidth(double d) {
            this.mWidth = d;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setHeight(double d) {
            this.mHeight = d;
        }
    }
}
