package com.sonymobile.cinemapro.parameter;

import android.content.Context;
import android.os.Build;
import android.os.SystemClock;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.configuration.SharedPreferencesConstants;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.setting.SharedPreferencesAccessor;
import com.sonymobile.cinemapro.setting.UserSettingsLoader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes.dex */
public class UserSettingsLoaderImpl implements UserSettingsLoader {
    private static final String FINGERPRINT_KEY = "android.os.Build.FINGERPRINT";
    private static final String THREAD_NAME = "SettingLoadTask";
    private final ModeIndependentParams mCommonParameters;
    private final Context mContext;
    private final ExecutorService mSetupExecutor;
    private final SharedPreferencesAccessor mSharedPrefsAccessor;
    private final Map<CapturingMode, Parameters> mParametersEntries = new HashMap();
    private final LinkedList<UserSettingsLoader.OnLoadCompletedListener> mListeners = new LinkedList<>();
    private final Object mEntryLock = new Object();
    private boolean mIsCompleted = false;
    private Future<?> mLoadTaskFuture = null;

    private class LoadTask implements Runnable {
        private LoadTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            LinkedList linkedList;
            synchronized (UserSettingsLoaderImpl.this) {
                if (UserSettingsLoaderImpl.this.mIsCompleted) {
                    return;
                }
                PerfLog.LOAD_USER_SETTING_ALL.begin();
                CamLog.m77d("start LoadTask");
                String str = Build.FINGERPRINT;
                String string = UserSettingsLoaderImpl.this.getSharedPreferencesAccessor().readString("android.os.Build.FINGERPRINT", "");
                if ("".equals(string)) {
                    CamLog.m77d("Initialize UserSettings data by default values due to no fingerprint.");
                    UserSettingsLoaderImpl userSettingsLoaderImpl = UserSettingsLoaderImpl.this;
                    userSettingsLoaderImpl.applyDefaultParameters(userSettingsLoaderImpl.mContext);
                } else if (!str.equals(string)) {
                    UserSettingsLoaderImpl.this.getSharedPreferencesAccessor().writeString("android.os.Build.FINGERPRINT", str, true);
                }
                UserSettingsLoaderImpl userSettingsLoaderImpl2 = UserSettingsLoaderImpl.this;
                userSettingsLoaderImpl2.loadInternal(userSettingsLoaderImpl2.mParametersEntries);
                PerfLog.LOAD_USER_SETTING_ALL.end();
                synchronized (UserSettingsLoaderImpl.this) {
                    UserSettingsLoaderImpl.this.mIsCompleted = true;
                    linkedList = UserSettingsLoaderImpl.this.mListeners;
                }
                Iterator it = linkedList.iterator();
                while (it.hasNext()) {
                    ((UserSettingsLoader.OnLoadCompletedListener) it.next()).onLoadCompleted();
                }
                CamLog.m77d("end LoadTask");
            }
        }
    }

    public UserSettingsLoaderImpl(Context context) {
        this.mContext = context;
        ModeIndependentParams modeIndependentParams = new ModeIndependentParams();
        this.mCommonParameters = modeIndependentParams;
        modeIndependentParams.clear();
        this.mSharedPrefsAccessor = new SharedPreferencesAccessor(context, SharedPreferencesConstants.CAMERA_SHARED_PREFERENCES_NAME);
        this.mSetupExecutor = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), THREAD_NAME);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettingsLoader
    public synchronized void load() {
        Future<?> future = this.mLoadTaskFuture;
        if (future != null && !future.isDone()) {
            CamLog.m77d("duplicated load call");
        } else {
            this.mLoadTaskFuture = this.mSetupExecutor.submit(new LoadTask());
        }
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettingsLoader
    public synchronized void save(Map<CapturingMode, Parameters> map, CapturingMode capturingMode) {
        saveInternal(map, capturingMode, this.mParametersEntries);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettingsLoader
    public synchronized void release() {
        this.mListeners.clear();
        this.mParametersEntries.clear();
        this.mCommonParameters.clear();
        this.mIsCompleted = false;
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettingsLoader
    public void clearMasterData() {
        this.mSharedPrefsAccessor.clear(true);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettingsLoader
    public Parameters getUserSettingParameters(Context context, CapturingMode capturingMode, ModeIndependentParams modeIndependentParams, boolean z) {
        CamLog.m77d("invoked");
        long jUptimeMillis = SystemClock.uptimeMillis();
        while (!this.mParametersEntries.containsKey(capturingMode)) {
            synchronized (this.mEntryLock) {
                try {
                    this.mEntryLock.wait(5L);
                } catch (InterruptedException unused) {
                    CamLog.m77d("Interrupted to wait");
                }
            }
        }
        CamLog.m77d("getUserSettingParameters(): wait loading for " + (SystemClock.uptimeMillis() - jUptimeMillis) + "ms");
        return this.mParametersEntries.get(capturingMode).copy(context, capturingMode, modeIndependentParams, z);
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettingsLoader
    public SharedPreferencesAccessor getSharedPreferencesAccessor() {
        return this.mSharedPrefsAccessor;
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettingsLoader
    public synchronized void registerLoadCompletedListener(UserSettingsLoader.OnLoadCompletedListener onLoadCompletedListener) {
        if (onLoadCompletedListener != null) {
            this.mListeners.add(onLoadCompletedListener);
            if (this.mIsCompleted) {
                onLoadCompletedListener.onLoadCompleted();
            }
        }
    }

    @Override // com.sonymobile.cinemapro.setting.UserSettingsLoader
    public synchronized void unregisterLoadCompletedListener(UserSettingsLoader.OnLoadCompletedListener onLoadCompletedListener) {
        this.mListeners.remove(onLoadCompletedListener);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadInternal(Map<CapturingMode, Parameters> map) {
        CamLog.m77d("loadInternal: E");
        HashMap map2 = new HashMap();
        for (CapturingMode capturingMode : CapturingMode.getValidOptions()) {
            CamLog.m77d("load " + capturingMode + " Parameters");
            Parameters parametersCreate = Parameters.create(this.mContext, capturingMode, this.mCommonParameters);
            CamLog.m77d("prepareHolder");
            parametersCreate.prepareHolder(this.mSharedPrefsAccessor);
            CamLog.m77d("put params.");
            map2.put(capturingMode, parametersCreate);
        }
        CamLog.m77d("Read params from shared prefs.");
        ArrayList arrayList = new ArrayList();
        arrayList.addAll(Arrays.asList(UserSettingKey.values()));
        this.mSharedPrefsAccessor.readParameters(arrayList);
        CamLog.m77d("Read other params.");
        for (Parameters parameters : map2.values()) {
            parameters.readSharedPrefs(this.mSharedPrefsAccessor);
            parameters.commit();
            map.put(parameters.capturingMode, parameters);
            notifyEntryReady();
        }
        map2.clear();
        CamLog.m77d("loadInternal: X");
    }

    private void saveInternal(Map<CapturingMode, Parameters> map, CapturingMode capturingMode, Map<CapturingMode, Parameters> map2) {
        for (Map.Entry<CapturingMode, Parameters> entry : map.entrySet()) {
            if (map2.containsKey(entry.getKey())) {
                ParameterUtil.copy(entry.getValue().mHolders, map2.get(entry.getKey()).mHolders);
            }
            if (entry.getKey() == capturingMode) {
                this.mCommonParameters.setValues(entry.getValue().mIndependentParams);
            }
        }
        for (Map.Entry<CapturingMode, Parameters> entry2 : map2.entrySet()) {
            entry2.getValue().mIndependentParams.setValues(this.mCommonParameters);
            entry2.getValue().writeSharedPrefs(this.mSharedPrefsAccessor);
        }
        this.mSharedPrefsAccessor.writeParameters(false);
        this.mSharedPrefsAccessor.apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyDefaultParameters(Context context) {
        SharedPreferencesAccessor sharedPreferencesAccessor = new SharedPreferencesAccessor(context, SharedPreferencesConstants.CAMERA_SHARED_PREFERENCES_NAME);
        ModeIndependentParams modeIndependentParams = new ModeIndependentParams();
        for (CapturingMode capturingMode : CapturingMode.getValidOptions()) {
            CamLog.m77d("create default " + capturingMode + " Parameters");
            Parameters parametersCreate = Parameters.create(this.mContext, capturingMode, modeIndependentParams);
            CamLog.m77d("prepareHolder");
            parametersCreate.prepareHolder(sharedPreferencesAccessor);
            CamLog.m77d("writeSharedPrefs");
            parametersCreate.writeSharedPrefs(sharedPreferencesAccessor);
        }
        sharedPreferencesAccessor.writeString("android.os.Build.FINGERPRINT", Build.FINGERPRINT, false);
        CamLog.m77d("writeParameters");
        sharedPreferencesAccessor.writeParameters(false);
        CamLog.m77d("apply");
        sharedPreferencesAccessor.apply();
    }

    private void notifyEntryReady() {
        new Thread(new Runnable() { // from class: com.sonymobile.cinemapro.parameter.UserSettingsLoaderImpl.1
            @Override // java.lang.Runnable
            public void run() {
                synchronized (UserSettingsLoaderImpl.this.mEntryLock) {
                    UserSettingsLoaderImpl.this.mEntryLock.notifyAll();
                }
            }
        }).start();
    }
}
