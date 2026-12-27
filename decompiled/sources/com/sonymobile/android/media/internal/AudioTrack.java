package com.sonymobile.android.media.internal;

import android.media.AudioDeviceInfo;
import android.media.AudioRecord;
import android.media.AudioTimestamp;
import android.media.MediaCodec;
import android.media.MediaCodecList;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import android.view.Surface;
import com.sonymobile.cinemapro.recorder.AudioDeviceManager;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.LinkedBlockingDeque;
import kotlin.jvm.internal.ShortCompanionObject;

/* JADX INFO: loaded from: classes.dex */
class AudioTrack extends Track implements ClockInterface {
    private static final int AUDIO_ALLOCATE_BUFFER_SIZE = 65536;
    private static final int AUDIO_READ_SAMPLING_RATE = 25;
    private static final int ENCODING_PCM_SETTING = 2;
    private static final String HW_AAC_ENCODER = "OMX.qcom.audio.encoder.aac";
    private static final boolean HW_AAC_ENCODER_AVAILABLE = false;
    private static final int HW_ENCODER_BITRATE = 156000;
    private static final int INIT_PAUSE_ARRAY_SIZE = 100;
    private static final int MAX_AUDIO_BITRATE = 156000;
    private static final long MAX_TIMESTAMP_TIME_INTERVAL_US = 1000000;
    protected static final String TAG = "AudioTrack";
    private final String[] audioMimeTypes;
    private final double mAudioLevelMultiplyingFactor;
    private String mAudioMime;
    private long mAudioOffset;
    private final AudioRecordHandler mAudioRecordHandler;
    private final HandlerThread mAudioRecordThread;
    private int mAudioSource;
    private int mBytesPerSample;
    private final Handler mCallback;
    private long mClockTotalPauseDurationUs;
    private final CodecHandler mCodecHandler;
    private int mInputBufferSize;
    private final Track.MuxerHandler mMuxerHandler;
    private int mPauseArrayIndex;
    private long[] mPauseResumeIndices;
    private AudioRecord mAudioRecorder = null;
    private AudioDeviceInfo mAudioDeviceInfo = null;
    private int mAudioSamplingRate = 44100;
    private int mNumAudioChannels = 2;
    private int mAudioBitRate = RecordingProfile.VIDEO_AUDIO_BIT_RATE_AAC;
    private boolean mEosFlagged = false;
    private int mStartVolumeDelayUs = 0;
    private long mAudioDurationUs = 0;
    private long mClockPrepareTimeUs = -1;
    private long mClockStartTimeUs = -1;
    private long mClockPauseTimeUs = -1;
    private long mClockResumeTimeUs = -1;
    private long mClockStopTimeUs = -1;
    private long mAudioStopRecordingAskedTime = -1;
    private boolean mFirstCodecFrame = true;
    private boolean mAudioUsed = true;
    private long mVideoProgressTime = -1;
    private int mIsVideoFinished = 0;
    private final Object mVideoInfoLock = new Object();
    private long mFirstAudioFrameTimeUs = -1;
    private long mFirstVideoFrameTimeUs = -1;
    private long mTotalMuteDurationUs = 0;
    private long mTotalMuteBytes = 0;
    private boolean mAudioMuxed = false;

    AudioTrack(int i, Handler handler, HandlerThread handlerThread, HandlerThread handlerThread2, HandlerThread handlerThread3) {
        this.mAudioSource = 0;
        this.mBytesPerSample = 2;
        String[] strArr = {"", "audio/3gpp", "audio/amr-wb", "audio/mp4a-latm", "audio/mp4a-latm", "audio/mp4a-latm", "audio/vorbis"};
        this.audioMimeTypes = strArr;
        this.mAudioSource = i;
        this.mCodecHandler = new CodecHandler(handlerThread.getLooper());
        this.mEventHandler = new Track.EventHandler(handlerThread2.getLooper());
        this.mMuxerHandler = new Track.MuxerHandler(handlerThread3.getLooper());
        HandlerThread handlerThread4 = new HandlerThread("AudioRecord", -1);
        this.mAudioRecordThread = handlerThread4;
        handlerThread4.start();
        this.mAudioRecordHandler = new AudioRecordHandler(handlerThread4.getLooper());
        this.mHandlerHelper = new HandlerHelper();
        this.mCallback = handler;
        this.mAudioMime = strArr[3];
        this.mState = Track.States.STOPPED;
        this.mBytesPerSample = 2;
        this.mAudioLevelMultiplyingFactor = AudioDeviceManager.getInstance().getAudioLevel().getMultiplyingFactor();
    }

    protected void stopAudioRecording() {
        this.mAudioStopRecordingAskedTime = this.mClock.getCurrentTimeUs();
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doPause() {
        this.mState = Track.States.PAUSED;
        if (this.mAudioUsed || this.mIsPauseLatchDown) {
            return;
        }
        this.mPauseLatch.countDown();
        this.mIsPauseLatchDown = true;
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doPrepare() {
        int i;
        int i2;
        MediaCodecList mediaCodecList = new MediaCodecList(0);
        MediaFormat mediaFormatCreateAudioFormat = MediaFormat.createAudioFormat(this.mAudioMime, this.mAudioSamplingRate, this.mNumAudioChannels);
        mediaFormatCreateAudioFormat.setInteger("bitrate", this.mAudioBitRate);
        if (this.mOperatingRate > 0) {
            mediaFormatCreateAudioFormat.setInteger("operating-rate", this.mOperatingRate);
        }
        mediaFormatCreateAudioFormat.setInteger("priority", 0);
        if (this.mCaptureRate > 0) {
            mediaFormatCreateAudioFormat.setInteger("capture-rate", this.mCaptureRate);
        } else {
            this.mCaptureRate = this.mAudioSamplingRate;
        }
        if (checkFormat(mediaCodecList, mediaFormatCreateAudioFormat, this.mAudioMime)) {
            int i3 = this.mNumAudioChannels;
            try {
                try {
                    if (i3 != 1) {
                        if (i3 == 2) {
                            i2 = 12;
                        } else {
                            i = 1;
                        }
                        this.mInputBufferSize = ((this.mCaptureRate * this.mBytesPerSample) * this.mNumAudioChannels) / 25;
                        AudioRecord audioRecord = new AudioRecord(this.mAudioSource, this.mCaptureRate, i, 2, 131072);
                        this.mAudioRecorder = audioRecord;
                        audioRecord.setPreferredDevice(this.mAudioDeviceInfo);
                        this.mAudioMime.equals("audio/mp4a-latm");
                        this.mEncoder = MediaCodec.createByCodecName(mediaCodecList.findEncoderForFormat(mediaFormatCreateAudioFormat));
                        this.mBufferList = new LinkedBlockingDeque<>();
                        this.mEncoder.setCallback(new AudioEncoderCallback());
                        this.mEncoder.configure(mediaFormatCreateAudioFormat, (Surface) null, (MediaCrypto) null, 1);
                        return;
                    }
                    i2 = 16;
                    this.mEncoder = MediaCodec.createByCodecName(mediaCodecList.findEncoderForFormat(mediaFormatCreateAudioFormat));
                    this.mBufferList = new LinkedBlockingDeque<>();
                    this.mEncoder.setCallback(new AudioEncoderCallback());
                    this.mEncoder.configure(mediaFormatCreateAudioFormat, (Surface) null, (MediaCrypto) null, 1);
                    return;
                } catch (IOException | IllegalArgumentException | NullPointerException e) {
                    Log.e(TAG, "Unable to create encoder", e);
                    this.mCallback.obtainMessage(1, 4, 2).sendToTarget();
                    return;
                }
                this.mInputBufferSize = ((this.mCaptureRate * this.mBytesPerSample) * this.mNumAudioChannels) / 25;
                AudioRecord audioRecord2 = new AudioRecord(this.mAudioSource, this.mCaptureRate, i, 2, 131072);
                this.mAudioRecorder = audioRecord2;
                audioRecord2.setPreferredDevice(this.mAudioDeviceInfo);
                this.mAudioMime.equals("audio/mp4a-latm");
            } catch (IllegalArgumentException e2) {
                Log.e(TAG, "Unable to create AudioRecord", e2);
                this.mCallback.obtainMessage(1, 4, 0).sendToTarget();
                return;
            }
            i = i2;
        } else {
            Log.e(TAG, "Audio format is not supported " + mediaFormatCreateAudioFormat.toString());
            this.mCallback.obtainMessage(1, 4, 2).sendToTarget();
        }
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doStart() {
        if (this.mAudioUsed) {
            this.mHandlerHelper.sendMessageAndAwaitResponse(this.mAudioRecordHandler.obtainMessage(109));
        } else {
            this.mCallback.obtainMessage(1, 11, 0).sendToTarget();
        }
        this.mFirstAudioFrameTimeUs = -1L;
        this.mFirstVideoFrameTimeUs = -1L;
        this.mTotalMuteDurationUs = 0L;
        this.mTotalMuteBytes = 0L;
        this.mAudioMuxed = false;
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doStop() {
        if (this.mAudioUsed) {
            this.mHandlerHelper.sendMessageAndAwaitResponse(this.mAudioRecordHandler.obtainMessage(107));
        } else {
            Handler handler = this.mCallback;
            handler.sendMessage(handler.obtainMessage(103));
        }
    }

    void useAudio(boolean z) {
        this.mAudioUsed = z;
    }

    void setPreferredDevice(AudioDeviceInfo audioDeviceInfo) {
        this.mAudioDeviceInfo = audioDeviceInfo;
    }

    void setAudioBitRate(int i) {
        if (i < 156000) {
            this.mAudioBitRate = i;
        }
    }

    void setAudioChannels(int i) {
        this.mNumAudioChannels = i;
    }

    void setAudioSamplingRate(int i) {
        this.mAudioSamplingRate = i;
    }

    int getAudioSamplingRate() {
        return this.mAudioSamplingRate;
    }

    void setAudioEncoder(int i) {
        if (i >= 0) {
            String[] strArr = this.audioMimeTypes;
            if (i <= strArr.length - 1) {
                this.mAudioMime = strArr[i];
                return;
            }
        }
        this.mAudioMime = null;
    }

    @Override // com.sonymobile.android.media.internal.Track
    public void doRelease() {
        if (this.mAudioUsed) {
            this.mMuxerHandler.removeMessages(104);
            this.mAudioRecordHandler.removeMessages(102);
            this.mHandlerHelper.sendMessageAndAwaitResponse(this.mAudioRecordHandler.obtainMessage(107));
            this.mHandlerHelper.sendMessageAndAwaitResponse(this.mAudioRecordHandler.obtainMessage(108));
        }
        this.mAudioRecordThread.quitSafely();
        if (this.mEncoder != null) {
            this.mEncoder.release();
            this.mEncoder = null;
        }
        this.mState = Track.States.STOPPED;
    }

    void adjustAudioTimeStamp(long j) {
        this.mAudioOffset = j * 1000;
    }

    void adjustStartVolume(int i) {
        this.mStartVolumeDelayUs = i * 1000;
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doResume(CountDownLatch countDownLatch) {
        this.mState = Track.States.STARTED;
        countDownLatch.countDown();
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doReset() {
        if (this.mState == Track.States.STOPPED || !this.mAudioUsed) {
            return;
        }
        this.mHandlerHelper.sendMessageAndAwaitResponse(this.mAudioRecordHandler.obtainMessage(107));
    }

    protected void updateVideoInformation(long j, int i) {
        synchronized (this.mVideoInfoLock) {
            this.mVideoProgressTime = j;
            this.mIsVideoFinished = i;
        }
        this.mMuxerHandler.obtainMessage(104).sendToTarget();
    }

    protected void updateFirstVideoFrameTimeUs(long j) {
        if (this.mFirstVideoFrameTimeUs < 0) {
            this.mFirstVideoFrameTimeUs = j;
            synchronized (this.mVideoInfoLock) {
                this.mVideoProgressTime = 0L;
            }
        }
    }

    private boolean checkFramesBeforeDoWrite() {
        long j;
        long j2 = this.mBufferList.element().bufferInfo.presentationTimeUs;
        synchronized (this.mVideoInfoLock) {
            j = this.mVideoProgressTime;
        }
        long j3 = this.mFirstAudioFrameTimeUs;
        if (j3 < 0 || j3 + j2 > this.mFirstVideoFrameTimeUs + j) {
            return false;
        }
        long j4 = this.mAudioStopRecordingAskedTime;
        return j4 <= 0 || j2 < j4 + this.mTotalMuteDurationUs;
    }

    @Override // com.sonymobile.android.media.internal.Track
    protected void doWriteOutputBuffer() throws IllegalStateException {
        int i;
        Track.EncodedBuffer encodedBufferRemove;
        if (this.mClock.isStarted() && !this.mBufferList.isEmpty() && isMuxerStarted()) {
            for (int size = this.mBufferList.size(); size > 0; size--) {
                if (checkFramesBeforeDoWrite()) {
                    Track.EncodedBuffer encodedBufferRemove2 = this.mBufferList.remove();
                    if (encodedBufferRemove2 != null) {
                        ByteBuffer byteBuffer = encodedBufferRemove2.byteBuffer;
                        if (byteBuffer != null) {
                            long j = this.mFirstAudioFrameTimeUs + encodedBufferRemove2.bufferInfo.presentationTimeUs;
                            long j2 = this.mFirstVideoFrameTimeUs;
                            if (j >= j2) {
                                long j3 = this.mFirstAudioFrameTimeUs;
                                long j4 = j2 > j3 ? j2 - j3 : 0L;
                                encodedBufferRemove2.bufferInfo.presentationTimeUs -= j4;
                                this.mMuxerWrapper.writeSampleData(this.mMuxerTrackIndex, byteBuffer, encodedBufferRemove2.bufferInfo);
                                this.mAudioMuxed = true;
                            }
                        }
                        if (encodedBufferRemove2 == null || (encodedBufferRemove2.bufferInfo.flags & 4) == 0) {
                        }
                    }
                } else {
                    synchronized (this.mVideoInfoLock) {
                        i = this.mIsVideoFinished;
                    }
                    if (i != 1) {
                        return;
                    }
                    if (!this.mAudioMuxed && (encodedBufferRemove = this.mBufferList.remove()) != null) {
                        encodedBufferRemove.bufferInfo.presentationTimeUs = 0L;
                        ByteBuffer byteBuffer2 = encodedBufferRemove.byteBuffer;
                        if (byteBuffer2 == null) {
                            Log.e(TAG, "outputbuffer is null");
                        } else {
                            this.mMuxerWrapper.writeSampleData(this.mMuxerTrackIndex, byteBuffer2, encodedBufferRemove.bufferInfo);
                        }
                    }
                }
                closeAudioMuxer();
                this.mBufferList.clear();
                return;
            }
        }
    }

    private void closeAudioMuxer() {
        this.mEncoder.stop();
        Handler handler = this.mCallback;
        handler.sendMessage(handler.obtainMessage(103));
        this.mState = Track.States.STOPPED;
        this.mMuxerWrapper.endTrack(this.mMuxerTrackIndex);
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public long getCurrentTimeUs() {
        long j = this.mClockStartTimeUs;
        if (j < 0) {
            return j;
        }
        if (this.mClockPauseTimeUs > this.mClockResumeTimeUs) {
            return getDurationAtPauseUs();
        }
        return (getSystemTimeUs() - this.mClockStartTimeUs) - this.mClockTotalPauseDurationUs;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public void resetClock() {
        this.mClockPrepareTimeUs = -1L;
        this.mClockStartTimeUs = -1L;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public void setPrepareTime() {
        this.mClockPrepareTimeUs = getSystemTimeUs();
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public void setStartTime() {
        this.mClockStartTimeUs = getSystemTimeUs();
        this.mPauseArrayIndex = 0;
        this.mPauseResumeIndices = new long[100];
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public long getStartTimeUs() {
        return this.mClockStartTimeUs;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public long getSystemTimeUs() {
        return System.nanoTime() / 1000;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public boolean isStarted() {
        return this.mClockStartTimeUs > -1;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public long getRecordedDurationUs() {
        return this.mAudioDurationUs;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public void pauseClock() {
        long jNanoTime = System.nanoTime() / 1000;
        this.mClockPauseTimeUs = jNanoTime;
        int i = this.mPauseArrayIndex;
        if (i % 2 != 0) {
            return;
        }
        long[] jArr = this.mPauseResumeIndices;
        jArr[i] = jNanoTime - this.mClockStartTimeUs;
        int i2 = i + 1;
        this.mPauseArrayIndex = i2;
        if (i2 >= jArr.length) {
            this.mPauseResumeIndices = Arrays.copyOf(jArr, jArr.length * 2);
        }
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public void resumeClock() {
        long jNanoTime = System.nanoTime() / 1000;
        this.mClockResumeTimeUs = jNanoTime;
        int i = this.mPauseArrayIndex;
        if (i % 2 == 0) {
            return;
        }
        this.mClockTotalPauseDurationUs += jNanoTime - this.mClockPauseTimeUs;
        long[] jArr = this.mPauseResumeIndices;
        jArr[i] = jNanoTime - this.mClockStartTimeUs;
        int i2 = i + 1;
        this.mPauseArrayIndex = i2;
        if (i2 >= jArr.length) {
            this.mPauseResumeIndices = Arrays.copyOf(jArr, jArr.length * 2);
        }
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public boolean isPausedAt(long j) {
        int iBinarySearch = Arrays.binarySearch(this.mPauseResumeIndices, 0, this.mPauseArrayIndex, j);
        if (iBinarySearch >= 0) {
            if (iBinarySearch % 2 != 0) {
                return false;
            }
        } else if (iBinarySearch % 2 != 0) {
            return false;
        }
        return true;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public long getDurationAtPauseUs() {
        return (this.mClockPauseTimeUs - this.mClockStartTimeUs) - this.mClockTotalPauseDurationUs;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public long getDurationAtStopUs() {
        return (this.mClockStopTimeUs - this.mClockPrepareTimeUs) - this.mClockTotalPauseDurationUs;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public long getTotalPausedDurationUs() {
        return this.mClockTotalPauseDurationUs;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public void stopClock() {
        this.mClockStopTimeUs = System.nanoTime() / 1000;
    }

    @Override // com.sonymobile.android.media.internal.ClockInterface
    public long getStopTimeUs() {
        return this.mClockStopTimeUs;
    }

    @Override // com.sonymobile.android.media.internal.Track
    public void setMediaMuxerStarted() {
        super.setMediaMuxerStarted();
        this.mMuxerHandler.obtainMessage(110).sendToTarget();
    }

    private class AudioRecordHandler extends Handler {
        AudioRecordHandler(Looper looper) {
            super(looper);
        }

        private void doHandleInputBuffer(int i) throws IllegalStateException {
            int i2;
            int i3;
            ByteBuffer inputBuffer = AudioTrack.this.mEncoder.getInputBuffer(i);
            if (inputBuffer == null) {
                return;
            }
            AudioTrack.this.mTotalMuteBytes += (long) inputBuffer.limit();
            long j = (((AudioTrack.this.mTotalMuteBytes * 1000000) / ((long) AudioTrack.this.mNumAudioChannels)) / ((long) AudioTrack.this.mBytesPerSample)) / ((long) AudioTrack.this.mCaptureRate);
            if (j < 1000000) {
                inputBuffer.put(new byte[inputBuffer.limit()]);
                AudioTrack.this.mEncoder.queueInputBuffer(i, 0, inputBuffer.limit(), AudioTrack.this.mTotalMuteDurationUs, 0);
                AudioTrack.this.mTotalMuteDurationUs = j;
                return;
            }
            long j2 = AudioTrack.this.mAudioDurationUs + AudioTrack.this.mAudioOffset + AudioTrack.this.mTotalMuteDurationUs;
            int i4 = AudioTrack.this.mAudioRecorder.read(inputBuffer, AudioTrack.this.mInputBufferSize);
            long j3 = (((long) ((i4 / AudioTrack.this.mNumAudioChannels) / AudioTrack.this.mBytesPerSample)) * 1000000) / ((long) AudioTrack.this.mCaptureRate);
            if (AudioTrack.this.mFirstAudioFrameTimeUs < 0) {
                AudioTrack audioTrack = AudioTrack.this;
                audioTrack.mFirstAudioFrameTimeUs = (audioTrack.calculateFirstAudioFrameTimeUs() - AudioTrack.this.mTotalMuteDurationUs) * ((long) (AudioTrack.this.mCaptureRate / AudioTrack.this.mAudioSamplingRate));
            }
            if (AudioTrack.this.mState == Track.States.PAUSED && AudioTrack.this.mAudioDurationUs + j3 > AudioTrack.this.mClock.getDurationAtPauseUs()) {
                if (!AudioTrack.this.mIsPauseLatchDown) {
                    AudioTrack.this.mPauseLatch.countDown();
                    AudioTrack.this.mIsPauseLatchDown = true;
                }
                if (inputBuffer == null || AudioTrack.this.mEosFlagged) {
                    return;
                }
                if (AudioTrack.this.mInputBufferSize > inputBuffer.limit()) {
                    AudioTrack.this.mInputBufferSize = inputBuffer.limit();
                }
                if (i4 < 0) {
                    Log.e(AudioTrack.TAG, "Read audio data is empty.");
                    AudioTrack.this.mCallback.obtainMessage(1, 4, 0).sendToTarget();
                    return;
                } else {
                    AudioTrack.this.mAudioRecordHandler.sendMessageDelayed(AudioTrack.this.mAudioRecordHandler.obtainMessage(102, i, 0), 1L);
                    return;
                }
            }
            if (AudioTrack.this.mState == Track.States.STOPPED || inputBuffer == null || AudioTrack.this.mEosFlagged) {
                return;
            }
            if (AudioTrack.this.mInputBufferSize > inputBuffer.limit()) {
                AudioTrack.this.mInputBufferSize = inputBuffer.limit();
            }
            if (i4 > 0) {
                int i5 = i4 / 2;
                short[] sArr = new short[i5];
                inputBuffer.asShortBuffer().get(sArr);
                for (int i6 = 0; i6 < i5; i6++) {
                    double d = ((double) sArr[i6]) * AudioTrack.this.mAudioLevelMultiplyingFactor;
                    if (d > 32767.0d) {
                        sArr[i6] = ShortCompanionObject.MAX_VALUE;
                    } else if (d < -32768.0d) {
                        sArr[i6] = ShortCompanionObject.MIN_VALUE;
                    } else {
                        sArr[i6] = (short) d;
                    }
                }
                AudioDeviceManager.getInstance().postAudioData(sArr);
                if (j2 < AudioTrack.this.mStartVolumeDelayUs) {
                    inputBuffer.put(new byte[i4]);
                } else {
                    inputBuffer.asShortBuffer().put(sArr);
                }
            }
            long j4 = j2 * ((long) (AudioTrack.this.mCaptureRate / AudioTrack.this.mAudioSamplingRate));
            AudioTrack.this.mAudioDurationUs += j3;
            if (AudioTrack.this.mState == Track.States.STOPPING) {
                AudioTrack.this.mEosFlagged = true;
                i3 = i4 < 0 ? 0 : i4;
                i2 = 4;
            } else if (i4 < 0) {
                Log.e(AudioTrack.TAG, "Read audio data is empty.");
                AudioTrack.this.mCallback.obtainMessage(1, 4, 0).sendToTarget();
                return;
            } else {
                i2 = 0;
                i3 = i4;
            }
            AudioTrack.this.mEncoder.queueInputBuffer(i, 0, i3, j4, i2);
        }

        private void doStartAudioRecorder() {
            AudioTrack.this.mEosFlagged = false;
            AudioTrack.this.mFirstCodecFrame = true;
            try {
                AudioTrack.this.mAudioRecorder.startRecording();
                if (AudioTrack.this.mAudioRecorder.getRecordingState() == 1) {
                    Log.e(AudioTrack.TAG, "Could not start audio recorder, Recording state is STOPPED");
                    AudioTrack.this.mCallback.obtainMessage(1, 4, 3).sendToTarget();
                    return;
                }
            } catch (IllegalStateException unused) {
                Log.e(AudioTrack.TAG, "Could not start audio recorder, illegal state");
                AudioTrack.this.mCallback.obtainMessage(1, 4, 3).sendToTarget();
            }
            AudioTrack.this.mEncoder.start();
            AudioTrack.this.mState = Track.States.STARTED;
        }

        private void doStopAudioRecorder() {
            if (AudioTrack.this.mAudioRecorder != null) {
                try {
                    AudioTrack.this.mAudioRecorder.stop();
                } catch (IllegalStateException unused) {
                    Log.e(AudioTrack.TAG, "Could not stop audio recorder, illegal state");
                    AudioTrack.this.mCallback.obtainMessage(1, 4, 1000000).sendToTarget();
                }
            }
            AudioTrack.this.mState = Track.States.STOPPING;
        }

        private void doReleaseAudioRecorder() {
            if (AudioTrack.this.mAudioRecorder != null) {
                AudioTrack.this.mAudioRecorder.release();
                AudioTrack.this.mAudioRecorder = null;
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i = message.what;
            if (i == 102) {
                try {
                    doHandleInputBuffer(message.arg1);
                } catch (IllegalStateException unused) {
                    return;
                }
            }
            switch (i) {
                case 107:
                    doStopAudioRecorder();
                    Message messageObtainMessage = ((Handler) message.obj).obtainMessage();
                    messageObtainMessage.obj = new Object();
                    messageObtainMessage.sendToTarget();
                    break;
                case 108:
                    doReleaseAudioRecorder();
                    Message messageObtainMessage2 = ((Handler) message.obj).obtainMessage();
                    messageObtainMessage2.obj = new Object();
                    messageObtainMessage2.sendToTarget();
                    break;
                case 109:
                    doStartAudioRecorder();
                    Message messageObtainMessage3 = ((Handler) message.obj).obtainMessage();
                    messageObtainMessage3.obj = new Object();
                    messageObtainMessage3.sendToTarget();
                    break;
            }
        }
    }

    private class CodecHandler extends Handler {
        CodecHandler(Looper looper) {
            super(looper);
        }

        private void doQueueOutputBuffer(int i, MediaCodec.BufferInfo bufferInfo) throws IllegalStateException {
            if (AudioTrack.this.mFirstCodecFrame) {
                boolean z = (bufferInfo.flags & 2) == 2;
                addTrack();
                AudioTrack.this.mFirstCodecFrame = false;
                if (z) {
                    AudioTrack.this.mEncoder.releaseOutputBuffer(i, false);
                    return;
                }
            }
            Track.EncodedBuffer encodedBuffer = new Track.EncodedBuffer(i, bufferInfo);
            ByteBuffer outputBuffer = AudioTrack.this.mEncoder.getOutputBuffer(i);
            if (outputBuffer != null) {
                encodedBuffer.byteBuffer = ByteBuffer.allocate(outputBuffer.limit());
                outputBuffer.rewind();
                encodedBuffer.byteBuffer.put(outputBuffer);
                encodedBuffer.containsCopiedBuffer = true;
            }
            AudioTrack.this.mEncoder.releaseOutputBuffer(i, false);
            AudioTrack.this.mBufferList.add(encodedBuffer);
        }

        private void addTrack() {
            if (AudioTrack.this.mMuxerTrackIndex < 0) {
                AudioTrack audioTrack = AudioTrack.this;
                audioTrack.mMuxerTrackIndex = audioTrack.mMuxerWrapper.addTrack(AudioTrack.this.mEncoder.getOutputFormat());
                AudioTrack.this.mCallback.obtainMessage(1, 11, 0).sendToTarget();
            }
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            if (message.what != 105) {
                return;
            }
            try {
                doQueueOutputBuffer(message.arg1, (MediaCodec.BufferInfo) message.obj);
            } catch (IllegalStateException unused) {
            }
        }
    }

    private class AudioEncoderCallback extends MediaCodec.Callback {
        @Override // android.media.MediaCodec.Callback
        public void onOutputFormatChanged(MediaCodec mediaCodec, MediaFormat mediaFormat) {
        }

        private AudioEncoderCallback() {
        }

        @Override // android.media.MediaCodec.Callback
        public void onInputBufferAvailable(MediaCodec mediaCodec, int i) {
            AudioTrack.this.mAudioRecordHandler.obtainMessage(102, i, 0).sendToTarget();
        }

        @Override // android.media.MediaCodec.Callback
        public void onOutputBufferAvailable(MediaCodec mediaCodec, int i, MediaCodec.BufferInfo bufferInfo) {
            AudioTrack.this.mCodecHandler.obtainMessage(105, i, 0, bufferInfo).sendToTarget();
        }

        @Override // android.media.MediaCodec.Callback
        public void onError(MediaCodec mediaCodec, MediaCodec.CodecException codecException) {
            Log.e(AudioTrack.TAG, "Error from encoder", codecException);
            AudioTrack.this.mCallback.obtainMessage(1, 4, 0).sendToTarget();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public long calculateFirstAudioFrameTimeUs() {
        AudioTimestamp audioTimestamp = new AudioTimestamp();
        int timestamp = this.mAudioRecorder.getTimestamp(audioTimestamp, 0);
        if (timestamp == 0) {
            return (audioTimestamp.nanoTime - ((audioTimestamp.framePosition * 1000000000) / ((long) this.mCaptureRate))) / 1000;
        }
        Log.e(TAG, "Read AudioTimestamp from AudioRecord failed ret: " + timestamp);
        return -1L;
    }
}
