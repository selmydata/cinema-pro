package com.sonymobile.cinemapro.recorder.utility.encoder;

import android.media.MediaCodec;
import android.media.MediaFormat;
import android.media.MediaMuxer;
import java.io.FileDescriptor;
import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public class MediaMuxerWrapper {
    private static final float EXPECTED_OVERHEAD = 0.95f;
    private static final int MIN_DURATION_MS = 100;
    private final MuxerListener mListener;
    private long mMaxFileSize;
    private final MediaMuxer mMuxer;
    private long mMaxDurationUs = Long.MAX_VALUE;
    private boolean mMaxLimitationReached = false;
    private boolean[] mIsFirstFrameArrived = new boolean[1];
    private long[] mFirstFramePresentationTimeUs = new long[1];
    private long[] mLastProgressTimeUs = new long[1];

    public interface MuxerListener {
        void onMaxDurationReached();

        void onMaxFileSizeReached();

        void onProgress(long j);

        void onStorageFull();
    }

    public MediaMuxerWrapper(FileDescriptor fileDescriptor, int i, MuxerListener muxerListener) throws IOException {
        this.mMuxer = new MediaMuxer(fileDescriptor, i);
        this.mListener = muxerListener;
    }

    public void setMaxDuration(long j) {
        if (j > 0 && j < 100) {
            throw new IllegalArgumentException("Minmimum duration too short");
        }
        this.mMaxDurationUs = j * 1000;
    }

    public void setMaxFileSize(long j) {
        this.mMaxFileSize = Math.max(0L, j);
    }

    public void setOrientationHint(int i) {
        this.mMuxer.setOrientationHint(i);
    }

    public void setLocation(float f, float f2) {
        this.mMuxer.setLocation(f, f2);
    }

    public int addTrack(MediaFormat mediaFormat) {
        int iAddTrack = this.mMuxer.addTrack(mediaFormat);
        if (iAddTrack > this.mFirstFramePresentationTimeUs.length - 1) {
            int i = iAddTrack + 1;
            this.mIsFirstFrameArrived = new boolean[i];
            this.mFirstFramePresentationTimeUs = new long[i];
            this.mLastProgressTimeUs = new long[i];
        }
        return iAddTrack;
    }

    public void start() {
        this.mMuxer.start();
    }

    public void stop() {
        this.mMuxer.stop();
    }

    public void release() {
        this.mMuxer.release();
    }

    public void writeSampleData(int i, ByteBuffer byteBuffer, MediaCodec.BufferInfo bufferInfo) {
        if (bufferInfo.flags == 4) {
            bufferInfo.presentationTimeUs = this.mLastProgressTimeUs[i] + 1;
            bufferInfo.size = 0;
            try {
                this.mMuxer.writeSampleData(i, byteBuffer, bufferInfo);
            } catch (IllegalStateException unused) {
            }
            this.mLastProgressTimeUs[i] = bufferInfo.presentationTimeUs;
            return;
        }
        long j = this.mLastProgressTimeUs[i];
        long j2 = bufferInfo.presentationTimeUs;
        long[] jArr = this.mFirstFramePresentationTimeUs;
        if (j >= j2 - jArr[i] || this.mMaxLimitationReached) {
            return;
        }
        long j3 = this.mLastProgressTimeUs[i];
        long j4 = this.mMaxDurationUs;
        if (j3 >= j4 && j4 > 0) {
            this.mMaxLimitationReached = true;
            this.mListener.onMaxDurationReached();
            return;
        }
        boolean[] zArr = this.mIsFirstFrameArrived;
        if (!zArr[i]) {
            zArr[i] = true;
            jArr[i] = bufferInfo.presentationTimeUs;
        }
        bufferInfo.presentationTimeUs -= this.mFirstFramePresentationTimeUs[i];
        try {
            this.mMuxer.writeSampleData(i, byteBuffer, bufferInfo);
        } catch (IllegalStateException unused2) {
            this.mMaxLimitationReached = true;
            this.mListener.onStorageFull();
        }
        this.mLastProgressTimeUs[i] = bufferInfo.presentationTimeUs;
        this.mListener.onProgress(this.mLastProgressTimeUs[i]);
    }
}
