package com.sonymobile.cinemapro;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonyericsson.cameracommon.storage.StorageImpl;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.parameter.UserSettingsLoaderImpl;
import com.sonymobile.cinemapro.setting.CinemaSettingsMigrator;
import com.sonymobile.cinemapro.setting.UserSettingsLoader;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;

/* JADX INFO: loaded from: classes.dex */
public class CinemaProApplication extends Application {
    public static final String TAG = "CinemaProApplication";
    private static final String THREAD_NAME = "SETUP_";
    private static Context sContext;
    private static final Handler sUiThreadHandler = new Handler(Looper.getMainLooper());
    private CameraDeviceHandler mCameraDeviceHandler;
    private Future mCreateCameraDeviceTask;
    private Future mCreateStorageTask;
    private Future mCreateUserSettingsLoaderTask;
    private StorageImpl mStorage;
    private UserSettingsLoaderImpl mUserSettingsLoader;

    public interface Pausable {
        void pause();

        void resume();
    }

    public CinemaProApplication() {
        setApplicationContext(this);
    }

    public static final Handler getUiThreadHandler() {
        return sUiThreadHandler;
    }

    @Override // android.app.Application
    public void onCreate() {
        PerfLog.APPLICATION_ON_CREATE.begin();
        if (CamLog.DEBUG) {
            CamLog.m77d("onCreate() : E");
        }
        ExecutorService executorServiceBuildExecutor = ThreadUtil.buildExecutor(getContext(), "SETUP__STORAGE");
        this.mCreateStorageTask = executorServiceBuildExecutor.submit(new CreateStorageThread(executorServiceBuildExecutor));
        ExecutorService executorServiceBuildExecutor2 = ThreadUtil.buildExecutor(getContext(), "SETUP__LOADER");
        this.mCreateUserSettingsLoaderTask = executorServiceBuildExecutor2.submit(new CreateUserSettingsLoaderThread(executorServiceBuildExecutor2));
        ExecutorService executorServiceBuildExecutor3 = ThreadUtil.buildExecutor(getContext(), "SETUP__DEVICE");
        this.mCreateCameraDeviceTask = executorServiceBuildExecutor3.submit(new CreateCameraDeviceThread(executorServiceBuildExecutor3));
        CinemaSettingsMigrator.migrate();
        super.onCreate();
        if (CamLog.DEBUG) {
            CamLog.m77d("onCreate() : X");
        }
        PerfLog.APPLICATION_ON_CREATE.end();
    }

    @Override // android.app.Application
    public void onTerminate() {
        super.onTerminate();
        this.mUserSettingsLoader.release();
        this.mStorage.close();
        this.mCameraDeviceHandler.release();
    }

    public static Context getContext() {
        return sContext;
    }

    private static void setApplicationContext(Context context) {
        sContext = context;
    }

    public UserSettingsLoader getUserSettingsLoader() {
        Future future = this.mCreateUserSettingsLoaderTask;
        if (future != null) {
            try {
                future.get();
            } catch (Exception e) {
                CamLog.m78e("failed create UserSettingLoader", e);
            }
        }
        return this.mUserSettingsLoader;
    }

    Storage getStorage() {
        Future future = this.mCreateStorageTask;
        if (future != null) {
            try {
                future.get();
            } catch (Exception e) {
                CamLog.m78e("failed create storage", e);
            }
        }
        return this.mStorage;
    }

    CameraDeviceHandler getCameraDevice() {
        Future future = this.mCreateCameraDeviceTask;
        if (future != null) {
            try {
                future.get();
            } catch (Exception e) {
                CamLog.m78e("failed create camera device", e);
            }
        }
        return this.mCameraDeviceHandler;
    }

    private static class ActivityLifeCycleCallbackImpl implements Application.ActivityLifecycleCallbacks {
        List<Activity> mForegroundActivity = new LinkedList();
        List<Pausable> mPausables;

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityCreated(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityDestroyed(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStarted(Activity activity) {
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityStopped(Activity activity) {
        }

        public ActivityLifeCycleCallbackImpl(List<Pausable> list) {
            this.mPausables = list;
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityResumed(Activity activity) {
            if (activity instanceof CinemaProActivity) {
                if (this.mForegroundActivity.isEmpty()) {
                    Iterator<Pausable> it = this.mPausables.iterator();
                    while (it.hasNext()) {
                        it.next().resume();
                    }
                }
                this.mForegroundActivity.add(activity);
            }
        }

        @Override // android.app.Application.ActivityLifecycleCallbacks
        public void onActivityPaused(Activity activity) {
            if (activity instanceof CinemaProActivity) {
                this.mForegroundActivity.remove(activity);
                if (this.mForegroundActivity.isEmpty()) {
                    Iterator<Pausable> it = this.mPausables.iterator();
                    while (it.hasNext()) {
                        it.next().pause();
                    }
                }
            }
        }
    }

    private class CreateStorageThread implements Callable {
        private ExecutorService mService;

        public CreateStorageThread(ExecutorService executorService) {
            this.mService = executorService;
        }

        @Override // java.util.concurrent.Callable
        public String call() {
            CinemaProApplication.this.mStorage = new StorageImpl();
            CinemaProApplication.this.mStorage.open(CinemaProApplication.this.getApplicationContext());
            ArrayList arrayList = new ArrayList();
            arrayList.add(CinemaProApplication.this.mStorage);
            CinemaProApplication.this.registerActivityLifecycleCallbacks(new ActivityLifeCycleCallbackImpl(arrayList));
            new Thread(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProApplication.CreateStorageThread.1
                @Override // java.lang.Runnable
                public void run() {
                    CreateStorageThread.this.mService.shutdown();
                }
            }).start();
            CinemaProApplication.this.mCreateStorageTask = null;
            return null;
        }
    }

    private class CreateUserSettingsLoaderThread implements Callable {
        private ExecutorService mService;

        public CreateUserSettingsLoaderThread(ExecutorService executorService) {
            this.mService = executorService;
        }

        @Override // java.util.concurrent.Callable
        public String call() {
            CinemaProApplication.this.mUserSettingsLoader = new UserSettingsLoaderImpl(CinemaProApplication.sContext);
            new Thread(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProApplication.CreateUserSettingsLoaderThread.1
                @Override // java.lang.Runnable
                public void run() {
                    CreateUserSettingsLoaderThread.this.mService.shutdown();
                }
            }).start();
            CinemaProApplication.this.mCreateUserSettingsLoaderTask = null;
            return null;
        }
    }

    private class CreateCameraDeviceThread implements Callable {
        private ExecutorService mService;

        public CreateCameraDeviceThread(ExecutorService executorService) {
            this.mService = executorService;
        }

        @Override // java.util.concurrent.Callable
        public String call() {
            CinemaProApplication.this.mCameraDeviceHandler = new CameraDeviceHandler(CinemaProApplication.sContext);
            new Thread(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProApplication.CreateCameraDeviceThread.1
                @Override // java.lang.Runnable
                public void run() {
                    CreateCameraDeviceThread.this.mService.shutdown();
                }
            }).start();
            CinemaProApplication.this.mCreateCameraDeviceTask = null;
            return null;
        }
    }
}
