package com.sonymobile.android.media.internal;

import android.media.MediaCodec;
import android.media.MediaCodecList;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.view.Surface;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.player.controller.MediaPlayerHandler;
import com.sonyericsson.cameracommon.mediasaving.MediaSavingConstants;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.research.ResearchUtil;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.Map;
import java.util.PriorityQueue;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.LinkedBlockingDeque;

/* JADX INFO: loaded from: classes.dex */
class VideoTrack extends Track {
    private static final Float BUFFERING_ALLOWABLE_MAX_MEMORY_RATIO = Float.valueOf(0.8f);
    private static final int BUFFERING_ALLOWABLE_SECONDS = 10;
    private static final int ENCODER_REQUEST_SYNC_FRAME = 0;
    private static final int I_FRAME_INTERVAL = 1;
    static final String TAG = "VideoTrack";
    private static final long TIME_OUT_STOPPING_MILLISECONDS = 1000;
    private static final long WAIT_FOR_MEDIA_MUXER_START_TIMED_OUT_US = 10000000;
    private final Handler mCallback;
    private final CodecHandler mCodecHandler;
    private int mFrameDropCounter;
    private FramedropProfiler mFramedropProfiler;
    private int mHeight;
    private final Track.MuxerHandler mMuxerHandler;
    private Surface mSourceSurface;
    private String mVideoMime;
    private int mWidth;
    private final String[] videoMimeTypes = {"", MediaSavingConstants.MEDIA_TYPE_3GP_MIME, "video/avc", "video/mp4v-es", "video/x-vnd.on2.vp8", "video/hevc", "video/x-vnd.on2.vp9"};
    private int mFrameRate = 30;
    protected int mEncodingProfile = 0;
    protected int mEncodingLevel = 0;
    private int mBitRateMode = -1;
    private int mColorStandard = -1;
    private int mColorTransfer = -1;
    private int mColorRange = -1;
    private long mFrameInterval = 1000000 / 30;
    private boolean mTemporaryLayerDisabled = false;
    private long mFirstVideoFrameTimeUs = -1;
    private long mRecordedDurationAtStopUs = -1;
    private long mLastRecordedVideoTimestampUs = 0;
    private boolean mWaitForKeyFrame = false;
    private long mVideoOffset = 0;
    private boolean mKeyFrameRequested = false;
    private boolean mPauseResumeFlag = false;
    private boolean mFirstCodecConfigFrame = true;
    private final Object mTotalBufferingSizeInfoLock = new Object();
    private long mTotalBufferingSize = 0;
    private long mAllowableBufferingSize = 0;

    VideoTrack(Handler handler, HandlerThread handlerThread, HandlerThread handlerThread2, HandlerThread handlerThread3) {
        this.mCodecHandler = new CodecHandler(handlerThread.getLooper());
        this.mEventHandler = new Track.EventHandler(handlerThread2.getLooper());
        this.mMuxerHandler = new Track.MuxerHandler(handlerThread3.getLooper());
        this.mHandlerHelper = new HandlerHelper();
        this.mCallback = handler;
        this.mState = Track.States.STOPPED;
    }

    public void disableTemporalLayer(boolean z) {
        this.mTemporaryLayerDisabled = z;
    }

    public Surface getSurface() {
        return this.mSourceSurface;
    }

    void setInputSurface(Surface surface) {
        this.mSourceSurface = surface;
        if (this.mEncoder != null) {
            this.mEncoder.setInputSurface(surface);
        }
    }

    void setVideoSize(int i, int i2) {
        this.mWidth = i;
        this.mHeight = i2;
    }

    void setFrameRate(int i) {
        this.mFrameRate = i;
        this.mFrameInterval = i != 0 ? 1000000 / i : Constants.DEFAULT_TIMEOUT;
    }

    void setEncodingProfileLevel(int i, int i2) {
        this.mEncodingProfile = i;
        this.mEncodingLevel = i2;
    }

    void setBitRateMode(int i) {
        this.mBitRateMode = i;
    }

    void setColorAspects(int i, int i2, int i3) {
        this.mColorStandard = i;
        this.mColorTransfer = i2;
        this.mColorRange = i3;
    }

    void setVideoEncoder(int i) {
        if (i >= 0) {
            String[] strArr = this.videoMimeTypes;
            if (i <= strArr.length - 1) {
                this.mVideoMime = strArr[i];
                return;
            }
        }
        this.mVideoMime = null;
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doPause() {
        this.mPauseLatch.countDown();
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doPrepare() {
        MediaCodecList mediaCodecList = new MediaCodecList(0);
        MediaFormat mediaFormatCreateVideoFormat = MediaFormat.createVideoFormat(this.mVideoMime, this.mWidth, this.mHeight);
        mediaFormatCreateVideoFormat.setInteger("bitrate", this.mEncodingBitRate);
        mediaFormatCreateVideoFormat.setInteger("frame-rate", this.mFrameRate);
        mediaFormatCreateVideoFormat.setInteger("i-frame-interval", 1);
        mediaFormatCreateVideoFormat.setInteger("priority", 0);
        if (this.mOperatingRate > 0) {
            mediaFormatCreateVideoFormat.setInteger("operating-rate", this.mOperatingRate);
        }
        if (this.mCaptureRate > 0) {
            mediaFormatCreateVideoFormat.setInteger("capture-rate", this.mCaptureRate);
        }
        if (this.mTemporaryLayerDisabled) {
            mediaFormatCreateVideoFormat.setString("ts-schema", "none");
        }
        int i = this.mEncodingProfile;
        if (i == 0) {
            if (this.mVideoMime.equals("video/avc")) {
                if (this.mHeight >= 720) {
                    mediaFormatCreateVideoFormat.setInteger("profile", 8);
                } else {
                    mediaFormatCreateVideoFormat.setInteger("profile", 1);
                }
                mediaFormatCreateVideoFormat.setInteger("level", 1);
            }
        } else {
            mediaFormatCreateVideoFormat.setInteger("profile", i);
            int i2 = this.mEncodingLevel;
            if (i2 == 0) {
                i2 = 1;
            }
            mediaFormatCreateVideoFormat.setInteger("level", i2);
        }
        mediaFormatCreateVideoFormat.setInteger("color-format", 2130708361);
        int i3 = this.mColorStandard;
        if (i3 >= 0 && this.mColorTransfer >= 0 && this.mColorRange >= 0) {
            mediaFormatCreateVideoFormat.setInteger("color-standard", i3);
            mediaFormatCreateVideoFormat.setInteger("color-transfer", this.mColorTransfer);
            mediaFormatCreateVideoFormat.setInteger("color-range", this.mColorRange);
        } else {
            if (this.mHeight >= 720) {
                mediaFormatCreateVideoFormat.setInteger("color-standard", 1);
            } else {
                mediaFormatCreateVideoFormat.setInteger("color-standard", 4);
            }
            mediaFormatCreateVideoFormat.setInteger("color-transfer", 3);
            mediaFormatCreateVideoFormat.setInteger("color-range", 2);
        }
        if (checkFormat(mediaCodecList, mediaFormatCreateVideoFormat, this.mVideoMime)) {
            try {
                this.mEncoder = MediaCodec.createByCodecName(mediaCodecList.findEncoderForFormat(mediaFormatCreateVideoFormat));
                this.mEncoder.setCallback(new VideoEncoderCallback());
                try {
                    int i4 = this.mBitRateMode;
                    if (i4 >= 0) {
                        mediaFormatCreateVideoFormat.setInteger("bitrate-mode", i4);
                    }
                    this.mEncoder.configure(mediaFormatCreateVideoFormat, (Surface) null, (MediaCrypto) null, 1);
                    if (this.mSourceSurface == null) {
                        this.mSourceSurface = this.mEncoder.createInputSurface();
                    } else {
                        this.mEncoder.setInputSurface(this.mSourceSurface);
                    }
                    this.mBufferList = new LinkedBlockingDeque<>();
                } catch (MediaCodec.CodecException unused) {
                    Log.e(TAG, "Failed to configure MediaCodec");
                    this.mCallback.obtainMessage(1, 4, 1).sendToTarget();
                    return;
                }
            } catch (IOException | IllegalArgumentException | NullPointerException e) {
                Log.e(TAG, "Unable to create encoder", e);
                this.mCallback.obtainMessage(1, 4, 1).sendToTarget();
                return;
            }
        } else {
            Log.e(TAG, "Video format is not supported " + mediaFormatCreateVideoFormat.toString());
            this.mCallback.obtainMessage(1, 4, 2);
        }
        this.mAllowableBufferingSize = (this.mEncodingBitRate / 8) * 10;
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doStart() {
        this.mEncoder.start();
        this.mFrameDropCounter = 0;
        this.mFirstVideoFrameTimeUs = -1L;
        this.mRecordedDurationAtStopUs = -1L;
        this.mPauseResumeFlag = false;
        this.mWaitForKeyFrame = false;
        this.mKeyFrameRequested = false;
        this.mFirstCodecConfigFrame = true;
        this.mState = Track.States.STARTED;
        this.mFramedropProfiler = new FramedropProfiler(this.mFrameRate, 10);
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doRelease() {
        if (this.mEncoder != null) {
            this.mEncoder.release();
            this.mEncoder = null;
        }
        this.mMuxerHandler.removeMessages(104);
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doResume(CountDownLatch countDownLatch) {
        countDownLatch.countDown();
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doReset() {
        if (this.mEncoder != null) {
            if (this.mMuxerState == Track.MuxerState.STARTED) {
                this.mState = Track.States.STOPPING;
                this.mEncoder.signalEndOfInputStream();
            } else if (this.mState != Track.States.STOPPED) {
                this.mState = Track.States.STOPPED;
                try {
                    this.mEncoder.stop();
                } catch (IllegalStateException e) {
                    Log.e(TAG, e + " occurred. Maybe MediaCodec is released.", e);
                }
            }
        }
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doStop() {
        this.mRecordedDurationAtStopUs = this.mClock.getDurationAtStopUs();
        this.mCodecHandler.sendEmptyMessageDelayed(111, 1000L);
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doWriteOutputBuffer() throws IllegalStateException {
        ByteBuffer outputBuffer;
        int i;
        if (this.mBufferList.isEmpty() || this.mState == Track.States.STOPPED || !isMuxerStarted()) {
            return;
        }
        Track.EncodedBuffer encodedBufferRemoveFirst = this.mBufferList.removeFirst();
        if (encodedBufferRemoveFirst.containsCopiedBuffer) {
            outputBuffer = encodedBufferRemoveFirst.byteBuffer;
        } else {
            outputBuffer = this.mEncoder.getOutputBuffer(encodedBufferRemoveFirst.bufferIndex);
        }
        if (outputBuffer != null && encodedBufferRemoveFirst.bufferInfo.size != 0) {
            this.mMuxerWrapper.writeSampleData(this.mMuxerTrackIndex, outputBuffer, encodedBufferRemoveFirst.bufferInfo);
            if (encodedBufferRemoveFirst.containsCopiedBuffer) {
                synchronized (this.mTotalBufferingSizeInfoLock) {
                    this.mTotalBufferingSize -= (long) outputBuffer.limit();
                }
            }
            FramedropProfiler framedropProfiler = this.mFramedropProfiler;
            if (framedropProfiler != null) {
                framedropProfiler.add(encodedBufferRemoveFirst.bufferInfo.presentationTimeUs * 1000);
            }
        }
        if (!encodedBufferRemoveFirst.containsCopiedBuffer) {
            this.mEncoder.releaseOutputBuffer(encodedBufferRemoveFirst.bufferIndex, false);
        }
        if ((encodedBufferRemoveFirst.bufferInfo.flags & 4) != 0) {
            this.mEncoder.stop();
            Handler handler = this.mCallback;
            handler.sendMessage(handler.obtainMessage(101));
            this.mState = Track.States.STOPPED;
            this.mMuxerWrapper.endTrack(this.mMuxerTrackIndex);
            i = 1;
        } else {
            i = 0;
        }
        this.mCallback.obtainMessage(12, i, 0, Long.valueOf(this.mLastRecordedVideoTimestampUs)).sendToTarget();
    }

    @Override // com.sonymobile.android.media.internal.Track
    public void setMediaMuxerStarted() {
        super.setMediaMuxerStarted();
        this.mMuxerHandler.obtainMessage(110).sendToTarget();
    }

    private class CodecHandler extends Handler {
        CodecHandler(Looper looper) {
            super(looper);
        }

        private void doQueueOutputBuffer(int i, MediaCodec.BufferInfo bufferInfo) {
            if (VideoTrack.this.mVideoMime.equals("video/x-vnd.on2.vp8") || VideoTrack.this.mVideoMime.equals(MediaSavingConstants.MEDIA_TYPE_3GP_MIME)) {
                if (VideoTrack.this.mFirstCodecConfigFrame) {
                    addTrack();
                    VideoTrack.this.mFirstCodecConfigFrame = false;
                }
            } else if ((bufferInfo.flags & 2) == 2 && VideoTrack.this.mFirstCodecConfigFrame) {
                addTrack();
                VideoTrack.this.mEncoder.releaseOutputBuffer(i, false);
                VideoTrack.this.mFirstCodecConfigFrame = false;
                return;
            }
            boolean z = (bufferInfo.flags & 1) == 1;
            if (VideoTrack.this.mFirstVideoFrameTimeUs < 0) {
                if (z) {
                    VideoTrack.this.mFirstVideoFrameTimeUs = bufferInfo.presentationTimeUs;
                    bufferInfo.presentationTimeUs = 0L;
                    VideoTrack.this.mCallback.obtainMessage(13, Long.valueOf(VideoTrack.this.mFirstVideoFrameTimeUs)).sendToTarget();
                }
                queueBuffer(i, bufferInfo);
                return;
            }
            if ((bufferInfo.flags & 4) == 4) {
                queueBuffer(i, bufferInfo);
                return;
            }
            long j = bufferInfo.presentationTimeUs - VideoTrack.this.mFirstVideoFrameTimeUs;
            bufferInfo.presentationTimeUs = j - VideoTrack.this.mVideoOffset;
            if (VideoTrack.this.mRecordedDurationAtStopUs > 0 && bufferInfo.presentationTimeUs > VideoTrack.this.mRecordedDurationAtStopUs && VideoTrack.this.mState != Track.States.STOPPED && VideoTrack.this.mState != Track.States.STOPPING) {
                VideoTrack.this.mState = Track.States.STOPPING;
                VideoTrack.this.mEncoder.signalEndOfInputStream();
                VideoTrack.this.dump();
            }
            if (bufferInfo.size == 0) {
                queueBuffer(i, bufferInfo);
                return;
            }
            if (!VideoTrack.this.mClock.isPausedAt(j)) {
                if (VideoTrack.this.mPauseResumeFlag) {
                    VideoTrack.this.mWaitForKeyFrame = true;
                    VideoTrack.this.mKeyFrameRequested = false;
                    VideoTrack.this.mPauseResumeFlag = false;
                }
                if (VideoTrack.this.mWaitForKeyFrame) {
                    if (!VideoTrack.this.mKeyFrameRequested) {
                        Bundle bundle = new Bundle();
                        bundle.putInt("request-sync", 0);
                        VideoTrack.this.mEncoder.setParameters(bundle);
                        VideoTrack.this.mKeyFrameRequested = true;
                    }
                    if (!z) {
                        VideoTrack.this.mEncoder.releaseOutputBuffer(i, false);
                        VideoTrack.this.mFrameDropCounter++;
                        VideoTrack.this.mLastRecordedVideoTimestampUs += VideoTrack.this.mFrameInterval;
                        return;
                    }
                    VideoTrack.this.mWaitForKeyFrame = false;
                    long j2 = VideoTrack.this.mLastRecordedVideoTimestampUs + VideoTrack.this.mFrameInterval;
                    VideoTrack.this.mVideoOffset = j - j2;
                    bufferInfo.presentationTimeUs = j2;
                }
                queueBuffer(i, bufferInfo);
                return;
            }
            if (!VideoTrack.this.mPauseResumeFlag) {
                VideoTrack.this.mPauseResumeFlag = true;
            }
            VideoTrack.this.mEncoder.releaseOutputBuffer(i, false);
        }

        private void addTrack() {
            if (VideoTrack.this.mMuxerTrackIndex < 0) {
                MediaFormat outputFormat = VideoTrack.this.mEncoder.getOutputFormat();
                if (VideoTrack.this.mCaptureRate > 0) {
                    outputFormat.setFloat("time-lapse-fps", VideoTrack.this.mCaptureRate);
                }
                VideoTrack videoTrack = VideoTrack.this;
                videoTrack.mMuxerTrackIndex = videoTrack.mMuxerWrapper.addTrack(outputFormat);
                VideoTrack.this.mCallback.obtainMessage(1, 10, 0).sendToTarget();
            }
        }

        private void queueBuffer(int i, MediaCodec.BufferInfo bufferInfo) {
            Track.EncodedBuffer encodedBuffer = new Track.EncodedBuffer(i, bufferInfo);
            if (canBuffering()) {
                ByteBuffer outputBuffer = VideoTrack.this.mEncoder.getOutputBuffer(i);
                if (outputBuffer != null) {
                    int iLimit = outputBuffer.limit();
                    encodedBuffer.byteBuffer = ByteBuffer.allocate(iLimit);
                    outputBuffer.rewind();
                    encodedBuffer.byteBuffer.put(outputBuffer);
                    encodedBuffer.containsCopiedBuffer = true;
                    synchronized (VideoTrack.this.mTotalBufferingSizeInfoLock) {
                        VideoTrack.this.mTotalBufferingSize += (long) iLimit;
                    }
                }
                VideoTrack.this.mEncoder.releaseOutputBuffer(i, false);
                if (VideoTrack.this.mMuxerState == Track.MuxerState.IDLE && bufferInfo.presentationTimeUs > VideoTrack.WAIT_FOR_MEDIA_MUXER_START_TIMED_OUT_US) {
                    Log.e(VideoTrack.TAG, "MediaMuxer is timed out.");
                    throw new RuntimeException("MediaMuxer is timed out.");
                }
            }
            VideoTrack.this.mBufferList.add(encodedBuffer);
            VideoTrack.this.mLastRecordedVideoTimestampUs = bufferInfo.presentationTimeUs;
            if ((bufferInfo.flags & 4) != 0) {
                VideoTrack.this.mMuxerHandler.obtainMessage(110).sendToTarget();
            } else {
                VideoTrack.this.mMuxerHandler.obtainMessage(104).sendToTarget();
            }
        }

        private boolean canBuffering() {
            boolean z;
            synchronized (VideoTrack.this.mTotalBufferingSizeInfoLock) {
                z = ((long) (((float) Runtime.getRuntime().maxMemory()) * VideoTrack.BUFFERING_ALLOWABLE_MAX_MEMORY_RATIO.floatValue())) > Runtime.getRuntime().totalMemory() - Runtime.getRuntime().freeMemory() && VideoTrack.this.mTotalBufferingSize < VideoTrack.this.mAllowableBufferingSize;
            }
            return z;
        }

        private void doTimeOutBufferCallback() {
            if (VideoTrack.this.mRecordedDurationAtStopUs <= 0 || VideoTrack.this.mState == Track.States.STOPPED || VideoTrack.this.mState == Track.States.STOPPING) {
                return;
            }
            VideoTrack.this.mState = Track.States.STOPPING;
            Log.w(VideoTrack.TAG, "Forced stop due to timeout of buffer callback : recording duration at stop = " + VideoTrack.this.mRecordedDurationAtStopUs + " , last recorded timestamp = " + VideoTrack.this.mLastRecordedVideoTimestampUs);
            VideoTrack.this.mEncoder.signalEndOfInputStream();
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i = message.what;
            if (i == 105) {
                doQueueOutputBuffer(message.arg1, (MediaCodec.BufferInfo) message.obj);
            } else {
                if (i != 111) {
                    return;
                }
                doTimeOutBufferCallback();
            }
        }
    }

    private class VideoEncoderCallback extends MediaCodec.Callback {
        @Override // android.media.MediaCodec.Callback
        public void onInputBufferAvailable(MediaCodec mediaCodec, int i) {
        }

        @Override // android.media.MediaCodec.Callback
        public void onOutputFormatChanged(MediaCodec mediaCodec, MediaFormat mediaFormat) {
        }

        private VideoEncoderCallback() {
        }

        @Override // android.media.MediaCodec.Callback
        public void onOutputBufferAvailable(MediaCodec mediaCodec, int i, MediaCodec.BufferInfo bufferInfo) {
            VideoTrack.this.mCodecHandler.obtainMessage(105, i, 0, bufferInfo).sendToTarget();
        }

        @Override // android.media.MediaCodec.Callback
        public void onError(MediaCodec mediaCodec, MediaCodec.CodecException codecException) {
            Log.e(VideoTrack.TAG, "Error from encoder", codecException);
            VideoTrack.this.mCallback.obtainMessage(1, 4, 0).sendToTarget();
        }
    }

    private static class FramedropProfiler {
        private long binDurationNanos;
        private long[] bins;
        private int frameRate;
        private boolean isStarted = false;
        private int frameCount = 0;
        private long latestNanos = 0;
        private PriorityQueue<DropInfo> dropInfoQueue = new PriorityQueue<>(10, new DropInfoComparator());

        static class DropInfo {
            private long durationNanos;
            private int frameNumber;
            private long timestampNanos;

            DropInfo(int i, long j, long j2) {
                this.frameNumber = i;
                this.timestampNanos = j;
                this.durationNanos = j2;
            }

            /* JADX INFO: Access modifiers changed from: private */
            public Map<String, Long> getDropInfoMap() {
                HashMap map = new HashMap();
                map.put("frameNumber", Long.valueOf(this.frameNumber));
                map.put("timestamp", Long.valueOf(this.timestampNanos));
                map.put(MediaPlayerHandler.BUNDLE_DURATION, Long.valueOf(this.durationNanos));
                return map;
            }
        }

        static class DropInfoComparator implements Comparator<DropInfo> {
            DropInfoComparator() {
            }

            @Override // java.util.Comparator
            public int compare(DropInfo dropInfo, DropInfo dropInfo2) {
                return (int) (dropInfo.durationNanos - dropInfo2.durationNanos);
            }
        }

        FramedropProfiler(int i, int i2) {
            this.bins = new long[i2];
            this.frameRate = i;
            this.binDurationNanos = 1000000000 / ((long) i);
        }

        synchronized void add(long j) {
            if (!this.isStarted) {
                this.latestNanos = j;
                this.isStarted = true;
                this.frameCount++;
                return;
            }
            long j2 = j - this.latestNanos;
            long j3 = this.binDurationNanos;
            int length = (int) ((j2 - (j3 / 2)) / j3);
            if (length < 0) {
                length = 0;
            } else {
                long[] jArr = this.bins;
                if (length >= jArr.length) {
                    length = jArr.length - 1;
                    this.dropInfoQueue.add(new DropInfo(this.frameCount, this.latestNanos, j2));
                    if (this.dropInfoQueue.size() > 10) {
                        this.dropInfoQueue.poll();
                    }
                    CamLog.m85w("Too long duration frame. Count " + this.frameCount + " Start " + j + " ns, End " + this.latestNanos);
                }
            }
            if (this.frameCount > 10) {
                long[] jArr2 = this.bins;
                jArr2[length] = jArr2[length] + 1;
            } else if (length >= 1) {
                CamLog.m77d("Recording stats: Frame Dropped just start recording. Count " + this.frameCount + ", Start " + j + " ns, End " + this.latestNanos);
            }
            this.latestNanos = j;
            this.frameCount++;
        }

        synchronized void dump() {
            ArrayList arrayList = new ArrayList();
            if (CamLog.DEBUG) {
                CamLog.m81i("Recording stats: frame rate=" + this.frameRate);
                CamLog.m81i("Recording stats: histogram=" + Arrays.toString(this.bins));
            }
            int i = 0;
            while (!this.dropInfoQueue.isEmpty()) {
                DropInfo dropInfoPoll = this.dropInfoQueue.poll();
                if (dropInfoPoll != null) {
                    CamLog.m81i("Recording stats: long duration info[" + i + "]:Number " + dropInfoPoll.frameNumber + ", Timestamp " + dropInfoPoll.timestampNanos + " ns, Duration " + dropInfoPoll.durationNanos + " ns");
                    i++;
                    arrayList.add(dropInfoPoll.getDropInfoMap());
                }
            }
            ResearchUtil.getInstance().setFramedropProfiler(this.bins, arrayList);
        }
    }

    public void dump() {
        FramedropProfiler framedropProfiler = this.mFramedropProfiler;
        if (framedropProfiler != null) {
            this.mFramedropProfiler = null;
            framedropProfiler.dump();
        }
    }
}
