package com.sonymobile.android.media.internal;

import android.media.MediaCodec;
import android.media.MediaFormat;
import android.media.MediaMuxer;
import android.util.ArrayMap;
import android.util.Log;
import com.sonymobile.album.cinema.service.VideoCombineFormat;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.io.FileDescriptor;
import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
class MediaMuxerWrapper {
    private static final float EXPECTED_OVERHEAD = 0.95f;
    private static final int EXTERNAL_TRACK_ID_AUDIO = 2;
    private static final int EXTERNAL_TRACK_ID_OTHER = 0;
    private static final int EXTERNAL_TRACK_ID_VIDEO = 1;
    private static final String TAG = "MediaMuxerWrapper";
    private ArrayMap<Integer, Integer> externalToInternalTrackIdMap;
    private long[] mLastProgressTimeUs;
    private boolean[] mLimitReached;
    private int mMaxDurationMs;
    private long mMaxFileSizeBytes;
    private MediaMuxer mMuxer;
    private MuxerListener mMuxerListener;
    private long mRequestProgressInfoIntervalUs = -1;
    private long mTotalBuffer;
    private long[] mTrackTimeUs;

    interface MuxerListener {
        void onInfo(int i, int i2);

        void onMaxDurationReached();

        void onMaxFileSizeReached();

        void onStopError();

        void onWriteError();
    }

    MediaMuxerWrapper(FileDescriptor fileDescriptor, int i, MuxerListener muxerListener) throws IOException, IllegalArgumentException {
        this.mMuxer = new MediaMuxer(fileDescriptor, i == 1 ? 2 : i == 9 ? 1 : 0);
        this.mMuxerListener = muxerListener;
        this.mTrackTimeUs = new long[1];
        this.mLastProgressTimeUs = new long[1];
        this.externalToInternalTrackIdMap = new ArrayMap<>(4);
        this.mLimitReached = new boolean[1];
    }

    void setOrientationHint(int i) {
        this.mMuxer.setOrientationHint(i);
    }

    void setLocation(float f, float f2) {
        this.mMuxer.setLocation(f, f2);
    }

    void setRequestProgressInfoInterval(long j) {
        this.mRequestProgressInfoIntervalUs = j * 1000;
    }

    public void start() {
        int i = 0;
        while (true) {
            long[] jArr = this.mLastProgressTimeUs;
            if (i < jArr.length) {
                jArr[i] = 0;
                this.mLimitReached[i] = false;
                i++;
            } else {
                this.mMuxer.start();
                return;
            }
        }
    }

    public void stop() {
        try {
            this.mMuxer.stop();
        } catch (IllegalStateException e) {
            Log.e(TAG, "exception when stopping mediaMuxer", e);
            this.mMuxerListener.onStopError();
        }
    }

    int addTrack(MediaFormat mediaFormat) {
        int iAddTrack = this.mMuxer.addTrack(mediaFormat);
        int i = 1;
        if (iAddTrack > this.mTrackTimeUs.length - 1) {
            int i2 = iAddTrack + 1;
            this.mTrackTimeUs = new long[i2];
            this.mLastProgressTimeUs = new long[i2];
            this.mLimitReached = new boolean[i2];
        }
        String string = mediaFormat.getString(VideoCombineFormat.KEY_MIME);
        if (string.startsWith("audio/")) {
            i = 2;
        } else if (!string.startsWith("video/")) {
            i = 0;
        }
        this.externalToInternalTrackIdMap.put(Integer.valueOf(i), Integer.valueOf(iAddTrack));
        return i;
    }

    void endTrack(int i) {
        this.mMuxerListener.onInfo((i << 28) | 1000, 0);
    }

    void writeSampleData(int i, ByteBuffer byteBuffer, MediaCodec.BufferInfo bufferInfo) {
        Integer num = this.externalToInternalTrackIdMap.get(Integer.valueOf(i));
        if (num == null || this.mLimitReached[num.intValue()]) {
            return;
        }
        if (this.mMaxDurationMs > 0 && bufferInfo.presentationTimeUs / 1000 > this.mMaxDurationMs) {
            this.mMuxerListener.onMaxDurationReached();
            this.mLimitReached[num.intValue()] = true;
            return;
        }
        try {
            this.mTotalBuffer += (long) byteBuffer.limit();
            this.mMuxer.writeSampleData(num.intValue(), byteBuffer, bufferInfo);
            this.mTrackTimeUs[num.intValue()] = bufferInfo.presentationTimeUs;
        } catch (IllegalStateException unused) {
            CamLog.m79e("Muxer can not write");
            this.mMuxerListener.onWriteError();
            this.mLimitReached[num.intValue()] = true;
        }
        if (this.mRequestProgressInfoIntervalUs < 0 || bufferInfo.presentationTimeUs - this.mLastProgressTimeUs[num.intValue()] <= this.mRequestProgressInfoIntervalUs) {
            return;
        }
        this.mMuxerListener.onInfo((i << 28) | 1001, (int) ((bufferInfo.presentationTimeUs - this.mLastProgressTimeUs[num.intValue()]) / 1000));
        this.mLastProgressTimeUs[num.intValue()] = bufferInfo.presentationTimeUs;
    }

    void setMaxDuration(int i) {
        this.mMaxDurationMs = Math.max(0, i);
    }

    void setMaxFileSize(long j) {
        this.mMaxFileSizeBytes = Math.max(0L, j);
    }

    public void release() {
        try {
            this.mMuxer.release();
            this.mMuxer = null;
        } catch (IllegalStateException e) {
            Log.e(TAG, "exception when releasing mediaMuxer", e);
            this.mMuxerListener.onStopError();
        }
    }
}
