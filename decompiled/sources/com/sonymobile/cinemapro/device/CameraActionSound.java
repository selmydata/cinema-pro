package com.sonymobile.cinemapro.device;

import android.content.Context;
import android.media.AudioAttributes;
import android.media.SoundPool;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import java.io.File;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Future;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class CameraActionSound {
    private static final int NUM_SOUND_STREAMS = 1;
    private static final int RELEASE_MEDIA_ACTION_SOUND_DELAY_MILLIS = 4000;
    private static final int SOUND_POOL_INVALID_SAMPLE_ID = 0;
    private static final int SOUND_POOL_LOAD_PRIORITY = 1;
    private static final String THREAD_NAME = "CAS#Main";
    private static final String THREAD_NAME_ONETIME = "CAS#Onetime";
    private final Context mApplicationContext;
    private ScheduledExecutorService mSoundExecutor;
    private SoundPool mSoundPool;
    private final Map<Type, Sound> mSoundMap = new ConcurrentHashMap();
    private final Object mSoundMapLock = new Object();
    private boolean mIsReleased = false;

    public CameraActionSound(Context context) {
        this.mApplicationContext = context;
        SoundPool soundPoolCreateSoundPool = createSoundPool();
        this.mSoundPool = soundPoolCreateSoundPool;
        soundPoolCreateSoundPool.setOnLoadCompleteListener(new SoundPoolLoadCompleteListener());
        this.mSoundExecutor = ThreadUtil.buildScheduledExecutor(THREAD_NAME, 10);
        initializeMaps();
    }

    private static SoundPool createSoundPool() {
        return new SoundPool.Builder().setMaxStreams(1).setAudioAttributes(new AudioAttributes.Builder().setUsage(13).setFlags(1).setContentType(4).build()).build();
    }

    private void initializeMaps() {
        synchronized (this.mSoundMapLock) {
            this.mSoundMap.clear();
            for (Type type : Type.values()) {
                this.mSoundMap.put(type, new Sound(this.mApplicationContext, this.mSoundPool, type));
            }
        }
    }

    public void load(Type type) {
        final Sound sound;
        synchronized (this) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked isReleased:" + this.mIsReleased + " type:" + type);
            }
            if (this.mIsReleased) {
                return;
            }
            synchronized (this.mSoundMapLock) {
                sound = this.mSoundMap.get(type);
            }
            this.mSoundExecutor.submit(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraActionSound.1
                @Override // java.lang.Runnable
                public void run() {
                    Sound sound2 = sound;
                    if (sound2 != null) {
                        sound2.load();
                    }
                }
            });
        }
    }

    public void play(Type type, boolean z) {
        final Sound sound;
        Future<?> futureSubmit;
        synchronized (this) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoked isReleased:" + this.mIsReleased + " name:" + type + " sync:" + z);
            }
            if (this.mIsReleased) {
                playSoundByTemporarySoundPool(this.mApplicationContext, type);
                futureSubmit = null;
            } else {
                synchronized (this.mSoundMapLock) {
                    sound = this.mSoundMap.get(type);
                }
                futureSubmit = this.mSoundExecutor.submit(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraActionSound.2
                    @Override // java.lang.Runnable
                    public void run() {
                        Sound sound2 = sound;
                        if (sound2 != null) {
                            sound2.play();
                        }
                    }
                });
            }
        }
        if (!z || futureSubmit == null) {
            return;
        }
        try {
            futureSubmit.get();
        } catch (InterruptedException | ExecutionException e) {
            CamLog.m78e("play(): Failed to wait for completion.", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void playSoundBySampleId(SoundPool soundPool, int i) {
        soundPool.play(i, 1.0f, 1.0f, 0, 0, 1.0f);
    }

    private static void playSoundByTemporarySoundPool(Context context, Type type) {
        final SoundPool soundPoolCreateSoundPool = createSoundPool();
        soundPoolCreateSoundPool.setOnLoadCompleteListener(new SoundPool.OnLoadCompleteListener() { // from class: com.sonymobile.cinemapro.device.CameraActionSound.3
            @Override // android.media.SoundPool.OnLoadCompleteListener
            public void onLoadComplete(SoundPool soundPool, int i, int i2) {
                if (i2 == 0) {
                    CameraActionSound.playSoundBySampleId(soundPool, i);
                }
            }
        });
        String soundFile = type.getSoundFile();
        if (soundFile != null) {
            soundPoolCreateSoundPool.load(soundFile, 1);
        } else {
            soundPoolCreateSoundPool.load(context, type.resourceId, 1);
        }
        ThreadUtil.buildScheduledExecutor(THREAD_NAME_ONETIME).schedule(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraActionSound.4
            @Override // java.lang.Runnable
            public void run() {
                soundPoolCreateSoundPool.release();
            }
        }, 4000L, TimeUnit.MILLISECONDS);
    }

    public void release() {
        synchronized (this) {
            CamLog.m77d("invoked isReleased:" + this.mIsReleased);
            if (!this.mIsReleased) {
                this.mIsReleased = true;
                releaseDelay(this.mSoundExecutor);
                this.mSoundExecutor.shutdown();
                this.mSoundExecutor = null;
            }
        }
    }

    private void releaseDelay(ScheduledExecutorService scheduledExecutorService) {
        scheduledExecutorService.schedule(new Runnable() { // from class: com.sonymobile.cinemapro.device.CameraActionSound.5
            @Override // java.lang.Runnable
            public void run() {
                if (CameraActionSound.this.mSoundPool != null) {
                    synchronized (CameraActionSound.this.mSoundMapLock) {
                        CameraActionSound.this.mSoundMap.clear();
                    }
                    CameraActionSound.this.mSoundPool.release();
                    CameraActionSound.this.mSoundPool = null;
                }
            }
        }, 4000L, TimeUnit.MILLISECONDS);
    }

    public enum Type {
        SHUTTER_CLICK("camera_click.ogg", C1007R.raw.camera_click),
        START_VIDEO_RECORDING("VideoRecord.ogg", C1007R.raw.video_record),
        STOP_VIDEO_RECORDING("VideoStop.ogg", C1007R.raw.video_record),
        SHUTTER_CLICK_FIRST_HALF("camera_click_first_half.ogg", C1007R.raw.camera_click_first_half),
        SHUTTER_CLICK_SECOND_HALF("camera_click_second_half.ogg", C1007R.raw.camera_click_second_half);

        private final String[] SOUND_DIRS = {"/product/media/audio/ui/", "/system/media/audio/ui/"};
        private final int resourceId;
        private final String soundName;

        Type(String str, int i) {
            this.soundName = str;
            this.resourceId = i;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public String getSoundFile() {
            if (new File(this.SOUND_DIRS[0] + this.soundName).exists()) {
                return this.SOUND_DIRS[0] + this.soundName;
            }
            if (new File(this.SOUND_DIRS[1] + this.soundName).exists()) {
                return this.SOUND_DIRS[1] + this.soundName;
            }
            return null;
        }
    }

    private static class Sound {
        private final Context applicationContext;
        private int sampleId;
        private final SoundPool soundPool;
        private State state;
        private final Type type;

        private enum State {
            NOT_LOADED,
            LOADING,
            LOADING_PLAY_REQUESTED,
            LOADED
        }

        private Sound(Context context, SoundPool soundPool, Type type) {
            this.applicationContext = context;
            this.soundPool = soundPool;
            this.type = type;
            initializeState();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized int getSampleId() {
            return this.sampleId;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void load() {
            int iLoad;
            if (C10426.f262x181450be[this.state.ordinal()] == 1) {
                String soundFile = this.type.getSoundFile();
                if (soundFile != null) {
                    iLoad = this.soundPool.load(soundFile, 1);
                } else {
                    iLoad = this.soundPool.load(this.applicationContext, this.type.resourceId, 1);
                }
                if (iLoad <= 0) {
                    if (CamLog.DEBUG) {
                        CamLog.m79e("Failed to load: " + this.type);
                    }
                } else {
                    this.sampleId = iLoad;
                    this.state = State.LOADING;
                }
            } else {
                CamLog.m79e("loadSound() called with unexpected state: " + this.state + " for: " + this.type);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void onLoadSuccess() {
            int i = C10426.f262x181450be[this.state.ordinal()];
            if (i == 2) {
                this.state = State.LOADED;
            } else if (i == 3) {
                this.state = State.LOADED;
                play();
            } else {
                CamLog.m79e("onLoaded() called in unexpected state:" + this.state);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void play() {
            int i = C10426.f262x181450be[this.state.ordinal()];
            if (i == 1) {
                load();
                if (this.sampleId <= 0) {
                    CamLog.m79e("Failed to load sound: " + this.type);
                } else {
                    this.state = State.LOADING_PLAY_REQUESTED;
                }
            } else if (i == 2) {
                this.state = State.LOADING_PLAY_REQUESTED;
            } else if (i == 4) {
                CameraActionSound.playSoundBySampleId(this.soundPool, this.sampleId);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void initializeState() {
            this.state = State.NOT_LOADED;
            this.sampleId = 0;
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.device.CameraActionSound$6 */
    static /* synthetic */ class C10426 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$device$CameraActionSound$Sound$State */
        static final /* synthetic */ int[] f262x181450be;

        static {
            int[] iArr = new int[Sound.State.values().length];
            f262x181450be = iArr;
            try {
                iArr[Sound.State.NOT_LOADED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f262x181450be[Sound.State.LOADING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f262x181450be[Sound.State.LOADING_PLAY_REQUESTED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f262x181450be[Sound.State.LOADED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    private class SoundPoolLoadCompleteListener implements SoundPool.OnLoadCompleteListener {
        private SoundPoolLoadCompleteListener() {
        }

        @Override // android.media.SoundPool.OnLoadCompleteListener
        public void onLoadComplete(SoundPool soundPool, int i, int i2) {
            Sound sound;
            for (Type type : Type.values()) {
                synchronized (CameraActionSound.this.mSoundMapLock) {
                    sound = (Sound) CameraActionSound.this.mSoundMap.get(type);
                }
                if (sound != null && sound.getSampleId() == i) {
                    if (i2 == 0) {
                        sound.onLoadSuccess();
                    } else {
                        sound.initializeState();
                    }
                }
            }
        }
    }
}
