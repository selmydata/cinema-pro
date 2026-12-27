package com.sonymobile.cinemapro.recorder;

import android.media.AudioDeviceCallback;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.media.AudioRecord;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.os.Process;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.parameters.AudioLevel;
import com.sonymobile.cinemapro.setting.parameters.Mic;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.jvm.internal.ShortCompanionObject;

/* JADX INFO: loaded from: classes.dex */
public class AudioDeviceManager {
    private static final int AUDIO_ALLOCATE_BUFFER_SIZE = 65536;
    private static final int AUDIO_LEVEL_MIN_DBFS = -96;
    private static final int AUDIO_READ_SAMPLING_RATE = 25;
    private static final int AUDIO_SAMPLE_PEAK_16BIT = 32767;
    private static final int BYTE_PER_SAMPLE_16BIT = 2;
    private static final int CHANNEL_COUNT = 2;
    private static final String REAR_MIC_ADDRESS = "back";
    private static final int RECORDER_AUDIO_ENCODING_FORMAT = 2;
    private static final int SAMPLING_RATE = 48000;
    private static final String TAG = "AudioDeviceManager";
    private static AudioDeviceManager sInstance = new AudioDeviceManager();
    private AudioLevel mAudioLevel;
    private AudioManager mAudioManager;
    private AudioRecord mAudioRecord;
    private int mBufferSizeInShort;
    private Thread mRecordingThread;
    private int mAudioSource = 5;
    private CountDownLatch mLatch = null;
    private Map<AudioDeviceType, AudioDeviceInfo> mAudioDeviceInfos = new HashMap();
    private AtomicBoolean mIsEnabled = new AtomicBoolean(false);
    private final CopyOnWriteArrayList<AudioRecorderListener> mAudioLevelListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<AudioEnableStateChangedListener> mAudioEnableStateChangedListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<AudioResourceChangedListener> mAudioResourceChangedListeners = new CopyOnWriteArrayList<>();
    private final AudioDeviceCallback mAudioDeviceCallback = new AudioDeviceCallback() { // from class: com.sonymobile.cinemapro.recorder.AudioDeviceManager.1
        @Override // android.media.AudioDeviceCallback
        public void onAudioDevicesAdded(AudioDeviceInfo[] audioDeviceInfoArr) {
            super.onAudioDevicesAdded(audioDeviceInfoArr);
            if (AudioDeviceManager.this.updateAudioSource()) {
                AudioDeviceManager.this.mHandler.sendRestart();
            }
        }

        @Override // android.media.AudioDeviceCallback
        public void onAudioDevicesRemoved(AudioDeviceInfo[] audioDeviceInfoArr) {
            super.onAudioDevicesRemoved(audioDeviceInfoArr);
            if (AudioDeviceManager.this.updateAudioSource()) {
                AudioDeviceManager.this.mHandler.sendRestart();
            }
        }
    };
    private State mState = State.UNINITIALIZED;
    private final AudioHandler mHandler = new AudioHandler();

    private enum AudioDeviceType {
        LR,
        REAR,
        EXTERNAL_MIC
    }

    public interface AudioEnableStateChangedListener {
        void onEnableStateChanged(boolean z);
    }

    public interface AudioRecorderListener {
        void onError();

        void onReportAudioLevel(int[] iArr);
    }

    public interface AudioResourceChangedListener {
        void onAudioResourceChanged();
    }

    private enum State {
        UNINITIALIZED,
        PROXY,
        ACTIVE,
        ERROR
    }

    public int getAudioChannelsCount() {
        return 2;
    }

    private AudioDeviceManager() {
    }

    public static AudioDeviceManager getInstance() {
        return sInstance;
    }

    public void init(boolean z) {
        this.mHandler.sendInit(z);
    }

    public void deinit() {
        this.mHandler.sendDeinit();
    }

    public void start() {
        this.mHandler.sendStart();
    }

    public void stop() {
        Thread thread = this.mRecordingThread;
        this.mRecordingThread = null;
        if (thread != null) {
            thread.interrupt();
        }
        this.mHandler.sendStop();
    }

    public void setEnabled(boolean z) {
        if (z) {
            this.mHandler.sendEnable();
        } else {
            this.mHandler.sendDisable();
        }
    }

    public void postAudioData(short[] sArr) {
        this.mHandler.sendNotify(sArr);
    }

    public void setAudioLevel(AudioLevel audioLevel) {
        this.mHandler.sendAudioLevelChange(audioLevel);
    }

    public void registerAudioRecordListener(AudioRecorderListener audioRecorderListener) {
        this.mAudioLevelListeners.addIfAbsent(audioRecorderListener);
    }

    public void unregisterAudioRecordListener(AudioRecorderListener audioRecorderListener) {
        this.mAudioLevelListeners.remove(audioRecorderListener);
    }

    public void registerAudioEnableStateChangedListener(AudioEnableStateChangedListener audioEnableStateChangedListener) {
        this.mAudioEnableStateChangedListeners.addIfAbsent(audioEnableStateChangedListener);
    }

    public void unregisterAudioEnableStateChangedListener(AudioEnableStateChangedListener audioEnableStateChangedListener) {
        this.mAudioEnableStateChangedListeners.remove(audioEnableStateChangedListener);
    }

    public void registerAudioResourceChangedListener(AudioResourceChangedListener audioResourceChangedListener) {
        this.mAudioResourceChangedListeners.addIfAbsent(audioResourceChangedListener);
    }

    public void unregisterAudioResourceChangedListener(AudioResourceChangedListener audioResourceChangedListener) {
        this.mAudioResourceChangedListeners.remove(audioResourceChangedListener);
    }

    public int getAudioSource() {
        return this.mAudioSource;
    }

    public void onMicSettingChanged() {
        this.mHandler.sendRestart();
    }

    public AudioDeviceInfo getAudioDeviceInfo() {
        if (isExternalMicConnected()) {
            return this.mAudioDeviceInfos.get(AudioDeviceType.EXTERNAL_MIC);
        }
        Mic mic = (Mic) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_MIC);
        if (mic == Mic.LR) {
            return this.mAudioDeviceInfos.get(AudioDeviceType.LR);
        }
        if (mic == Mic.REAR) {
            return this.mAudioDeviceInfos.get(AudioDeviceType.REAR);
        }
        return null;
    }

    public AudioLevel getAudioLevel() {
        return this.mAudioLevel;
    }

    public CountDownLatch requestStopLatch() {
        CountDownLatch countDownLatch;
        synchronized (this) {
            if (this.mLatch != null) {
                CamLog.m79e("latch object already exists.");
            } else {
                this.mLatch = new CountDownLatch(1);
            }
            countDownLatch = this.mLatch;
        }
        return countDownLatch;
    }

    public boolean isEnabled() {
        return this.mIsEnabled.get();
    }

    public boolean isExternalMicConnected() {
        return this.mAudioDeviceInfos.containsKey(AudioDeviceType.EXTERNAL_MIC);
    }

    private boolean isExternalMic(AudioDeviceInfo audioDeviceInfo) {
        int type = audioDeviceInfo.getType();
        return type == 3 || type == 11 || type == 22;
    }

    private boolean isRearMic(AudioDeviceInfo audioDeviceInfo) {
        return PlatformCapability.isRearMicSupported() && audioDeviceInfo.getType() == 15 && REAR_MIC_ADDRESS.equals(audioDeviceInfo.getAddress());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void registerAudioDeviceCallback() {
        if (this.mAudioManager == null) {
            this.mAudioManager = (AudioManager) CinemaProApplication.getContext().getSystemService("audio");
        }
        AudioManager audioManager = this.mAudioManager;
        if (audioManager != null) {
            audioManager.registerAudioDeviceCallback(this.mAudioDeviceCallback, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void unregisterAudioDeviceCallback() {
        AudioManager audioManager = this.mAudioManager;
        if (audioManager != null) {
            audioManager.unregisterAudioDeviceCallback(this.mAudioDeviceCallback);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean updateAudioSource() {
        int audioSource = getAudioSource();
        this.mAudioSource = 5;
        this.mAudioDeviceInfos.clear();
        this.mAudioDeviceInfos.put(AudioDeviceType.LR, null);
        AudioManager audioManager = this.mAudioManager;
        if (audioManager != null) {
            for (AudioDeviceInfo audioDeviceInfo : audioManager.getDevices(1)) {
                if (isRearMic(audioDeviceInfo)) {
                    this.mAudioDeviceInfos.put(AudioDeviceType.REAR, audioDeviceInfo);
                } else if (isExternalMic(audioDeviceInfo)) {
                    this.mAudioSource = 9;
                    this.mAudioDeviceInfos.put(AudioDeviceType.EXTERNAL_MIC, audioDeviceInfo);
                }
            }
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("[Current AudioSource, Previous AudioSource][" + getAudioSource() + ", " + audioSource + "]");
        }
        boolean z = audioSource != getAudioSource();
        if (z) {
            Iterator<AudioResourceChangedListener> it = this.mAudioResourceChangedListeners.iterator();
            while (it.hasNext()) {
                it.next().onAudioResourceChanged();
            }
            ResearchUtil.getInstance().setIsExternalMic(isExternalMicConnected());
        }
        return z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startRecorder() {
        if (CamLog.DEBUG) {
            CamLog.m77d(TAG, " startRecorder");
        }
        if (!this.mIsEnabled.get()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("AudioRecord is not started during disabled.");
            }
        } else if (this.mAudioRecord != null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("AudioRecord is already initialized.");
            }
        } else {
            configureRecorder(getAudioChannelsCount() == 1 ? 16 : 12, 65536);
            try {
                captureAudioData();
            } catch (IllegalStateException e) {
                CamLog.m79e(TAG, "Start record failed." + e.getMessage());
                this.mHandler.sendError();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopRecorder() {
        AudioRecord audioRecord;
        if (CamLog.DEBUG) {
            CamLog.m77d(TAG, " stopRecorder");
        }
        if (this.mState == State.ACTIVE && (audioRecord = this.mAudioRecord) != null) {
            try {
                audioRecord.stop();
                this.mAudioRecord.release();
                this.mAudioRecord = null;
            } catch (IllegalStateException e) {
                CamLog.m79e(TAG, "Stop record failed." + e.getMessage());
                this.mHandler.sendError();
            }
        }
        countDownLatch();
    }

    private void configureRecorder(int i, int i2) {
        AudioRecord audioRecord = new AudioRecord(getAudioSource(), 48000, i, 2, i2);
        this.mAudioRecord = audioRecord;
        audioRecord.setPreferredDevice(getAudioDeviceInfo());
        this.mBufferSizeInShort = i2 / 2;
        if (CamLog.DEBUG) {
            CamLog.m77d(TAG, " AudioRecord state = " + this.mAudioRecord.getState());
        }
    }

    private void captureAudioData() throws IllegalStateException {
        AudioRecord audioRecord = this.mAudioRecord;
        if (audioRecord != null) {
            audioRecord.startRecording();
            Thread thread = new Thread(new Runnable() { // from class: com.sonymobile.cinemapro.recorder.AudioDeviceManager.2
                @Override // java.lang.Runnable
                public void run() {
                    Process.setThreadPriority(-16);
                    AudioDeviceManager.this.captureAudio();
                }
            }, "AudioCapture Thread");
            this.mRecordingThread = thread;
            thread.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void captureAudio() {
        int audioChannelsCount = (getAudioChannelsCount() * 96000) / 25;
        if (audioChannelsCount > 0) {
            this.mBufferSizeInShort = audioChannelsCount / 2;
        }
        int i = this.mBufferSizeInShort;
        short[] sArr = new short[i];
        while (true) {
            AudioRecord audioRecord = this.mAudioRecord;
            if (audioRecord == null || audioRecord.getRecordingState() != 3 || this.mState != State.ACTIVE) {
                return;
            }
            int i2 = this.mAudioRecord.read(sArr, 0, this.mBufferSizeInShort);
            if (i2 > 0) {
                for (int i3 = 0; i3 < i; i3++) {
                    double multiplyingFactor = ((double) sArr[i3]) * this.mAudioLevel.getMultiplyingFactor();
                    if (multiplyingFactor > 32767.0d) {
                        sArr[i3] = ShortCompanionObject.MAX_VALUE;
                        if (CamLog.DEBUG) {
                            CamLog.m77d(TAG, " Audio data exceeds the range of short data type double: " + multiplyingFactor + ", short: " + ((int) sArr[i3]));
                        }
                    } else if (multiplyingFactor < -32768.0d) {
                        sArr[i3] = ShortCompanionObject.MIN_VALUE;
                        if (CamLog.DEBUG) {
                            CamLog.m77d(TAG, " Audio data exceeds the range of short data type double: " + multiplyingFactor + ", short: " + ((int) sArr[i3]));
                        }
                    } else {
                        sArr[i3] = (short) multiplyingFactor;
                    }
                }
                short[] sArr2 = new short[i2];
                System.arraycopy(sArr, 0, sArr2, 0, i2);
                this.mHandler.sendNotify(sArr2);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyAudioLevel(short[] sArr) {
        Iterator<AudioRecorderListener> it = this.mAudioLevelListeners.iterator();
        while (it.hasNext()) {
            it.next().onReportAudioLevel(calculateAudioLevel(sArr, getAudioChannelsCount()));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyEnableStateChanged(boolean z) {
        Iterator<AudioEnableStateChangedListener> it = this.mAudioEnableStateChangedListeners.iterator();
        while (it.hasNext()) {
            it.next().onEnableStateChanged(z);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void initAudioLevel() {
        this.mAudioLevel = (AudioLevel) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_AUDIO_LEVEL);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void changeAudioLevel(AudioLevel audioLevel) {
        this.mAudioLevel = audioLevel;
        CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_AUDIO_LEVEL, this.mAudioLevel);
        CinemaSettings.getInstance().apply();
    }

    private static int[] calculateAudioLevel(short[] sArr, int i) {
        int[] iArr = new int[i];
        for (int i2 = 0; i2 < i; i2++) {
            int iAbs = 0;
            int i3 = i2;
            while (i3 < sArr.length) {
                if (iAbs < Math.abs((int) sArr[i3])) {
                    iAbs = Math.abs((int) sArr[i3]);
                }
                i3 += i;
            }
            iArr[i2] = iAbs == 0 ? -96 : (int) (Math.log10(((double) iAbs) / 32767.0d) * 20.0d);
        }
        return iArr;
    }

    private void countDownLatch() {
        synchronized (this) {
            CountDownLatch countDownLatch = this.mLatch;
            if (countDownLatch == null) {
                return;
            }
            countDownLatch.countDown();
            this.mLatch = null;
        }
    }

    private class AudioHandler implements Handler.Callback {
        private static final int MESSAGE_AUDIO_LEVEL_CHANGE = 7;
        private static final int MESSAGE_DEINIT = 1;
        private static final int MESSAGE_DISABLE = 9;
        private static final int MESSAGE_ENABLE = 8;
        private static final int MESSAGE_ERROR = 5;
        private static final int MESSAGE_INIT = 0;
        private static final int MESSAGE_NOTIFY = 6;
        private static final int MESSAGE_NOTIFY_ENABLE_STATE_CHANGE = 10;
        private static final int MESSAGE_RESTART = 4;
        private static final int MESSAGE_START = 2;
        private static final int MESSAGE_STOP = 3;
        private static final String TAG = "AudioHandler";
        private final Handler mHandler;
        private final Looper mLooper;

        public AudioHandler() {
            HandlerThread handlerThread = new HandlerThread(TAG);
            handlerThread.start();
            Looper looper = handlerThread.getLooper();
            this.mLooper = looper;
            this.mHandler = new Handler(looper, this);
            AudioDeviceManager.this.mState = State.UNINITIALIZED;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (CamLog.DEBUG && message.what != 6) {
                CamLog.m77d(TAG, " msg.what = " + message.what + ", mState = " + AudioDeviceManager.this.mState);
            }
            switch (message.what) {
                case 0:
                    sendEnableStateChange(((Boolean) message.obj).booleanValue());
                    if (AudioDeviceManager.this.mState != State.ACTIVE) {
                        AudioDeviceManager.this.registerAudioDeviceCallback();
                        AudioDeviceManager.this.updateAudioSource();
                        AudioDeviceManager.this.initAudioLevel();
                        AudioDeviceManager.this.mState = State.PROXY;
                    }
                    return false;
                case 1:
                    if (AudioDeviceManager.this.mState != State.UNINITIALIZED) {
                        AudioDeviceManager.this.unregisterAudioDeviceCallback();
                        AudioDeviceManager.this.mState = State.UNINITIALIZED;
                    }
                    return false;
                case 2:
                    if (AudioDeviceManager.this.mState == State.PROXY) {
                        AudioDeviceManager.this.startRecorder();
                        AudioDeviceManager.this.mState = State.ACTIVE;
                    }
                    return false;
                case 3:
                    AudioDeviceManager.this.stopRecorder();
                    if (AudioDeviceManager.this.mState == State.ACTIVE) {
                        AudioDeviceManager.this.mState = State.PROXY;
                    }
                    return false;
                case 4:
                    if (AudioDeviceManager.this.mState == State.ACTIVE) {
                        AudioDeviceManager.this.stopRecorder();
                        AudioDeviceManager.this.startRecorder();
                    }
                    return false;
                case 5:
                    onError();
                    return false;
                case 6:
                    AudioDeviceManager.this.notifyAudioLevel((short[]) message.obj);
                    return false;
                case 7:
                    AudioDeviceManager.this.changeAudioLevel((AudioLevel) message.obj);
                    return false;
                case 8:
                    sendEnableStateChange(true);
                    if (AudioDeviceManager.this.mState == State.ACTIVE) {
                        AudioDeviceManager.this.startRecorder();
                    }
                    return false;
                case 9:
                    sendEnableStateChange(false);
                    AudioDeviceManager.this.stopRecorder();
                    return false;
                case 10:
                    AudioDeviceManager.this.notifyEnableStateChanged(((Boolean) message.obj).booleanValue());
                    return false;
                default:
                    return false;
            }
        }

        private void removeAllMessages() {
            Handler handler = this.mHandler;
            if (handler != null) {
                handler.removeMessages(0);
                this.mHandler.removeMessages(1);
                this.mHandler.removeMessages(2);
                this.mHandler.removeMessages(3);
                this.mHandler.removeMessages(4);
                this.mHandler.removeMessages(5);
                this.mHandler.removeMessages(6);
                this.mHandler.removeMessages(8);
                this.mHandler.removeMessages(9);
                this.mHandler.removeMessages(10);
            }
        }

        public void sendInit(boolean z) {
            sendSetupMessageCommand(0, z);
        }

        public void sendDeinit() {
            sendMessageCommand(1);
        }

        public void sendStart() {
            sendMessageCommand(2);
        }

        public void sendStop() {
            sendMessageCommand(3);
        }

        public void sendRestart() {
            sendMessageCommand(4);
        }

        public void sendNotify(short[] sArr) {
            sendMessageCommand(6, sArr);
        }

        public void sendAudioLevelChange(AudioLevel audioLevel) {
            sendMessageCommand(7, audioLevel);
        }

        public void sendEnable() {
            sendMessageCommand(8);
        }

        public void sendDisable() {
            sendMessageCommand(9);
        }

        public void sendEnableStateChange(boolean z) {
            if (AudioDeviceManager.this.mIsEnabled.get() != z) {
                AudioDeviceManager.this.mIsEnabled.set(z);
                sendMessageCommand(10, z);
            }
        }

        public void sendError() {
            sendMessageCommand(5);
        }

        private void onError() {
            AudioDeviceManager.this.mState = State.ERROR;
            Iterator it = AudioDeviceManager.this.mAudioLevelListeners.iterator();
            while (it.hasNext()) {
                ((AudioRecorderListener) it.next()).onError();
            }
        }

        private void sendMessageCommand(int i) {
            Handler handler = this.mHandler;
            if (handler != null) {
                handler.removeMessages(i);
                this.mHandler.sendEmptyMessage(i);
            }
        }

        private void sendMessageCommand(int i, short[] sArr) {
            Handler handler = this.mHandler;
            if (handler != null) {
                handler.removeMessages(i);
                this.mHandler.obtainMessage(i, sArr).sendToTarget();
            }
        }

        private void sendMessageCommand(int i, AudioLevel audioLevel) {
            Handler handler = this.mHandler;
            if (handler != null) {
                handler.removeMessages(i);
                this.mHandler.obtainMessage(i, audioLevel).sendToTarget();
            }
        }

        private void sendMessageCommand(int i, boolean z) {
            Handler handler = this.mHandler;
            if (handler != null) {
                handler.removeMessages(i);
                this.mHandler.obtainMessage(i, Boolean.valueOf(z)).sendToTarget();
            }
        }

        private void sendSetupMessageCommand(int i, boolean z) {
            removeAllMessages();
            Handler handler = this.mHandler;
            if (handler != null) {
                handler.obtainMessage(i, Boolean.valueOf(z)).sendToTarget();
            }
        }
    }
}
