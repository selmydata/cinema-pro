package com.sonymobile.cinemapro.recorder.defaultrecorder;

import android.content.Context;
import android.location.Location;
import android.os.Handler;
import android.os.HandlerThread;
import android.view.Surface;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraActionSound;
import com.sonymobile.cinemapro.recorder.RecorderController;
import com.sonymobile.cinemapro.recorder.RecorderException;
import com.sonymobile.cinemapro.recorder.RecorderInterface;
import com.sonymobile.cinemapro.recorder.RecorderParameters;
import com.sonymobile.cinemapro.recorder.utility.Accessor;
import com.sonymobile.cinemapro.recorder.utility.ReferenceClock;
import java.io.IOException;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public class BaseRecorderController implements RecorderController {
    private static final int TIME_OF_START_SOUND_TO_COMPLETE_IN_MILLI = 300;
    private static final boolean TRACE = true;
    private static final boolean TRACE_FOR_PROGRESS = false;
    private final RecorderInterface.RecordTrackListener mAudioTrackListener;
    private final Handler mCallbackHandler;
    private final Accessor<CameraActionSound> mCameraActionSound;
    private final Context mContext;
    private boolean mIsAdjustRecordingTimeByRecorderNotification;
    protected boolean mIsCameraErrorDetected;
    private boolean mIsMicrophoneEnabled;
    private final boolean mIsStartSoundRequired;
    private boolean mIsStopSoundAlreadyPlayed;
    private final boolean mIsStopSoundRequired;
    private boolean mIsUserSoundSettingOn;
    private long mLastNotifyDurationMillis;
    private final RecorderController.RecorderListener mListener;
    private long mMaxDurationMillis;
    private final long mMinDurationMillis;
    private final RecorderInterface.OnErrorListener mOnErrorListener;
    private final RecorderInterface.OnMaxReachedListener mOnMaxReachedListener;
    private final ReferenceClock.TickCallback mOnTickCallback;
    private final RecorderInterface mRecorder;
    private final HandlerThread mRecorderAccessThread;
    private final Handler mRecorderControllerThread;
    private Surface mRecordingSurface;
    private final ReferenceClock mReferenceClock;
    private final boolean mShouldWaitStartSound;
    private State mState;
    private Storage.StorageWriteNotifier mStorageWriteNotifier;
    private final RecorderInterface.RecordTrackListener mVideoTrackListener;
    private CountDownLatch mWaitUntilWriting;
    protected final Object mStateLock = new Object();
    private final Object mIsStopSoundAlreadyPlayedLock = new Object();

    protected enum State {
        IDLE,
        PREPARED,
        STARTING,
        RECORDING,
        PAUSED,
        STOPPING,
        RELEASING,
        RELEASED
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void trace(String str) {
        CamLog.m77d(str);
    }

    protected void disableAdjustRecordingTimeByRecorderNotification() {
        this.mIsAdjustRecordingTimeByRecorderNotification = false;
    }

    private boolean shouldPlayStartSound() {
        return this.mIsStartSoundRequired && this.mIsUserSoundSettingOn;
    }

    private boolean shouldPlayStopSound() {
        return this.mIsStopSoundRequired && this.mIsUserSoundSettingOn;
    }

    protected void changeTo(State state) {
        trace("changeTo() " + state.name());
        synchronized (this.mStateLock) {
            this.mState = state;
        }
    }

    protected boolean verifyState(State... stateArr) {
        for (State state : stateArr) {
            if (state == this.mState) {
                return true;
            }
        }
        return false;
    }

    protected Context getContext() {
        return this.mContext;
    }

    protected Handler getCallbackHandler() {
        return this.mCallbackHandler;
    }

    protected RecorderInterface getRecorder() {
        return this.mRecorder;
    }

    protected ReferenceClock getReferenceClock() {
        return this.mReferenceClock;
    }

    protected void executeInBackground(Runnable runnable) {
        this.mRecorderControllerThread.post(runnable);
    }

    public BaseRecorderController(Context context, Accessor<CameraActionSound> accessor, RecorderInterface recorderInterface, Handler handler, RecorderController.RecorderListener recorderListener, long j, int i, boolean z, boolean z2, boolean z3, boolean z4) {
        RecorderInterface.OnErrorListener onErrorListener = new RecorderInterface.OnErrorListener() { // from class: com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController.2
            @Override // com.sonymobile.cinemapro.recorder.RecorderInterface.OnErrorListener
            public void onError() {
                BaseRecorderController.this.notifyError();
            }
        };
        this.mOnErrorListener = onErrorListener;
        RecorderInterface.OnMaxReachedListener onMaxReachedListener = new RecorderInterface.OnMaxReachedListener() { // from class: com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController.3
            @Override // com.sonymobile.cinemapro.recorder.RecorderInterface.OnMaxReachedListener
            public void onMaxDurationReached() {
                BaseRecorderController.trace("onMaxDurationReached() E");
                BaseRecorderController.this.displayMaxDuration();
                BaseRecorderController.this.notifyFinishResult(RecorderController.Result.MAX_DURATION_REACHED);
                BaseRecorderController.trace("onMaxDurationReached() X");
            }

            @Override // com.sonymobile.cinemapro.recorder.RecorderInterface.OnMaxReachedListener
            public void onMaxFileSizeReached() {
                BaseRecorderController.trace("onMaxFileSizeReached() E");
                BaseRecorderController.this.notifyFinishResult(RecorderController.Result.MAX_FILESIZE_REACHED);
                BaseRecorderController.trace("onMaxFileSizeReached() X");
            }
        };
        this.mOnMaxReachedListener = onMaxReachedListener;
        RecorderInterface.RecordTrackListener recordTrackListener = new RecorderInterface.RecordTrackListener() { // from class: com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController.4
            @Override // com.sonymobile.cinemapro.recorder.RecorderInterface.RecordTrackListener
            public void onStarted() {
                BaseRecorderController.trace("onStarted() E: Audio Track");
                if (BaseRecorderController.this.mWaitUntilWriting != null && BaseRecorderController.this.mWaitUntilWriting.getCount() > 0) {
                    BaseRecorderController.this.mWaitUntilWriting.countDown();
                }
                BaseRecorderController.trace("onStarted() X: Audio Track");
            }

            @Override // com.sonymobile.cinemapro.recorder.RecorderInterface.RecordTrackListener
            public void onProgress(long j2) {
                BaseRecorderController.this.notifyDuration(j2);
            }

            @Override // com.sonymobile.cinemapro.recorder.RecorderInterface.RecordTrackListener
            public void onCompleted() {
                BaseRecorderController.trace("onCompleted() E: Audio Track");
                BaseRecorderController.this.playStopSound();
                BaseRecorderController.trace("onCompleted() X: Audio Track");
            }
        };
        this.mAudioTrackListener = recordTrackListener;
        RecorderInterface.RecordTrackListener recordTrackListener2 = new RecorderInterface.RecordTrackListener() { // from class: com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController.5
            @Override // com.sonymobile.cinemapro.recorder.RecorderInterface.RecordTrackListener
            public void onStarted() {
                BaseRecorderController.trace("onStarted() E: Video Track");
                if (BaseRecorderController.this.mWaitUntilWriting != null && BaseRecorderController.this.mWaitUntilWriting.getCount() > 0) {
                    BaseRecorderController.this.mWaitUntilWriting.countDown();
                }
                BaseRecorderController.trace("onStarted() X: Video Track");
            }

            @Override // com.sonymobile.cinemapro.recorder.RecorderInterface.RecordTrackListener
            public void onProgress(long j2) {
                BaseRecorderController.this.notifyDuration(j2);
            }

            @Override // com.sonymobile.cinemapro.recorder.RecorderInterface.RecordTrackListener
            public void onCompleted() {
                BaseRecorderController.trace("onCompleted() E: Video Track");
                BaseRecorderController.trace("onCompleted() X: Video Track");
            }
        };
        this.mVideoTrackListener = recordTrackListener2;
        ReferenceClock.TickCallback tickCallback = new ReferenceClock.TickCallback() { // from class: com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController.6
            @Override // com.sonymobile.cinemapro.recorder.utility.ReferenceClock.TickCallback
            public void onTick(long j2) {
                synchronized (BaseRecorderController.this.mStateLock) {
                    if (BaseRecorderController.this.verifyState(State.IDLE, State.RELEASING)) {
                        return;
                    }
                    if (BaseRecorderController.this.mStorageWriteNotifier != null) {
                        BaseRecorderController.this.mStorageWriteNotifier.notifyWriteStorage();
                    }
                    BaseRecorderController.this.mListener.onRecordProgress(j2);
                }
            }
        };
        this.mOnTickCallback = tickCallback;
        trace("BaseRecorderController() E");
        this.mContext = context;
        this.mCameraActionSound = accessor;
        this.mListener = recorderListener;
        this.mCallbackHandler = handler;
        changeTo(State.IDLE);
        this.mReferenceClock = new ReferenceClock(handler, tickCallback, i);
        HandlerThread handlerThread = new HandlerThread("RecorderAccess", 10);
        this.mRecorderAccessThread = handlerThread;
        handlerThread.start();
        this.mRecorderControllerThread = new Handler(handlerThread.getLooper());
        this.mMinDurationMillis = j;
        this.mIsStartSoundRequired = z;
        this.mShouldWaitStartSound = z2;
        this.mIsStopSoundRequired = z3;
        this.mIsUserSoundSettingOn = z4;
        this.mIsStopSoundAlreadyPlayed = false;
        this.mRecorder = recorderInterface;
        recorderInterface.setListener(recordTrackListener, recordTrackListener2, onErrorListener, onMaxReachedListener);
        this.mIsAdjustRecordingTimeByRecorderNotification = true;
        trace("BaseRecorderController() X");
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public boolean isReady() {
        boolean zVerifyState;
        synchronized (this.mStateLock) {
            zVerifyState = verifyState(State.PREPARED);
        }
        return zVerifyState;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public boolean isPaused() {
        boolean zVerifyState;
        synchronized (this.mStateLock) {
            zVerifyState = verifyState(State.PAUSED);
        }
        return zVerifyState;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public boolean isStarting() {
        boolean zVerifyState;
        synchronized (this.mStateLock) {
            zVerifyState = verifyState(State.STARTING);
        }
        return zVerifyState;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public boolean isRecording() {
        boolean zVerifyState;
        synchronized (this.mStateLock) {
            zVerifyState = verifyState(State.STARTING, State.RECORDING);
        }
        return zVerifyState;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public boolean isStopping() {
        boolean zVerifyState;
        synchronized (this.mStateLock) {
            zVerifyState = verifyState(State.STOPPING);
        }
        return zVerifyState;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public boolean isReleasing() {
        boolean zVerifyState;
        synchronized (this.mStateLock) {
            zVerifyState = verifyState(State.RELEASING);
        }
        return zVerifyState;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public long getRecordingTimeMillis() {
        return this.mReferenceClock.elapsedTimeMillis();
    }

    private CameraActionSound getCameraActionSound() {
        return this.mCameraActionSound.get();
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public boolean prepare(RecorderParameters recorderParameters, Surface surface) {
        trace("prepare() E");
        synchronized (this.mIsStopSoundAlreadyPlayedLock) {
            this.mIsStopSoundAlreadyPlayed = false;
        }
        this.mLastNotifyDurationMillis = 0L;
        synchronized (this.mStateLock) {
            if (!verifyState(State.IDLE)) {
                trace("prepare() X failed : illegal state");
                return false;
            }
            changeTo(State.PREPARED);
            executeInBackground(new PrepareTask(recorderParameters, surface));
            trace("prepare() X");
            return true;
        }
    }

    private class PrepareTask implements Runnable {
        private final RecorderParameters mParameters;
        private final Surface mSurface;

        public PrepareTask(RecorderParameters recorderParameters, Surface surface) {
            this.mParameters = recorderParameters;
            this.mSurface = surface;
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (BaseRecorderController.this.mStateLock) {
                if (BaseRecorderController.this.verifyState(State.RELEASING, State.RELEASED)) {
                    BaseRecorderController.trace("Fail to verify state in PrepareTask. state:" + BaseRecorderController.this.mState.name());
                    return;
                }
                BaseRecorderController.this.mRecordingSurface = this.mSurface;
                if (BaseRecorderController.this.prepareInternal(this.mParameters)) {
                    return;
                }
                BaseRecorderController.this.notifyError();
            }
        }
    }

    protected boolean prepareInternal(RecorderParameters recorderParameters) {
        trace("prepareInternal() E mic:" + recorderParameters.isMicrophoneEnabled());
        this.mIsMicrophoneEnabled = recorderParameters.isMicrophoneEnabled();
        if (recorderParameters.hasMaxDuration()) {
            this.mMaxDurationMillis = recorderParameters.maxDuration();
        } else {
            this.mMaxDurationMillis = 0L;
        }
        this.mRecorder.reset();
        Surface surface = this.mRecordingSurface;
        if (surface != null) {
            this.mRecorder.setInputSurface(surface);
        }
        boolean zPrepare = this.mRecorder.prepare(recorderParameters);
        if (!zPrepare) {
            synchronized (this.mStateLock) {
                changeTo(State.RELEASED);
            }
        }
        trace("prepareInternal() X success:" + zPrepare);
        return zPrepare;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void start() throws RecorderException {
        trace("start() E");
        synchronized (this.mStateLock) {
            if (!verifyState(State.PREPARED)) {
                trace("start() X failed : illegal state");
                throw new RecorderException("Fail to verify state. state:" + this.mState.name());
            }
            changeTo(State.STARTING);
            executeInBackground(new StartTask());
        }
        trace("start() X");
    }

    private class StartTask implements Runnable {
        private StartTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (BaseRecorderController.this.mStateLock) {
                if (BaseRecorderController.this.verifyState(State.RELEASING, State.RELEASED)) {
                    BaseRecorderController.trace("Fail to verify state in StartTask. state:" + BaseRecorderController.this.mState.name());
                    return;
                }
                if (BaseRecorderController.this.mShouldWaitStartSound) {
                    try {
                        Thread.sleep(300L);
                    } catch (InterruptedException unused) {
                        CamLog.m85w("StartTask interrupted");
                    }
                }
                try {
                    BaseRecorderController.this.startInternal();
                } catch (TimeoutException e) {
                    if (CamLog.DEBUG) {
                        throw new RuntimeException(e);
                    }
                    BaseRecorderController.this.notifyError();
                }
                synchronized (BaseRecorderController.this.mStateLock) {
                    if (BaseRecorderController.this.verifyState(State.STARTING)) {
                        BaseRecorderController.this.changeTo(State.RECORDING);
                    }
                }
            }
        }
    }

    private class NotifyProgressTask implements Runnable {
        private final long mRecordingTimeMillis;

        public NotifyProgressTask(long j) {
            this.mRecordingTimeMillis = j;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (BaseRecorderController.this.mStorageWriteNotifier != null) {
                BaseRecorderController.this.mStorageWriteNotifier.notifyWriteStorage();
            }
            BaseRecorderController.this.mListener.onRecordProgress(this.mRecordingTimeMillis);
        }
    }

    protected boolean startInternal() throws TimeoutException {
        trace("startInternal() E");
        this.mWaitUntilWriting = new CountDownLatch(this.mIsMicrophoneEnabled ? 2 : 1);
        try {
            this.mRecorder.start();
            this.mCallbackHandler.post(new NotifyProgressTask(0L));
            if (this.mIsAdjustRecordingTimeByRecorderNotification) {
                this.mReferenceClock.reset(0L);
            } else {
                this.mReferenceClock.start();
            }
            trace("startInternal() X");
            return true;
        } catch (IOException e) {
            trace("startInternal() X failed : " + e.getMessage());
            return false;
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void stop() throws RecorderException {
        trace("stop() E");
        synchronized (this.mStateLock) {
            if (!verifyState(State.STARTING, State.RECORDING, State.PAUSED)) {
                trace("stop() X failed : illegal state");
                throw new RecorderException("Fail to verify state. state:" + this.mState.name());
            }
            changeTo(State.STOPPING);
            executeInBackground(new StopTask());
        }
        trace("stop() X");
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void stopAudioRecording() {
        synchronized (this.mStateLock) {
            if (!verifyState(State.STOPPING, State.RELEASING)) {
                this.mRecorder.stopAudioRecording();
            }
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void stopOnCameraError() throws RecorderException {
        trace("stopOnCameraError() E");
        this.mIsCameraErrorDetected = true;
        stop();
        trace("stopOnCameraError() X");
    }

    private class StopTask implements Runnable {
        private StopTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (BaseRecorderController.this.mStateLock) {
                if (BaseRecorderController.this.verifyState(State.RELEASED)) {
                    BaseRecorderController.trace("Fail to verify state in StopTask. state:" + BaseRecorderController.this.mState.name());
                    return;
                }
                if (!BaseRecorderController.this.mIsMicrophoneEnabled) {
                    BaseRecorderController.this.playStopSound();
                }
                boolean zStopInternal = BaseRecorderController.this.stopInternal();
                BaseRecorderController.this.playStopSound();
                synchronized (BaseRecorderController.this.mStateLock) {
                    if (!BaseRecorderController.this.mRecorder.isErrorOnStart()) {
                        BaseRecorderController.this.notifyFinishResult(zStopInternal ? RecorderController.Result.SUCCESS : RecorderController.Result.FAIL);
                    }
                }
            }
        }
    }

    protected boolean stopInternal() {
        trace("stopInternal() E");
        if (this.mStorageWriteNotifier != null) {
            this.mStorageWriteNotifier = null;
        }
        try {
            try {
                waitUntilFirstVideoAndAudioFrameWritten();
                this.mReferenceClock.stop();
                if (this.mIsCameraErrorDetected) {
                    this.mRecorder.stopOnCameraError();
                } else if (this.mRecorder.isAsyncStopSupported()) {
                    this.mRecorder.stopAsync();
                    this.mListener.onRecordStopped(false);
                    this.mRecorder.waitUntilStopCompleted();
                } else {
                    this.mRecorder.stop();
                }
                this.mRecorder.reset();
                trace("stopInternal() X");
                return true;
            } catch (RuntimeException e) {
                trace("stopInternal() X failed : " + e.getMessage());
                this.mRecorder.reset();
                return false;
            }
        } catch (Throwable th) {
            this.mRecorder.reset();
            throw th;
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void pause() throws RecorderException {
        trace("pause() E");
        synchronized (this.mStateLock) {
            if (!verifyState(State.STARTING, State.RECORDING)) {
                trace("pause() X failed : illegal state");
                throw new RecorderException("Fail to verify state. state:" + this.mState.name());
            }
            changeTo(State.PAUSED);
            executeInBackground(new PauseTask());
        }
        trace("pause() X");
    }

    private class PauseTask implements Runnable {
        private PauseTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (BaseRecorderController.this.mStateLock) {
                if (BaseRecorderController.this.verifyState(State.RELEASING, State.RELEASED)) {
                    BaseRecorderController.trace("Fail to verify state in PauseTask. state:" + BaseRecorderController.this.mState.name());
                } else {
                    if (BaseRecorderController.this.pauseInternal()) {
                        return;
                    }
                    BaseRecorderController.this.notifyError();
                }
            }
        }
    }

    protected boolean pauseInternal() {
        trace("pauseInternal() E");
        try {
            waitUntilFirstVideoAndAudioFrameWritten();
            this.mReferenceClock.stop();
            this.mRecorder.pause();
            trace("pauseInternal() X");
            return true;
        } catch (RuntimeException e) {
            trace("pauseInternal() X failed : " + e.getMessage());
            this.mRecorder.reset();
            return false;
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void resume() throws RecorderException {
        trace("resume() E");
        synchronized (this.mStateLock) {
            if (!verifyState(State.PAUSED)) {
                trace("resume() X failed : illegal state");
                throw new RecorderException("Fail to verify state. state:" + this.mState.name());
            }
            changeTo(State.RECORDING);
            executeInBackground(new ResumeTask());
        }
        trace("resume() X");
    }

    private class ResumeTask implements Runnable {
        private ResumeTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (BaseRecorderController.this.mStateLock) {
                if (BaseRecorderController.this.verifyState(State.RELEASING, State.RELEASED)) {
                    BaseRecorderController.trace("Fail to verify state in ResumeTask. state:" + BaseRecorderController.this.mState.name());
                } else {
                    if (BaseRecorderController.this.resumeInternal()) {
                        return;
                    }
                    BaseRecorderController.this.notifyError();
                }
            }
        }
    }

    protected boolean resumeInternal() {
        trace("resumeInternal() E");
        try {
            this.mRecorder.resume();
            if (!this.mIsAdjustRecordingTimeByRecorderNotification) {
                this.mReferenceClock.resume();
            }
            trace("resumeInternal() X");
            return true;
        } catch (RuntimeException e) {
            trace("resumeInternal() X failed : " + e.getMessage());
            this.mRecorder.reset();
            return false;
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public boolean release() {
        trace("release() E");
        synchronized (this.mStateLock) {
            if (verifyState(State.RELEASING, State.RELEASED)) {
                trace("release() X already released");
                return true;
            }
            if (verifyState(State.STARTING, State.RECORDING, State.PAUSED)) {
                try {
                    stop();
                } catch (RecorderException e) {
                    CamLog.m79e("release() X failed : " + e.getMessage());
                    return false;
                }
            }
            boolean zVerifyState = verifyState(State.STOPPING, State.IDLE, State.PREPARED);
            changeTo(State.RELEASING);
            if (zVerifyState) {
                executeInBackground(new Runnable() { // from class: com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController.1
                    @Override // java.lang.Runnable
                    public void run() {
                        synchronized (BaseRecorderController.this.mStateLock) {
                            if (BaseRecorderController.this.verifyState(State.RELEASED)) {
                                BaseRecorderController.trace("release() X already released on the other");
                                return;
                            }
                            BaseRecorderController.this.releaseInternal();
                            synchronized (BaseRecorderController.this.mStateLock) {
                                BaseRecorderController.this.changeTo(State.RELEASED);
                            }
                        }
                    }
                });
            } else {
                synchronized (this.mStateLock) {
                    changeTo(State.RELEASED);
                }
            }
            trace("release() X success");
            return true;
        }
    }

    protected void releaseInternal() {
        this.mRecorder.release();
        this.mRecorderAccessThread.quitSafely();
        this.mRecordingSurface = null;
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void setLocation(Location location) {
        this.mRecorder.setLocation(location);
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void setMaxDurationMillis(long j) {
        this.mRecorder.setMaxDurationMillis(j);
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void setMaxFileSizeBytes(long j) {
        this.mRecorder.setMaxFileSizeBytes(j);
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void setOrientationHint(int i) {
        this.mRecorder.setOrientationHint(i);
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void setUserSoundSetting(boolean z) {
        this.mIsUserSoundSettingOn = z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playStopSound() {
        boolean z;
        CameraActionSound cameraActionSound;
        trace("playStopSound() E required:" + shouldPlayStopSound());
        if (shouldPlayStopSound()) {
            synchronized (this.mIsStopSoundAlreadyPlayedLock) {
                trace("playStopSound() is-already-played:" + this.mIsStopSoundAlreadyPlayed);
                if (this.mIsStopSoundAlreadyPlayed) {
                    z = false;
                } else {
                    this.mIsStopSoundAlreadyPlayed = true;
                    z = true;
                }
            }
            if (z && (cameraActionSound = getCameraActionSound()) != null) {
                cameraActionSound.play(CameraActionSound.Type.STOP_VIDEO_RECORDING, true);
            }
        }
        trace("playStopSound() X");
    }

    protected void waitUntilFirstVideoAndAudioFrameWritten() {
        trace("waitUntilFirstVideoAndAudioFrameWritten() E");
        try {
            if (this.mWaitUntilWriting != null) {
                CamLog.m77d("mWaitUntilWriting.await(" + this.mMinDurationMillis + ") : E");
                if (!this.mWaitUntilWriting.await(this.mMinDurationMillis, TimeUnit.MILLISECONDS)) {
                    trace("waitUntilFirstVideoAndAudioFrameWritten() timed-out");
                }
            } else {
                Thread.sleep(this.mMinDurationMillis, 0);
            }
        } catch (InterruptedException unused) {
            trace("waitUntilFirstVideoAndAudioFrameWritten() interrupted at mWaitUntilWriting.await()");
        }
        trace("waitUntilFirstVideoAndAudioFrameWritten() X");
    }

    protected void notifyError() {
        this.mCallbackHandler.post(new OnErrorTask());
    }

    private class OnErrorTask implements Runnable {
        private OnErrorTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            BaseRecorderController.trace("onError() E");
            synchronized (BaseRecorderController.this.mStateLock) {
                if (BaseRecorderController.this.verifyState(State.IDLE, State.RELEASING)) {
                    return;
                }
                BaseRecorderController.this.playStopSound();
                if (BaseRecorderController.this.mWaitUntilWriting != null) {
                    while (BaseRecorderController.this.mWaitUntilWriting.getCount() > 0) {
                        BaseRecorderController.this.mWaitUntilWriting.countDown();
                    }
                }
                BaseRecorderController.this.mListener.onRecordError(0, 0);
                BaseRecorderController.trace("onError() X");
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyFinishResult(RecorderController.Result result) {
        this.mCallbackHandler.post(new NotifyFinishResult(result));
    }

    private class NotifyFinishResult implements Runnable {
        private final RecorderController.Result mResult;

        public NotifyFinishResult(RecorderController.Result result) {
            this.mResult = result;
        }

        @Override // java.lang.Runnable
        public void run() {
            boolean zVerifyState;
            BaseRecorderController.trace("notifyFinishResult() E result:" + this.mResult.name());
            int i = C10998.f272xf3b3cb61[this.mResult.ordinal()];
            if (i == 1 || i == 2) {
                synchronized (BaseRecorderController.this.mStateLock) {
                    zVerifyState = BaseRecorderController.this.verifyState(State.STOPPING, State.RELEASING, State.RELEASED);
                }
                if (zVerifyState) {
                    BaseRecorderController.this.mListener.onRecordFinished(this.mResult);
                }
                synchronized (BaseRecorderController.this.mStateLock) {
                    BaseRecorderController.this.mReferenceClock.reset(Math.max(BaseRecorderController.this.mReferenceClock.elapsedTimeMillis(), BaseRecorderController.this.mLastNotifyDurationMillis));
                    if (!BaseRecorderController.this.verifyState(State.RELEASING, State.RELEASED)) {
                        BaseRecorderController.this.changeTo(State.IDLE);
                    }
                }
            } else if (i == 3 || i == 4) {
                BaseRecorderController.this.mListener.onRecordFinished(this.mResult);
            }
            BaseRecorderController.trace("notifyFinishResult() X");
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController$8 */
    static /* synthetic */ class C10998 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$recorder$RecorderController$Result */
        static final /* synthetic */ int[] f272xf3b3cb61;

        static {
            int[] iArr = new int[RecorderController.Result.values().length];
            f272xf3b3cb61 = iArr;
            try {
                iArr[RecorderController.Result.SUCCESS.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f272xf3b3cb61[RecorderController.Result.FAIL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f272xf3b3cb61[RecorderController.Result.MAX_DURATION_REACHED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f272xf3b3cb61[RecorderController.Result.MAX_FILESIZE_REACHED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyDuration(long j) {
        if (this.mLastNotifyDurationMillis >= j) {
            return;
        }
        this.mLastNotifyDurationMillis = j;
        if (!this.mIsAdjustRecordingTimeByRecorderNotification || this.mReferenceClock.isMeasuring()) {
            return;
        }
        synchronized (this.mStateLock) {
            if (verifyState(State.STARTING, State.RECORDING)) {
                this.mReferenceClock.reset(j);
                this.mReferenceClock.resume();
            }
        }
        Storage.StorageWriteNotifier storageWriteNotifier = this.mStorageWriteNotifier;
        if (storageWriteNotifier != null) {
            storageWriteNotifier.notifyWriteStorage();
        }
        this.mListener.onRecordProgress(j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void displayMaxDuration() {
        long j = this.mMaxDurationMillis;
        if (j > 0) {
            long j2 = this.mLastNotifyDurationMillis;
            if (j - j2 < 0 || j - j2 >= 1000) {
                return;
            }
            this.mCallbackHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.recorder.defaultrecorder.BaseRecorderController.7
                @Override // java.lang.Runnable
                public void run() {
                    BaseRecorderController baseRecorderController = BaseRecorderController.this;
                    baseRecorderController.notifyDuration(baseRecorderController.mMaxDurationMillis);
                }
            });
        }
    }

    @Override // com.sonymobile.cinemapro.recorder.RecorderController
    public void setStorageWriteNotifier(Storage.StorageWriteNotifier storageWriteNotifier) {
        this.mStorageWriteNotifier = storageWriteNotifier;
    }
}
