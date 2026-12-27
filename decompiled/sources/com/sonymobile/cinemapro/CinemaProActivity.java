package com.sonymobile.cinemapro;

import android.app.ActivityManager;
import android.app.AlertDialog;
import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Point;
import android.graphics.Rect;
import android.media.AudioManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import android.view.Display;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.sonyericsson.cameracommon.activity.OnActivityResultListener;
import com.sonyericsson.cameracommon.activity.TerminateListener;
import com.sonyericsson.cameracommon.intent.IntentConstants;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonyericsson.cameracommon.systemmonitor.BatteryChangedReceiver;
import com.sonyericsson.cameracommon.systemmonitor.PhotosServiceConnection;
import com.sonyericsson.cameracommon.systemmonitor.ThermalAlertReceiver;
import com.sonyericsson.cameracommon.utility.MeasurePerformance;
import com.sonyericsson.cameracommon.utility.PermissionsUtil;
import com.sonyericsson.cameracommon.utility.ProductConfig;
import com.sonymobile.album.cinema.service.ProjectMigrationService;
import com.sonymobile.album.cinema.util.MarkInMigrationServiceClient;
import com.sonymobile.calibration.p004ui.SpiritLevelCalibrationFragment;
import com.sonymobile.cameracommon.evf.Evf;
import com.sonymobile.cinemapro.common.util.ArchiveIntents;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.idd.IddUtilCommon;
import com.sonymobile.cinemapro.common.util.project.CinemaProject;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseCopyResultNotifier;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import com.sonymobile.cinemapro.common.util.storage.StorageAccessPermissionActivity;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.AwbLock;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.ExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.FocusMode;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.VideoCodec;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.WbExtensionData;
import com.sonymobile.cinemapro.controller.StateMachine;
import com.sonymobile.cinemapro.controller.UpdateDisplayController;
import com.sonymobile.cinemapro.controller.launcher.MrActivityLauncher;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraServiceMonitor;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import com.sonymobile.cinemapro.p005mr.setting.MrCameraSettings;
import com.sonymobile.cinemapro.p005mr.setting.MrCommonSettings;
import com.sonymobile.cinemapro.parameter.UserSettingManager;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.CinemaSettingsMigrator;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.util.AccessibilityUtil;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.util.SpiritLevelMonitor;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.LayoutDependencyResolver;
import com.sonymobile.cinemapro.view.ViewBinder;
import com.sonymobile.cinemapro.view.fragment.ControlFrameFragment;
import com.sonymobile.cinemapro.view.fragment.RecordControlFrameFragment;
import com.sonymobile.cinemapro.view.fragment.ViewFinderFragment;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import com.sonymobile.cinemapro.view.messagedialog.MessageDialogRequest;
import com.sonymobile.cinemapro.view.messagedialog.MessageDialogResultHandler;
import com.sonymobile.cinemapro.view.toast.ToastView;
import java.util.Iterator;
import java.util.Objects;
import java.util.concurrent.CancellationException;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public class CinemaProActivity extends AppCompatActivity implements DialogInterface.OnCancelListener, TerminateListener, CameraAccessor, Messageable, SystemEventNotifier, PreviewRequestable, UpdateDisplayMonitor, KeyEventNotifier, RecordButtonEventNotifier, RecordingFileSizeMonitor {
    private static final int ASYNC_ACT_TIMEOUT_MILLIS = 3000;
    private static final String PACKAGE_LAUNCH_BY_CINEMA_ARCHIVE = "com.sonymobile.cinemapro";
    private static final long PREPARE_PLATFORM_CAPABILITY_TIMED_OUT_MILLIS = 2000;
    private static final String PROJECT_LOAD_THREAD_NAME = "ProjectLoad";
    private static final long PROJECT_LOAD_TIMEOUT_MILLIS = 5000;
    public static final int SETUP_DEVICE_SETUP_WAIT_TIME = 100;
    private static final String TAG = "CinemaProActivity";
    private static boolean sIsReportFullyDrawnAlreadyReported = false;
    private SparseArray<OnActivityResultListener> mActivityResultListeners;
    private AutoPowerOffTimer mAutoPowerOffTimer;
    private BatteryChangedReceiver mBatteryChangedReceiver;
    private CameraDeviceHandler mCameraDeviceHandler;
    private Runnable mCheckAndRequestSelfPermissionsTask;
    private Integer mHandlingKeyEvent;
    private boolean mIsBackgroundWorkFinished;
    private boolean mIsPaused;
    private boolean mIsProjectLoadFailed;
    private SystemEventNotifier.BatteryState mLastBatteryState;
    private MotionEvent mLastMotionEvent;
    private SystemEventNotifier.ThermalState mLastThermalState;
    private String mLoadProjectName;
    private StorageType mLoadStorageType;
    private MessageDialogResultHandler mMessageDialogResultHandler;
    private PhotosServiceConnection mPhotosServiceConnection;
    private Future mProjectLoadFuture;
    private LayoutDependencyResolver.ScreenAspect mScreenAspect;
    protected StateMachine mStateMachine;
    private Storage mStorage;
    private ThermalAlertReceiver mThermalAlertReceiver;
    private UpdateDisplayController mUpdateDisplayController;
    private UserSettings mUserSettings;
    private ViewBinder mViewBinder;
    private final ProjectInfo mProjectInfo = new ProjectInfo();
    private Handler mHandler = new Handler(Looper.getMainLooper());
    private boolean mIsSetupCompleted = false;
    private boolean mIsAccessPermissionRequesting = false;
    private Runnable mCancelProjectLoadTask = new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProActivity.1
        @Override // java.lang.Runnable
        public void run() {
            if (CinemaProActivity.this.mProjectLoadFuture != null) {
                CinemaProActivity.this.mProjectLoadFuture.cancel(true);
            }
            if (CinemaProActivity.this.mStateMachine == null || CinemaProActivity.this.mViewBinder == null) {
                return;
            }
            CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_PROJECT_LOAD_TIMEOUT, new Object[0]);
            CinemaProActivity.this.mViewBinder.showMessageDialog(DialogId.PROJECT_LOAD_FAILED, new Object[0]);
        }
    };
    private Messageable.MessageDialogListener mMessageDialogListener = new Messageable.MessageDialogListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.2
        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onClick(MessageDialogRequest messageDialogRequest, int i) {
        }

        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onDismiss(MessageDialogRequest messageDialogRequest) {
        }

        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onOpened(MessageDialogRequest messageDialogRequest) {
            if (C099020.$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[messageDialogRequest.mDialogId.ordinal()] != 1) {
                return;
            }
            CinemaProActivity.this.mIsProjectLoadFailed = false;
        }
    };
    private ProjectDatabaseCopyResultNotifier.DatabaseCopyResultListener mDatabaseCopyResultListener = new ProjectDatabaseCopyResultNotifier.DatabaseCopyResultListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.3
        @Override // com.sonymobile.cinemapro.common.util.project.ProjectDatabaseCopyResultNotifier.DatabaseCopyResultListener
        public void onError() {
            CinemaProActivity.this.requestShowDialog(DialogId.MEMORY_UNAVAILABLE);
        }
    };
    private final ExecutorService mProjectLoadExecService = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), PROJECT_LOAD_THREAD_NAME);
    private ShutDownReceiver mShutDownReceiver = new ShutDownReceiver();
    private final String[] REQUESTED_PERMISSIONS = getPermissionList();
    private ExecutorService mBackgroundWorker = null;
    private Future<?> mThermalAlertReceiverReadyTaskFuture = null;
    private final Object mBackgroundWorkLock = new Object();
    private final Object mCalledOnDestroyLock = new Object();
    private StartPickerActivityState mStartPickerActivityState = StartPickerActivityState.NONE;
    private boolean mIsProjectLoadCompleted = false;
    private final MarkInMigrationServiceClient mMarkInMigrationServiceClient = new MarkInMigrationServiceClient(this);
    private boolean mIsReceiverResistered = false;
    private final CopyOnWriteArrayList<SystemEventNotifier.SystemEventListener> mSystemEventListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<UpdateDisplayMonitor.UpdateDisplayListener> mUpdateDisplayListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<KeyEventNotifier.KeyEventListener> mKeyEventListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<RecordButtonEventNotifier.RecordButtonEventListener> mRecordButtonEventListeners = new CopyOnWriteArrayList<>();
    private int mLastBatteryLevel = -1;
    private boolean mIsTouchEventIntercepted = false;
    private ThermalAlertReceiver.ThermalAlertReceiverListener mThermalAlertListener = new ThermalAlertReceiver.ThermalAlertReceiverListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.4
        @Override // com.sonyericsson.cameracommon.systemmonitor.ThermalAlertReceiver.ThermalAlertReceiverListener
        public void onReachCriticalTemperature(boolean z) {
            if (CinemaProActivity.this.mStateMachine != null) {
                if (z) {
                    ResearchUtil.getInstance().sendThermalEvent(Event.ThermalMitigation.FAIL_TO_START, CinemaProActivity.this.isRecording());
                } else {
                    ResearchUtil.getInstance().sendThermalEvent(Event.ThermalMitigation.FORCE_QUIT, CinemaProActivity.this.isRecording());
                }
                CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_HEATED_OVER_CRITICAL, Boolean.valueOf(z));
            }
            if (CinemaProActivity.this.mViewBinder != null) {
                if (z) {
                    CinemaProActivity.this.mViewBinder.showMessageDialog(DialogId.THERMAL_CRITICAL_ON_LAUNCH, new Object[0]);
                } else {
                    CinemaProActivity.this.mViewBinder.showMessageDialog(DialogId.THERMAL_CRITICAL, new Object[0]);
                }
            }
            CinemaProActivity.this.thermalStateChanged(SystemEventNotifier.ThermalState.CRITICAL);
            CinemaProActivity.this.releaseCamera();
        }

        @Override // com.sonyericsson.cameracommon.systemmonitor.ThermalAlertReceiver.ThermalAlertReceiverListener
        public void onNotifyThermalNormal() {
            if (CinemaProActivity.this.mStateMachine != null) {
                CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_HEATED_OVER_NORMAL, new Object[0]);
            }
            CinemaProActivity.this.thermalStateChanged(SystemEventNotifier.ThermalState.NORMAL);
        }

        @Override // com.sonyericsson.cameracommon.systemmonitor.ThermalAlertReceiver.ThermalAlertReceiverListener
        public void onNotifyThermalWarning(boolean z) {
            if (CinemaProActivity.this.mStateMachine != null) {
                CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_HEATED_OVER_WARNING, new Object[0]);
                if (z) {
                    ResearchUtil.getInstance().sendThermalEvent(Event.ThermalMitigation.HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP, CinemaProActivity.this.isRecording());
                } else {
                    ResearchUtil.getInstance().sendThermalEvent(Event.ThermalMitigation.HEATED_OVER_COOLING_ULTRA_LOW, CinemaProActivity.this.isRecording());
                }
                if (CinemaProActivity.this.mCameraDeviceHandler != null && PlatformCapability.isPowerSavingSupported(CinemaProActivity.this.mStateMachine.getCurrentCameraId())) {
                    CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_HEATED_OVER_COOLING_ULTRA_LOW, new Object[0]);
                }
            }
            CinemaProActivity.this.thermalStateChanged(SystemEventNotifier.ThermalState.WARNING);
        }

        @Override // com.sonyericsson.cameracommon.systemmonitor.ThermalAlertReceiver.ThermalAlertReceiverListener
        public void onNotifyThermalWarningExtra(boolean z) {
            if (CinemaProActivity.this.mStateMachine != null) {
                if (!CinemaProActivity.this.isThermalWarningReceived()) {
                    if (z) {
                        ResearchUtil.getInstance().sendThermalEvent(Event.ThermalMitigation.HEATED_OVER_COOLING_LOW_ON_STARTUP, CinemaProActivity.this.isRecording());
                    } else {
                        ResearchUtil.getInstance().sendThermalEvent(Event.ThermalMitigation.HEATED_OVER_COOLING_LOW, CinemaProActivity.this.isRecording());
                    }
                }
                if (CinemaProActivity.this.mCameraDeviceHandler != null && PlatformCapability.isPowerSavingSupported(CinemaProActivity.this.mStateMachine.getCurrentCameraId())) {
                    if (!CinemaProActivity.this.isThermalWarningReceived()) {
                        CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_HEATED_OVER_COOLING_LOW, new Object[0]);
                    }
                } else {
                    CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_HEATED_OVER_WARNING_EXTRA, new Object[0]);
                }
            }
            CinemaProActivity.this.thermalStateChanged(SystemEventNotifier.ThermalState.WARNING_EXTRA);
        }
    };
    private BatteryChangedReceiver.BatteryChangedReceiverListener mBatteryChangedListener = new BatteryChangedReceiver.BatteryChangedReceiverListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.5
        @Override // com.sonyericsson.cameracommon.systemmonitor.BatteryChangedReceiver.BatteryChangedReceiverListener
        public void onReachLowBattery() {
            CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_REACH_BATTERY_LOW, new Object[0]);
            CinemaProActivity.this.batteryStateChanged(SystemEventNotifier.BatteryState.WARNING, CinemaProActivity.this.getBatteryLevel());
        }

        @Override // com.sonyericsson.cameracommon.systemmonitor.BatteryChangedReceiver.BatteryChangedReceiverListener
        public void onReachBatteryLimit(boolean z) {
            if (CinemaProActivity.this.mViewBinder != null) {
                if (CinemaProActivity.this.isRecording()) {
                    CinemaProActivity.this.mViewBinder.showMessageDialog(DialogId.LOW_BATTERY_CRITICAL_ON_RECORDING, new Object[0]);
                } else {
                    CinemaProActivity.this.mViewBinder.showMessageDialog(DialogId.LOW_BATTERY_CRITICAL_ON_IDLE, new Object[0]);
                }
            }
            CinemaProActivity.this.batteryStateChanged(SystemEventNotifier.BatteryState.CRITICAL, CinemaProActivity.this.getBatteryLevel());
            if (CinemaProActivity.this.mStateMachine != null) {
                CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_REACH_BATTERY_LIMIT, new Object[0]);
            }
            CinemaProActivity.this.releaseCamera();
        }

        @Override // com.sonyericsson.cameracommon.systemmonitor.BatteryChangedReceiver.BatteryChangedReceiverListener
        public void onBatteryLevelChanged(int i) {
            SystemEventNotifier.BatteryState batteryState;
            if (CamLog.VERBOSE) {
                CamLog.m77d("onBatteryLevelChanged : " + i);
            }
            CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_BATTERY_LEVEL_CHANGED, Integer.valueOf(i));
            if (CinemaProActivity.this.isAlreadyBcl()) {
                batteryState = SystemEventNotifier.BatteryState.CRITICAL;
            } else {
                batteryState = CinemaProActivity.this.isLowBattery() ? SystemEventNotifier.BatteryState.WARNING : SystemEventNotifier.BatteryState.NORMAL;
            }
            CinemaProActivity.this.batteryStateChanged(batteryState, i);
        }
    };
    private UpdateDisplayController.UpdateDisplayControlListener mUpdateDisplayControlListener = new UpdateDisplayController.UpdateDisplayControlListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.6
        @Override // com.sonymobile.cinemapro.controller.UpdateDisplayController.UpdateDisplayControlListener
        public void onNotifyUpdateDisplay() {
            CinemaProActivity.this.updateDisplay();
        }
    };

    public enum LayoutOrientation {
        Unknown,
        Portrait,
        Landscape,
        ReversePortrait,
        ReverseLandscape
    }

    public interface PermissionCheckCallback {
        boolean onPermissionChecked(String[] strArr);
    }

    private enum StartPickerActivityState {
        NONE,
        REQUESTED,
        COMPLETED
    }

    public int getOrientation() {
        return 2;
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean onSearchRequested() {
        return false;
    }

    private static void logPerformance(String str) {
        Log.e("TraceLog", "[PERFORMANCE] [TIME = " + System.currentTimeMillis() + "] [CinemaProActivity] [" + Thread.currentThread().getName() + " : " + str + "]");
    }

    public enum LifeCycleIds {
        ON_CREATE(MeasurePerformance.PerformanceIds.ON_CREATE, "onCreate()"),
        ON_START(MeasurePerformance.PerformanceIds.ON_START, "onStart()"),
        ON_RESTART(MeasurePerformance.PerformanceIds.ON_RESTART, "onRestart()"),
        ON_RESUME(MeasurePerformance.PerformanceIds.ON_RESUME, "onResume()"),
        ON_PAUSE(MeasurePerformance.PerformanceIds.ON_PAUSE, "onPause()"),
        ON_STOP(MeasurePerformance.PerformanceIds.ON_STOP, "onStop()"),
        ON_DESTROY(MeasurePerformance.PerformanceIds.ON_DESTROY, "onDestroy()");

        private final String mLog;
        private final MeasurePerformance.PerformanceIds mPerformanceIds;

        LifeCycleIds(MeasurePerformance.PerformanceIds performanceIds, String str) {
            this.mPerformanceIds = performanceIds;
            this.mLog = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.mLog;
        }
    }

    private static boolean getFuture(Future<?> future) {
        if (future == null) {
            return true;
        }
        try {
            future.get(3000L, TimeUnit.MILLISECONDS);
            return true;
        } catch (InterruptedException | CancellationException | ExecutionException | TimeoutException e) {
            CamLog.m78e("Failed to get Future.", e);
            return false;
        }
    }

    @Override // com.sonyericsson.cameracommon.activity.TerminateListener
    public void terminateApplication() {
        finish();
    }

    private class ShutDownReceiver extends BroadcastReceiver {
        private ShutDownReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if ("android.intent.action.ACTION_SHUTDOWN".equals(intent.getAction())) {
                CinemaProActivity.this.getCameraDevice().setIsInShutdownNow(true);
            }
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        if (CamLog.DEBUG) {
            CamLog.m77d("onCreate() : E");
        }
        PerfLog.ACTIVITY_ON_CREATE.begin();
        getWindow().requestFeature(12);
        super.onCreate(null);
        this.mUserSettings = new UserSettingManager(getApplicationContext());
        if (!CinemaSettingsMigrator.await()) {
            CamLog.m79e("Cinema settings migrate failed unexpectedly.");
            finishAndRemoveTask();
            Process.killProcess(Process.myPid());
            return;
        }
        ResearchUtil.getInstance().init();
        if (!((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REQUEST_TUTORIAL)).booleanValue()) {
            startActivity(new Intent(this, (Class<?>) CinemaProFirstBootActivity.class));
            finish();
            return;
        }
        this.mStorage = ((CinemaProApplication) getApplication()).getStorage();
        this.mLoadStorageType = getLastStorageType();
        if (PermissionsUtil.arePermissionsGranted(this, this.REQUESTED_PERMISSIONS)) {
            if (StorageUtil.isStorageAccessGranted(this, StorageType.INTERNAL)) {
                setup();
            } else {
                clearProjectInfo();
                startStorageAccessPermissionActivity(StorageType.INTERNAL);
            }
        }
        if (CamLog.VERBOSE) {
            logLifeCycleOut(TAG, LifeCycleIds.ON_CREATE);
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("onCreate() : X");
        }
        PerfLog.ACTIVITY_ON_CREATE.end();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public void setup() {
        if (this.mIsSetupCompleted) {
            return;
        }
        ProjectDatabaseCopyResultNotifier.registerListener(this.mDatabaseCopyResultListener);
        boolean z = !PlatformCapability.awaitPrepare(PREPARE_PLATFORM_CAPABILITY_TIMED_OUT_MILLIS, TimeUnit.MILLISECONDS);
        Object[] objArr = 0;
        Object[] objArr2 = 0;
        Object[] objArr3 = 0;
        if (!PlatformCapability.isPrepared() || PlatformCapability.hasDeviceError()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("PlatformCapability is not prepared yet");
            }
            if (!z) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("Retry preparing PlatformCapability");
                }
                PlatformCapability.prepareAsync(new PlatformCapability.OnPlatformCapabilityPreparedCallback() { // from class: com.sonymobile.cinemapro.CinemaProActivity.7
                    @Override // com.sonymobile.cinemapro.util.capability.PlatformCapability.OnPlatformCapabilityPreparedCallback
                    public void onPrepared() {
                        if (CamLog.DEBUG) {
                            CamLog.m77d("PlatformCapability Prepared");
                        }
                        ((CinemaProApplication) CinemaProActivity.this.getApplication()).getUserSettingsLoader().load();
                        CameraServiceMonitor.INSTANCE.startAvailabilityMonitoring();
                    }
                });
                PlatformCapability.awaitPrepare(PREPARE_PLATFORM_CAPABILITY_TIMED_OUT_MILLIS, TimeUnit.MILLISECONDS);
            }
            if (!PlatformCapability.isPrepared()) {
                PlatformCapability.setDeviceError(true);
                new AlertDialog.Builder(this).setTitle(C1007R.string.cinema_rec_error_dialog_title_txt).setMessage(C1007R.string.cinema_rec_error_dialog_not_available_txt).setCancelable(false).setPositiveButton(C1007R.string.cinema_rec_dialog_button_ok_txt, (DialogInterface.OnClickListener) null).setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.8
                    @Override // android.content.DialogInterface.OnDismissListener
                    public void onDismiss(DialogInterface dialogInterface) {
                        ResearchUtil.getInstance().sendDialogClosedEvent(IddUtilCommon.DIALOG_NUM_UNKNOWN);
                        CinemaProActivity.this.finishUrgently();
                    }
                }).show();
                return;
            }
        }
        setContentView(C1007R.layout.activity_cinema_pro_main);
        if (CamLog.VERBOSE) {
            logLifeCycleIn(TAG, LifeCycleIds.ON_CREATE);
        }
        if (getIntent().getAction() == null) {
            getIntent().setAction("android.intent.action.MAIN");
        }
        this.mBackgroundWorker = ThreadUtil.buildExecutor(getApplicationContext(), "AsyncAct", 10);
        synchronized (this.mBackgroundWorkLock) {
            this.mIsBackgroundWorkFinished = false;
        }
        this.mUserSettings.prepare(getApplicationContext());
        this.mUserSettings.changeCapturingMode(getLastCapturingMode());
        setupCoreInstance();
        this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_INITIALIZE, new Object[0]);
        if (this.mStorage.isStorageReadable()) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("StorageActivated was already finished.");
            }
        } else {
            if (CamLog.VERBOSE) {
                CamLog.m77d("StorageActivated was not finished yet.");
            }
            this.mStorage.addStorageReadyStateListener(new Storage.StorageReadyStateListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.9
                @Override // com.sonyericsson.cameracommon.storage.Storage.StorageReadyStateListener
                public void onStorageReadyStateChanged(StorageType storageType, Storage.StorageReadyState storageReadyState) {
                    if (CinemaProActivity.this.mStorage.isStorageReadable()) {
                        if (CamLog.DEBUG) {
                            CamLog.m77d("onStorageReadyStateChanged: Storage can be readable, Got to setupAll");
                        }
                        CinemaProApplication.getUiThreadHandler().post(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProActivity.9.1
                            @Override // java.lang.Runnable
                            public void run() {
                                CinemaProActivity.this.mStorage.removeStorageReadyStateListener(this);
                            }
                        });
                    }
                }
            });
        }
        createBatteryChangedReceiver();
        this.mBackgroundWorker.execute(new ThermalAlertReceiverCreateTask());
        this.mBackgroundWorker.execute(new ThermalAlertReceiverOnCreateTask());
        if (!PlatformCapability.isNagaraBoard() && !PlatformCapability.isSagamiBoard()) {
            this.mBackgroundWorker.execute(new PhotosServiceConnectionCreateTask());
        }
        this.mBackgroundWorker.execute(new PrivateDatabaseClearTask());
        this.mUpdateDisplayController = new UpdateDisplayController(this.mUpdateDisplayControlListener);
        this.mIsSetupCompleted = true;
    }

    private void registerShutDownReceiver() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.ACTION_SHUTDOWN");
        registerReceiver(this.mShutDownReceiver, intentFilter);
    }

    private void unRegisterShutDownReceiver() {
        unregisterReceiver(this.mShutDownReceiver);
    }

    private final class ThermalAlertReceiverCreateTask implements Runnable {
        private ThermalAlertReceiverCreateTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                if (!CinemaProActivity.this.mIsBackgroundWorkFinished) {
                    CinemaProActivity cinemaProActivity = CinemaProActivity.this;
                    CinemaProActivity cinemaProActivity2 = CinemaProActivity.this;
                    cinemaProActivity.mThermalAlertReceiver = new ThermalAlertReceiver(cinemaProActivity2, cinemaProActivity2.mThermalAlertListener);
                }
            }
        }
    }

    private final class ThermalAlertReceiverOnCreateTask implements Runnable {
        private ThermalAlertReceiverOnCreateTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                if (!CinemaProActivity.this.mIsBackgroundWorkFinished) {
                    CinemaProActivity.this.mThermalAlertReceiver.onCreate();
                    CinemaProActivity.this.mBatteryChangedReceiver.onCreate();
                }
            }
        }
    }

    private final class PhotosServiceConnectionCreateTask implements Runnable {
        private PhotosServiceConnectionCreateTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                if (!CinemaProActivity.this.mIsBackgroundWorkFinished) {
                    CinemaProActivity.this.mPhotosServiceConnection = new PhotosServiceConnection(CinemaProActivity.this.getApplicationContext());
                }
            }
        }
    }

    private final class PrivateDatabaseClearTask implements Runnable {
        private PrivateDatabaseClearTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            ProjectDatabaseManager.getInstance().deletePrivateDatabase(CinemaProActivity.this.getApplicationContext());
        }
    }

    public void reportFullyDrawnOnce() {
        if (sIsReportFullyDrawnAlreadyReported) {
            return;
        }
        setIsReportFullyDrawnAlreadyReported(true);
        CamLog.m77d("Report fully drawn");
        reportFullyDrawn();
    }

    private static void setIsReportFullyDrawnAlreadyReported(boolean z) {
        sIsReportFullyDrawnAlreadyReported = z;
    }

    private void setupCoreInstance() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("invoked setupCoreInstance()");
        }
        this.mViewBinder = new ViewBinder(this);
        this.mAutoPowerOffTimer = new AutoPowerOffTimer(this, new AutoPowerOffListenerImpl());
        this.mStateMachine = new StateMachine(this, this.mStorage, this.mViewBinder, this.mAutoPowerOffTimer, this.mProjectInfo, this.mUserSettings);
        MessageDialogResultHandler messageDialogResultHandler = new MessageDialogResultHandler(this, this.mStateMachine);
        this.mMessageDialogResultHandler = messageDialogResultHandler;
        registerMessageDialogListener(messageDialogResultHandler);
        registerMessageDialogListener(this.mMessageDialogListener);
        FragmentTransaction fragmentTransactionBeginTransaction = getSupportFragmentManager().beginTransaction();
        fragmentTransactionBeginTransaction.add(C1007R.id.control_frame, new ControlFrameFragment(), "ControlFrameFragment");
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        Fragment fragmentFindFragmentByTag = supportFragmentManager.findFragmentByTag(ViewFinderFragment.class.getName());
        if (fragmentFindFragmentByTag == null || !fragmentFindFragmentByTag.isAdded()) {
            fragmentTransactionBeginTransaction.replace(C1007R.id.preview_frame, ViewFinderFragment.newInstance(), ViewFinderFragment.class.getName());
        }
        Fragment fragmentFindFragmentByTag2 = supportFragmentManager.findFragmentByTag(RecordControlFrameFragment.class.getName());
        if (fragmentFindFragmentByTag2 == null || !fragmentFindFragmentByTag2.isAdded()) {
            fragmentTransactionBeginTransaction.replace(C1007R.id.record_control_frame, RecordControlFrameFragment.newInstance(), RecordControlFrameFragment.class.getName());
        }
        fragmentTransactionBeginTransaction.commit();
        supportFragmentManager.executePendingTransactions();
        this.mStateMachine.setDependencies(getCameraDevice());
    }

    public LayoutDependencyResolver.ScreenAspect getScreenAspect() {
        if (this.mScreenAspect == null) {
            Display display = getDisplay();
            Point point = new Point();
            display.getRealSize(point);
            float fMax = (Math.max(point.y, point.x) * 1.0f) / Math.min(point.y, point.x);
            if (Math.abs(fMax - 2.3333333f) < 0.01f) {
                this.mScreenAspect = LayoutDependencyResolver.ScreenAspect.TWENTYONE_NINE;
            } else if (Math.abs(fMax - 2.0f) < 0.01f) {
                this.mScreenAspect = LayoutDependencyResolver.ScreenAspect.EIGHTEEN_NINE;
            } else if (Math.abs(fMax - 1.7777778f) < 0.01f) {
                this.mScreenAspect = LayoutDependencyResolver.ScreenAspect.SIXTEEN_NINE;
            } else {
                this.mScreenAspect = LayoutDependencyResolver.ScreenAspect.NOT_DEFINED;
            }
        }
        return this.mScreenAspect;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onStart() {
        if (CamLog.VERBOSE) {
            logLifeCycleIn(TAG, LifeCycleIds.ON_START);
        }
        super.onStart();
        if (PlatformCapability.isPrepared() && CamLog.VERBOSE) {
            logLifeCycleOut(TAG, LifeCycleIds.ON_START);
        }
    }

    @Override // android.app.Activity
    public void onRestart() {
        if (CamLog.VERBOSE) {
            logLifeCycleIn(TAG, LifeCycleIds.ON_RESTART);
        }
        super.onRestart();
        if (PlatformCapability.isPrepared() && CamLog.VERBOSE) {
            logLifeCycleOut(TAG, LifeCycleIds.ON_RESTART);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void doResume() {
        this.mMarkInMigrationServiceClient.startMigration();
        if (this.mStartPickerActivityState != StartPickerActivityState.REQUESTED) {
            if (this.mStartPickerActivityState == StartPickerActivityState.NONE) {
                resetLoadProjectInfo();
            }
            loadProject();
        }
        hideSystemUi();
        getWindow().addFlags(128);
        getCameraDevice().disableFpsLimitation();
        if ("com.sonymobile.cinemapro".equals(getIntent().getPackage())) {
            ResearchUtil.getInstance().sendLaunchEvent(Event.LaunchedBy.CINEMA_ARCHIVE, AccessibilityUtil.INSTANCE.isTalkBackEnabled() ? "ON" : "OFF");
        } else {
            ResearchUtil.getInstance().sendLaunchEvent(Event.LaunchedBy.HOME, AccessibilityUtil.INSTANCE.isTalkBackEnabled() ? "ON" : "OFF");
        }
        synchronized (this.mBackgroundWorkLock) {
            this.mBatteryChangedReceiver.checkStartupStatus();
        }
        if (!isFinishing()) {
            Object[] objArr = 0;
            this.mThermalAlertReceiverReadyTaskFuture = this.mBackgroundWorker.submit(new ThermalAlertReceiverOnResumeTask());
            if (!PlatformCapability.isNagaraBoard() && !PlatformCapability.isSagamiBoard()) {
                this.mBackgroundWorker.execute(new PhotosServiceConnectionBindTask());
            }
        }
        this.mUpdateDisplayController.start();
        SpiritLevelMonitor.getInstance(this).setCameraAccessor(this);
    }

    @Override // android.app.Activity
    public void onUserInteraction() {
        super.onUserInteraction();
        AutoPowerOffTimer autoPowerOffTimer = this.mAutoPowerOffTimer;
        if (autoPowerOffTimer != null) {
            autoPowerOffTimer.restartAutoPowerOffTimer();
        }
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.requestHideToast();
        }
    }

    private final class ThermalAlertReceiverOnResumeTask implements Runnable {
        private ThermalAlertReceiverOnResumeTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                if (!CinemaProActivity.this.mIsBackgroundWorkFinished) {
                    CinemaProActivity.this.mThermalAlertReceiver.onResume();
                    CinemaProActivity.this.mBatteryChangedReceiver.onResume();
                }
            }
        }
    }

    private final class PhotosServiceConnectionBindTask implements Runnable {
        private PhotosServiceConnectionBindTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                if (!CinemaProActivity.this.mIsBackgroundWorkFinished && CinemaProActivity.this.mPhotosServiceConnection != null) {
                    CinemaProActivity.this.mPhotosServiceConnection.bindService();
                }
            }
        }
    }

    private boolean awaitThermalAlertReceiverReady() {
        return getFuture(this.mThermalAlertReceiverReadyTaskFuture);
    }

    public boolean isAlreadyHighTemperature() {
        synchronized (this.mBackgroundWorkLock) {
            if (!awaitThermalAlertReceiverReady()) {
                return false;
            }
            return this.mThermalAlertReceiver.isAlreadyHighTemperature();
        }
    }

    public boolean isThermalWarningState() {
        synchronized (this.mBackgroundWorkLock) {
            if (!awaitThermalAlertReceiverReady()) {
                return false;
            }
            return this.mThermalAlertReceiver.isWarningState();
        }
    }

    public boolean isThermalWarningExtraState() {
        synchronized (this.mBackgroundWorkLock) {
            if (!awaitThermalAlertReceiverReady()) {
                return false;
            }
            return this.mThermalAlertReceiver.isWarningExtraState();
        }
    }

    public boolean isThermalWarningReceived() {
        synchronized (this.mBackgroundWorkLock) {
            if (!awaitThermalAlertReceiverReady()) {
                return false;
            }
            return this.mThermalAlertReceiver.isThermalWarningReceived();
        }
    }

    public void postDelayedEvent(Runnable runnable, long j) {
        CinemaProApplication.getUiThreadHandler().postDelayed(runnable, j);
    }

    public void startStorageAccessPermissionActivity(StorageType storageType) {
        if (this.mIsAccessPermissionRequesting) {
            return;
        }
        startActivityForResult(StorageAccessPermissionActivity.newIntent(getPackageName(), storageType), 24);
        this.mIsAccessPermissionRequesting = true;
    }

    public void onStorageMounted() {
        loadProject();
    }

    private void cancelDelayedEvent(Runnable runnable) {
        CinemaProApplication.getUiThreadHandler().removeCallbacks(runnable);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void doPause() {
        getCameraDevice().removeOnPreviewStartedListener();
        this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_PAUSE, true);
        releaseCamera();
        this.mBackgroundWorker.execute(new ThermalAlertReceiverOnPauseTask());
        if (!PlatformCapability.isNagaraBoard() && !PlatformCapability.isSagamiBoard()) {
            this.mBackgroundWorker.execute(new PhotosServiceConnectionUnbindTask());
        }
        this.mStateMachine.releaseContentsViewController();
        if (this.mIsReceiverResistered) {
            this.mIsReceiverResistered = false;
        }
        getWindow().clearFlags(128);
        unmuteSound();
        this.mUpdateDisplayController.stop();
        SpiritLevelMonitor.getInstance(this).setCameraAccessor(null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void releaseCamera() {
        CameraDeviceHandler cameraDeviceHandler = this.mCameraDeviceHandler;
        if (cameraDeviceHandler != null) {
            cameraDeviceHandler.disableFpsLimitation();
            this.mCameraDeviceHandler.closeCamera();
            StateMachine stateMachine = this.mStateMachine;
            if (stateMachine != null) {
                stateMachine.unregisterCameraDeviceCallback();
            }
            this.mCameraDeviceHandler = null;
            return;
        }
        getCameraDevice().closeCamera();
    }

    private final class ThermalAlertReceiverOnPauseTask implements Runnable {
        private ThermalAlertReceiverOnPauseTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                if (!CinemaProActivity.this.mIsBackgroundWorkFinished) {
                    CinemaProActivity.this.mThermalAlertReceiver.onPause();
                    CinemaProActivity.this.mBatteryChangedReceiver.onPause();
                }
            }
        }
    }

    private final class PhotosServiceConnectionUnbindTask implements Runnable {
        private PhotosServiceConnectionUnbindTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                if (!CinemaProActivity.this.mIsBackgroundWorkFinished && CinemaProActivity.this.mPhotosServiceConnection != null) {
                    CinemaProActivity.this.mPhotosServiceConnection.unbindService();
                }
            }
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onStop() {
        if (CamLog.VERBOSE) {
            logLifeCycleIn(TAG, LifeCycleIds.ON_STOP);
        }
        PerfLog.ACTIVITY_ON_STOP.begin();
        super.onStop();
        if (PlatformCapability.hasDeviceError()) {
            finishAndRemoveTask();
            Process.killProcess(Process.myPid());
        } else if (PlatformCapability.isPrepared()) {
            this.mMarkInMigrationServiceClient.stopMigration();
            PerfLog.ACTIVITY_ON_STOP.end();
            if (CamLog.VERBOSE) {
                logLifeCycleOut(TAG, LifeCycleIds.ON_STOP);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onDestroy() {
        PerfLog.ACTIVITY_ON_DESTROY.begin();
        if (CamLog.DEBUG) {
            CamLog.m77d("onDestroy() : E");
        }
        if (CamLog.VERBOSE) {
            logLifeCycleIn(TAG, LifeCycleIds.ON_DESTROY);
        }
        super.onDestroy();
        if (PlatformCapability.isPrepared()) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("onDestroy():[IN]");
            }
            getDownAll();
            synchronized (this.mBackgroundWorkLock) {
                this.mIsBackgroundWorkFinished = false;
            }
            if (this.mBackgroundWorker != null) {
                Object[] objArr = 0;
                Object[] objArr2 = 0;
                if (!PlatformCapability.isNagaraBoard() && !PlatformCapability.isSagamiBoard()) {
                    this.mBackgroundWorker.execute(new PhotosServiceConnectionDestroyTask());
                }
                this.mBackgroundWorker.execute(new ThermalAlertReceiverOnDestroyTask());
                this.mBackgroundWorker.execute(new BackgroundWorkFinishedCheckTask());
                this.mBackgroundWorker.shutdown();
                try {
                    if (!this.mBackgroundWorker.awaitTermination(1000L, TimeUnit.MILLISECONDS)) {
                        synchronized (this.mBackgroundWorkLock) {
                            if (!this.mIsBackgroundWorkFinished) {
                                this.mIsBackgroundWorkFinished = true;
                                this.mThermalAlertReceiver.onDestroy();
                                this.mBatteryChangedReceiver.onDestroy();
                            }
                            this.mPhotosServiceConnection = null;
                        }
                    }
                } catch (InterruptedException unused) {
                    CamLog.m79e("mBackgroundWorker.shutdown is Timeout.");
                    synchronized (this.mBackgroundWorkLock) {
                        if (!this.mIsBackgroundWorkFinished) {
                            this.mIsBackgroundWorkFinished = true;
                            this.mThermalAlertReceiver.onDestroy();
                            this.mBatteryChangedReceiver.onDestroy();
                        }
                        this.mPhotosServiceConnection = null;
                    }
                }
            }
            if (PermissionsUtil.arePermissionsGranted(this, this.REQUESTED_PERMISSIONS)) {
                ProjectDatabaseCopyResultNotifier.unregisterListener(this.mDatabaseCopyResultListener);
            }
            if (CamLog.VERBOSE) {
                logLifeCycleOut(TAG, LifeCycleIds.ON_DESTROY);
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("onDestroy() : X");
            }
            PerfLog.ACTIVITY_ON_DESTROY.end();
        }
    }

    private final class ThermalAlertReceiverOnDestroyTask implements Runnable {
        private ThermalAlertReceiverOnDestroyTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                if (!CinemaProActivity.this.mIsBackgroundWorkFinished) {
                    CinemaProActivity.this.mThermalAlertReceiver.onDestroy();
                    CinemaProActivity.this.mBatteryChangedReceiver.onDestroy();
                }
            }
        }
    }

    private final class PhotosServiceConnectionDestroyTask implements Runnable {
        private PhotosServiceConnectionDestroyTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                CinemaProActivity.this.mPhotosServiceConnection = null;
            }
        }
    }

    private final class BackgroundWorkFinishedCheckTask implements Runnable {
        private BackgroundWorkFinishedCheckTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            synchronized (CinemaProActivity.this.mBackgroundWorkLock) {
                CinemaProActivity.this.mIsBackgroundWorkFinished = true;
            }
        }
    }

    private void getDownAll() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_FINALIZE, new Object[0]);
        }
        UserSettings userSettings = this.mUserSettings;
        if (userSettings != null) {
            userSettings.release();
        }
        unregisterMessageDialogListener(this.mMessageDialogResultHandler);
        unregisterMessageDialogListener(this.mMessageDialogListener);
        this.mMessageDialogResultHandler = null;
        this.mStateMachine = null;
        this.mAutoPowerOffTimer = null;
        this.mThermalAlertReceiverReadyTaskFuture = null;
        this.mShutDownReceiver = null;
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyLongPress(int i, KeyEvent keyEvent) {
        if ((this.mViewBinder == null || !onKeyEvent(i, keyEvent)) && !isIgnoreKey(i)) {
            return super.onKeyLongPress(i, keyEvent);
        }
        return true;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (CamLog.DEBUG) {
            CamLog.m77d("KeyEvent.getEventTime() = " + keyEvent.getEventTime());
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("CinemaProActivity.onKeyDown() : KEYCODE=" + i);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("onKeyDown():[IN]");
        }
        if (isFinishing()) {
            return true;
        }
        if ((this.mViewBinder == null || !onKeyEvent(i, keyEvent)) && !isIgnoreKey(i)) {
            return super.onKeyDown(i, keyEvent);
        }
        return true;
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (CamLog.DEBUG) {
            CamLog.m77d("KeyEvent.getEventTime() = " + keyEvent.getEventTime());
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("CinemaProActivity.onKeyUp() : KEYCODE=" + i);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("onKeyUp():[IN]");
        }
        if (isFinishing()) {
            return true;
        }
        if ((this.mViewBinder == null || !onKeyEvent(i, keyEvent)) && !isIgnoreKey(i)) {
            return super.onKeyUp(i, keyEvent);
        }
        return true;
    }

    private boolean isIgnoreKey(int i) {
        switch (C099020.f188x8860e312[KeyEventTranslator.translateKeyCode(i).ordinal()]) {
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
                return true;
            default:
                return false;
        }
    }

    private void interceptTouchEvent(boolean z) {
        MotionEvent motionEvent;
        if (z && (motionEvent = this.mLastMotionEvent) != null && motionEvent.getAction() != 3) {
            MotionEvent motionEventObtain = MotionEvent.obtain(this.mLastMotionEvent);
            motionEventObtain.setAction(3);
            dispatchTouchEvent(motionEventObtain);
        }
        this.mIsTouchEventIntercepted = z;
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (this.mIsTouchEventIntercepted) {
            return true;
        }
        this.mLastMotionEvent = motionEvent;
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.core.app.ComponentActivity, android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (keyEvent.getAction() == 0) {
            if (!startKeyEventHandling(keyEvent.getKeyCode())) {
                CamLog.m77d("onKeyEvent() startEventHandling() not accepted. requested:" + keyEvent.getKeyCode() + " current:" + this.mHandlingKeyEvent);
                return true;
            }
        } else if (!stopKeyEventHandling(keyEvent.getKeyCode())) {
            CamLog.m77d("onKeyEvent() stopEventHandling() not accepted. requested:" + keyEvent.getKeyCode() + " current:" + this.mHandlingKeyEvent);
            return true;
        }
        interceptTouchEvent(keyEvent.getAction() == 0);
        return super.dispatchKeyEvent(keyEvent);
    }

    private boolean startKeyEventHandling(int i) {
        Integer num = this.mHandlingKeyEvent;
        if (num == null) {
            this.mHandlingKeyEvent = Integer.valueOf(i);
            return true;
        }
        if (num.intValue() == i) {
            return true;
        }
        if (80 != this.mHandlingKeyEvent.intValue() || 27 != i) {
            return false;
        }
        this.mHandlingKeyEvent = Integer.valueOf(i);
        return true;
    }

    private boolean stopKeyEventHandling(int i) {
        Integer num = this.mHandlingKeyEvent;
        if (num == null) {
            return true;
        }
        if (!num.equals(Integer.valueOf(i))) {
            return false;
        }
        this.mHandlingKeyEvent = null;
        return true;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public void onCancel(DialogInterface dialogInterface) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onCancel finish()");
        }
        finish();
    }

    public boolean isDeviceInSecurityLock() {
        KeyguardManager keyguardManager = (KeyguardManager) getSystemService("keyguard");
        return keyguardManager != null && keyguardManager.isKeyguardLocked();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onNewIntent(Intent intent) {
        if (CamLog.DEBUG) {
            CamLog.m77d("onNewIntent() : E");
        }
        setIntent(intent);
        if (PermissionsUtil.arePermissionsGranted(this, this.REQUESTED_PERMISSIONS)) {
            if (StorageUtil.isStorageMounted(this, getCurrentStorageType()) && !StorageUtil.isStorageAccessGranted(this, getCurrentStorageType())) {
                startStorageAccessPermissionActivity(getCurrentStorageType());
            } else {
                setup();
            }
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("onNewIntent() : X");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isRecording() {
        StateMachine stateMachine = this.mStateMachine;
        return stateMachine != null && stateMachine.isRecording();
    }

    public CameraDeviceHandler getCameraDevice() {
        return ((CinemaProApplication) getApplicationContext()).getCameraDevice();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideSystemUi();
        }
    }

    public void finishAndKillProcess() {
        prepareFinish();
        finishAndRemoveTask();
    }

    private void hideSystemUi() {
        WindowInsetsController windowInsetsController = getWindow().getDecorView().getWindowInsetsController();
        if (windowInsetsController != null) {
            windowInsetsController.hide(WindowInsets.Type.statusBars());
            windowInsetsController.hide(WindowInsets.Type.navigationBars());
            windowInsetsController.setSystemBarsBehavior(2);
        }
    }

    private void prepareFinish() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_PAUSE, false);
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onActivityResult: requestCode: " + i + ", resultCode: " + i2);
        }
        super.onActivityResult(i, i2, intent);
        if (PlatformCapability.isPrepared() || i == 12 || i == 24) {
            if (i != 23) {
                if (i == 24) {
                    this.mIsAccessPermissionRequesting = false;
                    if (i2 == -1) {
                        setup();
                    } else if (i2 == 2) {
                        if (getCurrentStorageType() == StorageType.INTERNAL) {
                            finish();
                        } else {
                            clearProjectInfo();
                        }
                    }
                }
            } else if (i2 == -1) {
                CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET, Float.valueOf(intent.getFloatExtra(SpiritLevelCalibrationFragment.EXTRA_CALIBRATION_OFFSET, 0.0f)));
                CinemaSettings.getInstance().apply();
                ResearchUtil.getInstance().sendCalibrationFinishEvent();
            }
            SparseArray<OnActivityResultListener> sparseArray = this.mActivityResultListeners;
            if (sparseArray != null) {
                OnActivityResultListener onActivityResultListener = sparseArray.get(i);
                if (onActivityResultListener != null && onActivityResultListener.onActivityResult(i, i2, intent)) {
                    this.mActivityResultListeners.remove(i);
                }
                if (this.mActivityResultListeners.size() == 0) {
                    this.mActivityResultListeners = null;
                }
            }
        }
    }

    @Override // android.app.Activity
    public void finish() {
        if (!isInLockTaskMode()) {
            prepareFinish();
        }
        super.finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void finishUrgently() {
        prepareFinish();
        super.finish();
    }

    private void createBatteryChangedReceiver() {
        synchronized (this.mBackgroundWorkLock) {
            this.mBatteryChangedReceiver = new BatteryChangedReceiver(this, this.mBatteryChangedListener);
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onResume() {
        this.mIsPaused = false;
        boolean zCheckAndRequestSelfPermissions = checkAndRequestSelfPermissions(12);
        if (!PlatformCapability.isPrepared()) {
            super.onResume();
            return;
        }
        this.mCameraDeviceHandler = getCameraDevice();
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.registerCameraDeviceCallback();
        }
        getCameraDevice().setIsInShutdownNow(false);
        registerShutDownReceiver();
        PerfLog.ACTIVITY_ON_RESUME.begin();
        if (CamLog.DEBUG) {
            CamLog.m77d("onResume() : E");
        }
        if (CamLog.VERBOSE) {
            logLifeCycleIn(TAG, LifeCycleIds.ON_RESUME);
        }
        getCameraDevice().setActivityForeground(true);
        if (!zCheckAndRequestSelfPermissions) {
            if (!StorageUtil.isStorageAccessGranted(this, StorageType.INTERNAL)) {
                clearProjectInfo();
                startStorageAccessPermissionActivity(StorageType.INTERNAL);
            } else if (getCurrentStorageType() == StorageType.EXTERNAL_CARD && StorageUtil.isStorageMounted(this, getCurrentStorageType()) && !StorageUtil.isStorageAccessGranted(this, getCurrentStorageType())) {
                startStorageAccessPermissionActivity(getCurrentStorageType());
            } else {
                doResume();
            }
        }
        sendBroadcast(new Intent(IntentConstants.BroadcastIntent.ACTION_CAMERA_LAUNCH));
        AutoPowerOffTimer autoPowerOffTimer = this.mAutoPowerOffTimer;
        if (autoPowerOffTimer != null) {
            autoPowerOffTimer.enableAutoPowerOffTimer();
        }
        if (this.mViewBinder != null && !PlatformCapability.isYodoBoard()) {
            this.mViewBinder.showMessageDialog(DialogId.HIGH_TEMP_WARNING, new Object[0]);
        }
        if (CamLog.VERBOSE) {
            logLifeCycleOut(TAG, LifeCycleIds.ON_RESUME);
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("onResume() : X");
        }
        PerfLog.ACTIVITY_ON_RESUME.end();
        super.onResume();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onPause() {
        Future future;
        if (!PlatformCapability.isPrepared()) {
            super.onPause();
            getCameraDevice().closeCamera();
            return;
        }
        this.mIsPaused = true;
        if (this.mCheckAndRequestSelfPermissionsTask != null) {
            CinemaProApplication.getUiThreadHandler().removeCallbacks(this.mCheckAndRequestSelfPermissionsTask);
            this.mCheckAndRequestSelfPermissionsTask = null;
        }
        Future future2 = this.mProjectLoadFuture;
        if (future2 != null) {
            future2.cancel(true);
        }
        this.mHandler.removeCallbacks(this.mCancelProjectLoadTask);
        if (!TextUtils.isEmpty(this.mProjectInfo.getProjectName()) && (future = this.mProjectLoadFuture) != null && future.isDone() && !this.mIsProjectLoadFailed && this.mProjectInfo.getStorageType() != null) {
            saveProjectInfo();
        }
        this.mIsProjectLoadFailed = false;
        CinemaSettings.getInstance().apply();
        if (isRecording()) {
            this.mCameraDeviceHandler.stopAudioRecording();
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("onPause()");
        }
        PerfLog.ACTIVITY_ON_PAUSE.begin();
        if (CamLog.DEBUG) {
            CamLog.m77d("onPause() : E");
        }
        if (CamLog.VERBOSE) {
            logLifeCycleIn(TAG, LifeCycleIds.ON_PAUSE);
        }
        getCameraDevice().setActivityForeground(false);
        sendBroadcast(new Intent(IntentConstants.BroadcastIntent.ACTION_CAMERA_FINISH));
        if (PermissionsUtil.arePermissionsGranted(getApplicationContext(), this.REQUESTED_PERMISSIONS) && (!StorageUtil.isStorageMounted(this, getCurrentStorageType()) || StorageUtil.isStorageAccessGranted(this, getCurrentStorageType()))) {
            doPause();
        } else {
            releaseCamera();
        }
        if (CamLog.VERBOSE) {
            logLifeCycleOut(TAG, LifeCycleIds.ON_PAUSE);
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("onPause() : X");
        }
        PerfLog.ACTIVITY_ON_PAUSE.end();
        unRegisterShutDownReceiver();
        AutoPowerOffTimer autoPowerOffTimer = this.mAutoPowerOffTimer;
        if (autoPowerOffTimer != null) {
            autoPowerOffTimer.disableAutoPowerOffTimer();
        }
        super.onPause();
    }

    private void muteSound() {
        AudioManager audioManager = (AudioManager) getSystemService("audio");
        if (audioManager != null) {
            if (audioManager.requestAudioFocus(null, 3, 1) == 1) {
                if (CamLog.VERBOSE) {
                    CamLog.m77d("muteSound: success");
                }
            } else if (CamLog.VERBOSE) {
                CamLog.m77d("muteSound: fail");
            }
        }
    }

    private void unmuteSound() {
        AudioManager audioManager = (AudioManager) getSystemService("audio");
        if (audioManager != null) {
            if (audioManager.abandonAudioFocus(null) == 1) {
                if (CamLog.VERBOSE) {
                    CamLog.m77d("unmuteSound: success");
                }
            } else if (CamLog.VERBOSE) {
                CamLog.m77d("unmuteSound: fail");
            }
        }
    }

    public void pauseAudioPlayback() {
        Intent intent = new Intent(IntentConstants.BroadcastIntent.ACTION_MUSICSERVICE_COMMAND);
        intent.putExtra(IntentConstants.BroadcastIntent.MUSICSERVICE_COMMAND, IntentConstants.BroadcastIntent.MUSICSERVICE_COMMAND_PAUSE);
        sendBroadcast(intent);
        muteSound();
    }

    private int getOrientationDegree() {
        int i;
        int i2 = getResources().getConfiguration().orientation;
        if (i2 == 1) {
            i = 90;
        } else {
            if (i2 != 2) {
                return -1;
            }
            i = 0;
        }
        return (i + ProductConfig.getMountAngle(this)) % 360;
    }

    public int getSensorOrientationDegree() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("ORIENTATION:getSensorOrientationDegree = " + getOrientationDegree());
        }
        return getOrientationDegree();
    }

    private void logLifeCycleIn(String str, LifeCycleIds lifeCycleIds) {
        MeasurePerformance.measureTime(lifeCycleIds.mPerformanceIds, true);
        MeasurePerformance.measureResource("Start " + lifeCycleIds);
        if (lifeCycleIds == LifeCycleIds.ON_CREATE || lifeCycleIds == LifeCycleIds.ON_DESTROY) {
            if (CamLog.VERBOSE) {
                CamLog.m77d(str, lifeCycleIds + " is called:" + hashCode());
            }
        } else if (CamLog.VERBOSE) {
            CamLog.m77d(str, lifeCycleIds + " is called");
        }
    }

    private void logLifeCycleOut(String str, LifeCycleIds lifeCycleIds) {
        if (CamLog.VERBOSE) {
            CamLog.m77d(str, lifeCycleIds + " FINISH.");
        }
        MeasurePerformance.measureResource("End " + lifeCycleIds);
        MeasurePerformance.measureTime(lifeCycleIds.mPerformanceIds, false);
        if (lifeCycleIds == LifeCycleIds.ON_PAUSE) {
            MeasurePerformance.outResult();
        }
    }

    public boolean isInLockTaskMode() {
        ActivityManager activityManager = (ActivityManager) getSystemService("activity");
        return (activityManager == null || activityManager.getLockTaskModeState() == 0) ? false : true;
    }

    private boolean addActivityResultListener(int i, OnActivityResultListener onActivityResultListener) {
        if (this.mActivityResultListeners == null) {
            this.mActivityResultListeners = new SparseArray<>();
        }
        if (this.mActivityResultListeners.get(i) != null) {
            return false;
        }
        this.mActivityResultListeners.put(i, onActivityResultListener);
        return true;
    }

    private void startProjectPickerActivityForResult() {
        addActivityResultListener(21, new OnActivityResultListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.10
            @Override // com.sonyericsson.cameracommon.activity.OnActivityResultListener
            public boolean onActivityResult(int i, int i2, Intent intent) {
                if (i == 21) {
                    if (i2 == -1) {
                        CinemaProActivity.this.mStartPickerActivityState = StartPickerActivityState.COMPLETED;
                        CinemaProActivity.this.mLoadProjectName = intent == null ? null : intent.getStringExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME");
                        CinemaProActivity.this.mLoadStorageType = intent != null ? (StorageType) intent.getSerializableExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", StorageType.class) : null;
                        ResearchUtil.getInstance().updateCreateProjectStatus(true);
                    } else {
                        CinemaProActivity.this.mStartPickerActivityState = StartPickerActivityState.NONE;
                        CinemaProActivity.this.resetLoadProjectInfo();
                        ResearchUtil.getInstance().sendCreateProjectEvent(Event.CreateProjectAction.CANCEL, CinemaProActivity.this.mLoadStorageType);
                    }
                    if (!CinemaProActivity.this.mIsPaused) {
                        CinemaProActivity.this.loadProject();
                    }
                }
                return true;
            }
        });
        ArchiveIntents.startProjectPickerActivityForResult(this, 21, getCurrentStorageType());
        this.mStartPickerActivityState = StartPickerActivityState.REQUESTED;
    }

    private void setProjectSettings() {
        VideoSize videoSize = (VideoSize) getUserSettings().get(UserSettingKey.VIDEO_SIZE);
        Fps fps = (Fps) getUserSettings().get(UserSettingKey.FPS);
        VideoHdr videoHdr = (VideoHdr) getUserSettings().get(UserSettingKey.VIDEO_HDR);
        VideoCodec videoCodec = (VideoCodec) getUserSettings().get(UserSettingKey.VIDEO_CODEC);
        this.mProjectInfo.setProjectSettings(videoSize.toString(), videoSize.getVideoRect().width(), videoSize.getVideoRect().height(), getString(UserSettingResource.getShortStringResId(videoSize)), fps.toString(), getString(UserSettingResource.getShortStringResId(fps)), videoHdr.toString(), getString(UserSettingResource.getShortStringResId(videoHdr)), videoCodec.toString(), getString(UserSettingResource.getShortStringResId(videoCodec)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadProject() {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.onProjectLoadStarted();
        }
        this.mIsProjectLoadCompleted = false;
        this.mHandler.postDelayed(this.mCancelProjectLoadTask, PROJECT_LOAD_TIMEOUT_MILLIS);
        this.mProjectLoadFuture = this.mProjectLoadExecService.submit(new ProjectLoadTask(this.mLoadProjectName, getCurrentStorageType(), this.mStartPickerActivityState));
        this.mStartPickerActivityState = StartPickerActivityState.NONE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onProjectLoadCompleted(ProjectInfo projectInfo, StartPickerActivityState startPickerActivityState) {
        String lastProjectName;
        if (CamLog.DEBUG) {
            CamLog.m77d("onProjectLoadCompleted()");
        }
        this.mHandler.removeCallbacks(this.mCancelProjectLoadTask);
        if (this.mProjectLoadFuture.isCancelled()) {
            return;
        }
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProActivity.11
            @Override // java.lang.Runnable
            public void run() {
                if (CinemaProActivity.this.mIsPaused) {
                    return;
                }
                CinemaProActivity.this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_RESUME, new Object[0]);
            }
        });
        if (this.mViewBinder == null) {
            return;
        }
        StorageType currentStorageType = getCurrentStorageType();
        if (projectInfo == null) {
            this.mIsProjectLoadFailed = true;
            if (startPickerActivityState == StartPickerActivityState.COMPLETED) {
                this.mViewBinder.showMessageDialog(DialogId.PROJECT_LOAD_FAILED, new Object[0]);
                this.mViewBinder.onProjectLoadFailed();
            } else {
                if (!StorageUtil.isStorageMounted(this, currentStorageType)) {
                    lastProjectName = getLastProjectName();
                } else {
                    this.mViewBinder.showMessageDialog(DialogId.PROJECT_LOAD_FAILED, new Object[0]);
                }
                copyProjectInfo(CinemaProject.createProject(lastProjectName, getCurrentStorageType()));
                this.mViewBinder.onProjectLoadCompleted(this.mProjectInfo);
            }
            lastProjectName = null;
            copyProjectInfo(CinemaProject.createProject(lastProjectName, getCurrentStorageType()));
            this.mViewBinder.onProjectLoadCompleted(this.mProjectInfo);
        } else {
            copyProjectInfo(projectInfo);
            this.mProjectInfo.setStorageType(currentStorageType);
            this.mViewBinder.onProjectLoadCompleted(this.mProjectInfo);
        }
        this.mIsProjectLoadCompleted = true;
        saveProjectInfo();
    }

    private void copyProjectInfo(ProjectInfo projectInfo) {
        this.mProjectInfo.copyFrom(projectInfo);
    }

    private CapturingMode getLastCapturingMode() {
        return (CapturingMode) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_LAST_CAPTURING_MODE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getLastProjectName() {
        return (String) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_LAST_PROJECT_NAME);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public StorageType getLastStorageType() {
        return (StorageType) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_LAST_STORAGE_TYPE);
    }

    private void clearProjectInfo() {
        StorageType storageType = StorageType.INTERNAL;
        this.mLoadStorageType = storageType;
        copyProjectInfo(CinemaProject.createProject(null, storageType));
        saveProjectInfo();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void resetLoadProjectInfo() {
        this.mLoadStorageType = getLastStorageType();
        this.mLoadProjectName = getLastProjectName();
    }

    private void saveProjectInfo() {
        CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_LAST_PROJECT_NAME, this.mProjectInfo.getProjectName());
        CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_LAST_STORAGE_TYPE, this.mProjectInfo.getStorageType());
        CinemaSettings cinemaSettings = CinemaSettings.getInstance();
        CinemaSettingKeys.Key<Boolean> key = CinemaSettingKeys.KEY_LAST_PROJECT_STARTED;
        boolean z = true;
        if (this.mProjectInfo.getLastClipId() < 1 && !this.mProjectInfo.hasScreenGrab()) {
            z = false;
        }
        cinemaSettings.set(key, Boolean.valueOf(z));
    }

    public boolean checkAndRequestSelfPermissions(final int i) {
        if (PermissionsUtil.arePermissionsGranted(this, this.REQUESTED_PERMISSIONS)) {
            return false;
        }
        if (this.mCheckAndRequestSelfPermissionsTask != null) {
            CinemaProApplication.getUiThreadHandler().removeCallbacks(this.mCheckAndRequestSelfPermissionsTask);
        }
        this.mCheckAndRequestSelfPermissionsTask = new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProActivity.12
            @Override // java.lang.Runnable
            public void run() {
                CamLog.m77d("CheckAndRequestSelfPermissionsTask run");
                CinemaProActivity cinemaProActivity = CinemaProActivity.this;
                cinemaProActivity.checkAndRequestSelfPermissions(i, cinemaProActivity.REQUESTED_PERMISSIONS, null);
            }
        };
        CinemaProApplication.getUiThreadHandler().post(this.mCheckAndRequestSelfPermissionsTask);
        return true;
    }

    public boolean checkAndRequestSelfPermissions(int i, final String[] strArr, final PermissionCheckCallback permissionCheckCallback) {
        boolean zCheckAndRequestSelfPermissions = PermissionsUtil.checkAndRequestSelfPermissions(this, i, strArr);
        if (zCheckAndRequestSelfPermissions) {
            addActivityResultListener(i, new OnActivityResultListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.13
                @Override // com.sonyericsson.cameracommon.activity.OnActivityResultListener
                public boolean onActivityResult(int i2, int i3, Intent intent) {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("RequestPermissionActivity requestCode=" + i2 + ", result=" + i3);
                    }
                    if (i2 == 12 && i3 == -1) {
                        if (!PermissionsUtil.arePermissionsGranted(CinemaProActivity.this, strArr)) {
                            CinemaProActivity.this.finish();
                        } else {
                            CinemaProActivity.this.setup();
                        }
                    }
                    PermissionCheckCallback permissionCheckCallback2 = permissionCheckCallback;
                    if (permissionCheckCallback2 == null) {
                        return true;
                    }
                    permissionCheckCallback2.onPermissionChecked(strArr);
                    return true;
                }
            });
        }
        return zCheckAndRequestSelfPermissions;
    }

    public int getBatteryLevel() {
        int batteryLevel;
        synchronized (this.mBackgroundWorkLock) {
            batteryLevel = this.mBatteryChangedReceiver.getBatteryLevel();
        }
        return batteryLevel;
    }

    public boolean isAlreadyBcl() {
        boolean zIsAlreadyBcl;
        synchronized (this.mBackgroundWorkLock) {
            zIsAlreadyBcl = this.mBatteryChangedReceiver.isAlreadyBcl();
        }
        return zIsAlreadyBcl;
    }

    public boolean isLowBattery() {
        boolean zIsLowBattery;
        synchronized (this.mBackgroundWorkLock) {
            zIsLowBattery = this.mBatteryChangedReceiver.isLowBattery();
        }
        return zIsLowBattery;
    }

    public void disablePreviewScreenshots() {
        setRecentsScreenshotEnabled(false);
    }

    public void thermalStateChanged(final SystemEventNotifier.ThermalState thermalState) {
        this.mLastThermalState = thermalState;
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProActivity.14
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = CinemaProActivity.this.mSystemEventListeners.iterator();
                while (it.hasNext()) {
                    ((SystemEventNotifier.SystemEventListener) it.next()).onThermalStateChanged(thermalState);
                }
            }
        });
    }

    public void batteryStateChanged(final SystemEventNotifier.BatteryState batteryState, final int i) {
        this.mLastBatteryState = batteryState;
        this.mLastBatteryLevel = i;
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProActivity.15
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = CinemaProActivity.this.mSystemEventListeners.iterator();
                while (it.hasNext()) {
                    ((SystemEventNotifier.SystemEventListener) it.next()).onBatteryStateChanged(batteryState, i);
                }
            }
        });
    }

    public void updateDisplay() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProActivity.16
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = CinemaProActivity.this.mUpdateDisplayListeners.iterator();
                while (it.hasNext()) {
                    ((UpdateDisplayMonitor.UpdateDisplayListener) it.next()).onUpdateDisplayRequested();
                }
            }
        });
    }

    public boolean onKeyEvent(int i, KeyEvent keyEvent) {
        KeyEventTranslator.TranslatedKeyCode translatedKeyCodeTranslateKeyCode = KeyEventTranslator.translateKeyCode(i);
        Iterator<KeyEventNotifier.KeyEventListener> it = this.mKeyEventListeners.iterator();
        boolean zOnKeyEvent = false;
        while (it.hasNext()) {
            zOnKeyEvent |= it.next().onKeyEvent(translatedKeyCodeTranslateKeyCode, keyEvent);
        }
        return zOnKeyEvent;
    }

    public void recordButtonStateChanged(final RecordControlFrameFragment.RecordButtonState recordButtonState) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProActivity.17
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = CinemaProActivity.this.mRecordButtonEventListeners.iterator();
                while (it.hasNext()) {
                    ((RecordButtonEventNotifier.RecordButtonEventListener) it.next()).onRecordButtonEvent(recordButtonState);
                }
            }
        });
    }

    public Rect getSurfacePreviewRect() {
        View viewFindViewById = findViewById(C1007R.id.surface_container);
        if (viewFindViewById == null) {
            return null;
        }
        Rect rect = new Rect();
        viewFindViewById.getDrawingRect(rect);
        return rect;
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public StorageType getCurrentStorageType() {
        return this.mLoadStorageType;
    }

    private class AutoPowerOffListenerImpl implements AutoPowerOffTimer.AutoPowerOffListener {
        private AutoPowerOffListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.AutoPowerOffTimer.AutoPowerOffListener
        public void onAutoPowerOffWarning() {
            if (CinemaProActivity.this.mViewBinder != null) {
                CinemaProActivity.this.mViewBinder.requestShowToast(ToastView.MessageType.AUTO_POWER_OFF_TIMER);
            }
        }

        @Override // com.sonymobile.cinemapro.AutoPowerOffTimer.AutoPowerOffListener
        public void onAutoPowerOffTimerRestarted() {
            if (CinemaProActivity.this.mViewBinder != null && !CinemaProActivity.this.isRecording()) {
                CinemaProActivity.this.mViewBinder.requestHideToast();
            }
            ResearchUtil.getInstance().sendAutoPowerOffEvent(true);
        }

        @Override // com.sonymobile.cinemapro.AutoPowerOffTimer.AutoPowerOffListener
        public void onAutoPowerOff() {
            ResearchUtil.getInstance().sendAutoPowerOffEvent(false);
            CinemaProActivity.this.finish();
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public Storage getStorage() {
        return this.mStorage;
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public long getMinRecordingFileSize() {
        return this.mStateMachine.getMinRecordingFileSize();
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public UserSettings getUserSettings() {
        if (isFinishing()) {
            return null;
        }
        return this.mUserSettings;
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable
    public void setPreviewRequestListener(PreviewRequestable.PreviewRequestListener previewRequestListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.setPreviewRequestListener(previewRequestListener);
    }

    @Override // com.sonymobile.cinemapro.Messageable
    public void setRequestToastListener(Messageable.ToastRequestListener toastRequestListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.setToastRequestListener(toastRequestListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerFocusInfoCallback(CameraAccessor.FocusInfoCallback focusInfoCallback) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerFocusInfoCallback(focusInfoCallback);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterFocusInfoCallback(CameraAccessor.FocusInfoCallback focusInfoCallback) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterFocusInfoCallback(focusInfoCallback);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerRecordingEventListener(CameraAccessor.RecordingEventListener recordingEventListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerRecordingEventListener(recordingEventListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterRecordingEventListener(CameraAccessor.RecordingEventListener recordingEventListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterRecordingEventListener(recordingEventListener);
    }

    @Override // com.sonymobile.cinemapro.SystemEventNotifier
    public void registerSystemEventListener(SystemEventNotifier.SystemEventListener systemEventListener) {
        this.mSystemEventListeners.addIfAbsent(systemEventListener);
        if (systemEventListener != null) {
            systemEventListener.onBatteryStateChanged(this.mLastBatteryState, this.mLastBatteryLevel);
            systemEventListener.onThermalStateChanged(this.mLastThermalState);
        }
    }

    @Override // com.sonymobile.cinemapro.SystemEventNotifier
    public void unregisterSystemEventListener(SystemEventNotifier.SystemEventListener systemEventListener) {
        this.mSystemEventListeners.remove(systemEventListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerSettingValueChangedListener(CameraAccessor.SettingValueChangedListener settingValueChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerSettingValueChangedListener(settingValueChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterSettingValueChangedListener(CameraAccessor.SettingValueChangedListener settingValueChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterSettingValueChangedListener(settingValueChangedListener);
    }

    @Override // com.sonymobile.cinemapro.UpdateDisplayMonitor
    public void registerUpdateDisplayListener(UpdateDisplayMonitor.UpdateDisplayListener updateDisplayListener) {
        this.mUpdateDisplayListeners.addIfAbsent(updateDisplayListener);
    }

    @Override // com.sonymobile.cinemapro.UpdateDisplayMonitor
    public void unregisterUpdateDisplayListener(UpdateDisplayMonitor.UpdateDisplayListener updateDisplayListener) {
        this.mUpdateDisplayListeners.remove(updateDisplayListener);
    }

    @Override // com.sonymobile.cinemapro.KeyEventNotifier
    public void registerKeyEventListener(KeyEventNotifier.KeyEventListener keyEventListener) {
        this.mKeyEventListeners.addIfAbsent(keyEventListener);
    }

    @Override // com.sonymobile.cinemapro.KeyEventNotifier
    public void unregisterKeyEventListener(KeyEventNotifier.KeyEventListener keyEventListener) {
        this.mKeyEventListeners.remove(keyEventListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerSwitchCameraListener(CameraAccessor.SwitchCameraListener switchCameraListener) {
        if (this.mStateMachine.isPreviewStateReady()) {
            switchCameraListener.onFinished();
        }
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerSwitchCameraListener(switchCameraListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterSwitchCameraListener(CameraAccessor.SwitchCameraListener switchCameraListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterSwitchCameraListener(switchCameraListener);
    }

    @Override // com.sonymobile.cinemapro.RecordButtonEventNotifier
    public void registerRecordButtonEventListener(RecordButtonEventNotifier.RecordButtonEventListener recordButtonEventListener) {
        this.mRecordButtonEventListeners.addIfAbsent(recordButtonEventListener);
    }

    @Override // com.sonymobile.cinemapro.RecordButtonEventNotifier
    public void unregisterRecordButtonEventListener(RecordButtonEventNotifier.RecordButtonEventListener recordButtonEventListener) {
        this.mRecordButtonEventListeners.remove(recordButtonEventListener);
    }

    @Override // com.sonymobile.cinemapro.RecordingFileSizeMonitor
    public void registerRecordingFileSizeChangedListener(RecordingFileSizeMonitor.RecordingFileSizeChangedListener recordingFileSizeChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerRecordingFileSizeChangedListener(recordingFileSizeChangedListener);
    }

    @Override // com.sonymobile.cinemapro.RecordingFileSizeMonitor
    public void unregisterRecordingFileSizeChangedListener(RecordingFileSizeMonitor.RecordingFileSizeChangedListener recordingFileSizeChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterRecordingFileSizeChangedListener(recordingFileSizeChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerAwbLockStateChangedListener(CameraAccessor.AwbLockStateChangedListener awbLockStateChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerAwbLockStateChangedListener(awbLockStateChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterAwbLockStateChangedListener(CameraAccessor.AwbLockStateChangedListener awbLockStateChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterAwbLockStateChangedListener(awbLockStateChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerProjectInfoListener(CameraAccessor.ProjectInfoListener projectInfoListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerProjectInfoListener(projectInfoListener);
        if (this.mIsProjectLoadCompleted) {
            this.mViewBinder.onProjectLoadCompleted(this.mProjectInfo);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterProjectInfoListener(CameraAccessor.ProjectInfoListener projectInfoListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterProjectInfoListener(projectInfoListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerStorageStateChangedListener(CameraAccessor.StorageStateChangedListener storageStateChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerStorageStateChangedListener(storageStateChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterStorageStateChangedListener(CameraAccessor.StorageStateChangedListener storageStateChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterStorageStateChangedListener(storageStateChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerPoseRotationListener(CameraAccessor.PoseRotationListener poseRotationListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerPoseRotationListener(poseRotationListener);
        this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_START_MONITOR_POSEROTATION, new Object[0]);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterPoseRotationListener(CameraAccessor.PoseRotationListener poseRotationListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterPoseRotationListener(poseRotationListener);
        this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_STOP_MONITOR_POSEROTATION, new Object[0]);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerCaptureSessionListener(CameraAccessor.CaptureSessionListener captureSessionListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerCaptureSessionListener(captureSessionListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterCaptureSessionListener(CameraAccessor.CaptureSessionListener captureSessionListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterCaptureSessionListener(captureSessionListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerZoomChangedListener(CameraAccessor.ZoomChangedListener zoomChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerZoomChangedListener(zoomChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterZoomChangedListener(CameraAccessor.ZoomChangedListener zoomChangedListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterZoomChangedListener(zoomChangedListener);
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable
    public void notifyOnEvfPrepared(Evf evf) {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_EVF_PREPARED, evf);
        }
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable
    public void notifyOnEvfFinalized() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_EVF_FINALIZED, new Object[0]);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestStartRecording(ProjectInfo projectInfo) {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_START_RECORDING, projectInfo);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestStopRecording() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_STOP_RECORDING, new Object[0]);
        }
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable
    public void requestScaleUpAnimation() {
        setProjectSettings();
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.requestScaleUpAnimation(this.mProjectInfo);
        }
    }

    @Override // com.sonymobile.cinemapro.PreviewRequestable
    public void requestScaleDownAnimation() {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.requestScaleDownAnimation();
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public CameraAccessor.CaptureAvailableState checkRecordingAvailable() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            return stateMachine.checkRecordingAvailable();
        }
        return CameraAccessor.CaptureAvailableState.UNAVAILABLE_UNKNOWN;
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public boolean canStopRecording() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            return stateMachine.canStopRecording();
        }
        return false;
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestNotifyTouchedPosition(Rect rect) {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_SET_TOUCHED_POSITION, rect);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestClearFocus() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_CLEAR_FOCUS, new Object());
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestForceTouchFocusMode() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.setFocusModeToDevice(FocusMode.TOUCH_FOCUS);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestSwitchCamera() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_ON_SWITCH_CAMERA, new Object[0]);
        }
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.onSwitchCameraStarted();
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void notifyRecordButtonState(RecordControlFrameFragment.RecordButtonState recordButtonState) {
        recordButtonStateChanged(recordButtonState);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public boolean isPreviewStateReady() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            return stateMachine.isPreviewStateReady();
        }
        return false;
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestCapture(CameraAccessor.CaptureCallback captureCallback) {
        setProjectSettings();
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.requestCapture(getApplicationContext(), this.mProjectInfo, captureCallback);
        }
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.onProjectUpdated(this.mProjectInfo);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public CameraAccessor.CaptureAvailableState checkGrabAvailable() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            return stateMachine.checkGrabAvailable();
        }
        return CameraAccessor.CaptureAvailableState.UNAVAILABLE_UNKNOWN;
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestSwitchAwbLock(boolean z) {
        if (z) {
            this.mUserSettings.set(AwbLock.ON);
        } else {
            this.mUserSettings.set(AwbLock.OFF);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public boolean isAwbLocked() {
        return this.mUserSettings.get(UserSettingKey.AWB_LOCK) == AwbLock.ON;
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestProjectPickerActivity() {
        startProjectPickerActivityForResult();
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void setMarkInFlag(boolean z) {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.setMarkInFlag(z);
        }
    }

    @Override // com.sonymobile.cinemapro.Messageable
    public void registerMessageDialogListener(Messageable.MessageDialogListener messageDialogListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.registerMessageDialogListener(messageDialogListener);
    }

    @Override // com.sonymobile.cinemapro.Messageable
    public void unregisterMessageDialogListener(Messageable.MessageDialogListener messageDialogListener) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.unregisterMessageDialogListener(messageDialogListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerWbCustomStateChangedListener(CameraAccessor.WbCustomStateChangedListener wbCustomStateChangedListener) {
        this.mViewBinder.registerWbCustomStateChangedListener(wbCustomStateChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterWbCustomStateChangedListener(CameraAccessor.WbCustomStateChangedListener wbCustomStateChangedListener) {
        this.mViewBinder.unregisterWbCustomStateChangedListener(wbCustomStateChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerWbCustomPrepareStateChangedListener(CameraAccessor.WbCustomPrepareStateChangedListener wbCustomPrepareStateChangedListener) {
        this.mViewBinder.registerWbCustomPrepareStateChangedListener(wbCustomPrepareStateChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterWbCustomPrepareStateChangedListener(CameraAccessor.WbCustomPrepareStateChangedListener wbCustomPrepareStateChangedListener) {
        this.mViewBinder.unregisterWbCustomPrepareStateChangedListener(wbCustomPrepareStateChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerHistogramChangedListener(CameraAccessor.HistogramChangedListener histogramChangedListener) {
        this.mViewBinder.registerHistogramChangedListener(histogramChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterHistogramChangedListener(CameraAccessor.HistogramChangedListener histogramChangedListener) {
        this.mViewBinder.unregisterHistogramChangedListener(histogramChangedListener);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void registerProperExposureGapChangedListener(CameraAccessor.ProperExposureGapChangedListener properExposureGapChangedListener) {
        CameraDeviceHandler cameraDeviceHandler = this.mCameraDeviceHandler;
        if (cameraDeviceHandler != null) {
            this.mViewBinder.registerProperExposureGapChangedListener(properExposureGapChangedListener, cameraDeviceHandler.getLastProperExposureGapResult());
        } else {
            this.mViewBinder.registerProperExposureGapChangedListener(properExposureGapChangedListener, null);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void unregisterProperExposureGapChangedListener(CameraAccessor.ProperExposureGapChangedListener properExposureGapChangedListener) {
        this.mViewBinder.unregisterProperExposureGapChangedListener(properExposureGapChangedListener);
    }

    @Override // com.sonymobile.cinemapro.Messageable
    public void requestShowDialog(DialogId dialogId) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.showMessageDialog(dialogId, new Object[0]);
        }
    }

    @Override // com.sonymobile.cinemapro.Messageable
    public void requestDismissDialog(DialogId dialogId) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.dismissMessageDialog(dialogId);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestPrepareWbCustom() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_PREPARE_WB_CUSTOM, new Object[0]);
        }
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.onWbCustomPrepareStateChanged(true);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestStartWbCustom() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_START_WB_CUSTOM_TRIGGER, new Object[0]);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestStopWbCustom() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_STOP_WB_CUSTOM_TRIGGER, new Object[0]);
        }
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.onWbCustomPrepareStateChanged(false);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestStartHistogramMonitoring() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_START_MONITOR_HISTOGRAM, new Object[0]);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestStopHistogramMonitoring() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_STOP_MONITOR_HISTOGRAM, new Object[0]);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestStartZoomChangeMonitoring() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_START_MONITOR_ZOOM, new Object[0]);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestStopZoomChangeMonitoring() {
        StateMachine stateMachine = this.mStateMachine;
        if (stateMachine != null) {
            stateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_STOP_MONITOR_ZOOM, new Object[0]);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void changeZoomRatio(float[] fArr, boolean z) {
        CameraDeviceHandler cameraDeviceHandler = this.mCameraDeviceHandler;
        if (cameraDeviceHandler != null) {
            cameraDeviceHandler.changeZoomRatio(fArr, z);
        }
    }

    @Override // com.sonymobile.cinemapro.Messageable
    public void requestShowToast(ToastView.MessageType messageType) {
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder != null) {
            viewBinder.requestShowToast(messageType);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestLaunchRecallSettingsActivity() {
        MrActivityLauncher.launchRecallSettingsActivity(this, this.mUserSettings, CinemaProject.isProjectInfoExists(this, getCurrentStorageType(), this.mLoadProjectName));
        addActivityResultListener(26, new OnActivityResultListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.18
            @Override // com.sonyericsson.cameracommon.activity.OnActivityResultListener
            public boolean onActivityResult(int i, int i2, Intent intent) {
                int intExtra = intent != null ? intent.getIntExtra(MrBaseActivity.EXTRA_KEY_RESULT_TYPE, 0) : 0;
                if (i == 26 && i2 == -1) {
                    if (intExtra == 3) {
                        CinemaProActivity.this.requestShowDialog(DialogId.MEMORY_RECALL_SETTING_LOAD_FAILED);
                    } else if (intExtra == 2) {
                        MrCommonSettings mrCommonSettings = (MrCommonSettings) intent.getSerializableExtra(MrBaseActivity.EXTRA_KEY_COMMON_SETTINGS, MrCommonSettings.class);
                        MrCameraSettings mrCameraSettings = (MrCameraSettings) intent.getSerializableExtra(MrBaseActivity.EXTRA_KEY_CAMERA_SETTINGS, MrCameraSettings.class);
                        if (mrCommonSettings == null || mrCameraSettings == null) {
                            throw new IllegalArgumentException("settings cannot be null");
                        }
                        if (!CinemaProActivity.this.canMrSettingsBeApplied(mrCameraSettings)) {
                            return true;
                        }
                        String stringExtra = intent.getStringExtra(MrBaseActivity.EXTRA_KEY_SLOT_NUM);
                        CinemaProActivity.this.applyMRCommonSettings(mrCommonSettings);
                        CinemaProActivity.this.applyMRCameraSettings(mrCameraSettings);
                        CinemaProActivity.this.mViewBinder.showMessageDialog(DialogId.MEMORY_RECALL_SETTING_LOADED_SUCCESSFUL, Objects.requireNonNull(stringExtra));
                        ResearchUtil.getInstance().sendMemoryEvent(Event.ChangeSettingAction.SET.toString(), Event.MemoryOrRecall.RECALL.toString());
                    }
                }
                return true;
            }
        });
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor
    public void requestLaunchSaveSettingsActivity() {
        MrActivityLauncher.launchSaveSettingsActivity(this, this.mUserSettings);
        addActivityResultListener(25, new OnActivityResultListener() { // from class: com.sonymobile.cinemapro.CinemaProActivity.19
            @Override // com.sonyericsson.cameracommon.activity.OnActivityResultListener
            public boolean onActivityResult(int i, int i2, Intent intent) {
                int intExtra = intent != null ? intent.getIntExtra(MrBaseActivity.EXTRA_KEY_RESULT_TYPE, 0) : 0;
                if (i == 25 && i2 == -1 && intExtra == 1) {
                    CinemaProActivity.this.mViewBinder.showMessageDialog(DialogId.MEMORY_RECALL_SETTING_SAVED_SUCCESSFUL, Objects.requireNonNull(intent.getStringExtra(MrBaseActivity.EXTRA_KEY_SLOT_NUM)));
                    ResearchUtil.getInstance().sendMemoryEvent(Event.ChangeSettingAction.SET.toString(), Event.MemoryOrRecall.MEMORY.toString());
                }
                return true;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean canMrSettingsBeApplied(MrCameraSettings mrCameraSettings) {
        Fps fps = mrCameraSettings.getFps();
        CaptureFps captureFps = mrCameraSettings.getCaptureFps();
        VideoSize videoSize = mrCameraSettings.getVideoSize();
        if (getCurrentStorageType() != StorageType.EXTERNAL_CARD) {
            return true;
        }
        if (RecordingProfile.isHighBitrateForSDcard(videoSize, fps)) {
            if (fps == Fps.FPS_119_88) {
                requestShowDialog(DialogId.UNABLE_TO_RECORDING_DUE_TO_HIGH_SPEED);
            } else if (fps == Fps.FPS_60) {
                requestShowDialog(DialogId.UNABLE_TO_RECORDING_DUE_TO_4K_60FPS);
            }
            return false;
        }
        if (!RecordingProfile.isHighBitrateForSDcard(videoSize, captureFps)) {
            return true;
        }
        requestShowDialog(DialogId.UNABLE_TO_SELECT_FPS_DUE_TO_RECORDING_SD_CARD);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyMRCommonSettings(MrCommonSettings mrCommonSettings) {
        CinemaSettings cinemaSettings = CinemaSettings.getInstance();
        cinemaSettings.set(CinemaSettingKeys.KEY_FRAME_LINE, mrCommonSettings.getFrameLine());
        cinemaSettings.set(CinemaSettingKeys.KEY_GRID_LINE, mrCommonSettings.getGridLine());
        cinemaSettings.set(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT, mrCommonSettings.getRemainingMemoryFormat());
        cinemaSettings.set(CinemaSettingKeys.KEY_MIC, mrCommonSettings.getMic());
        cinemaSettings.set(CinemaSettingKeys.KEY_AUDIO_LEVEL, mrCommonSettings.getAudioLevel());
        cinemaSettings.set(CinemaSettingKeys.KEY_CAMERA_KEY, mrCommonSettings.getCameraKey());
        cinemaSettings.set(CinemaSettingKeys.KEY_VOLUME_KEY, mrCommonSettings.getVolumeKey());
        cinemaSettings.set(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION, mrCommonSettings.getRecordButtonPosition());
        cinemaSettings.set(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_1ST, mrCommonSettings.getFocusLabelPosition());
        cinemaSettings.set(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_2ND, mrCommonSettings.getFocusLabelPosition2nd());
        cinemaSettings.set(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED, mrCommonSettings.getFocusSpeed());
        cinemaSettings.set(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED, mrCommonSettings.getFocusLabelEnabled());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyMRCameraSettings(MrCameraSettings mrCameraSettings) {
        Lens lens = mrCameraSettings.getLens();
        if (lens != null && lens != this.mUserSettings.get(UserSettingKey.LENS)) {
            this.mUserSettings.set(lens);
            this.mUserSettings.changeCapturingMode(lens.getCapturingMode());
        }
        this.mUserSettings.set(mrCameraSettings.getVideoSize());
        this.mUserSettings.set(mrCameraSettings.getFps());
        this.mUserSettings.set(mrCameraSettings.getLook());
        this.mUserSettings.set(mrCameraSettings.getCaptureFps());
        this.mUserSettings.set(mrCameraSettings.getIso());
        this.mUserSettings.set(mrCameraSettings.getWbMode());
        this.mUserSettings.set(mrCameraSettings.getWhiteBalance());
        this.mUserSettings.set(mrCameraSettings.getShutterSpeed());
        this.mUserSettings.set(mrCameraSettings.getFocusRange());
        this.mUserSettings.set(mrCameraSettings.getMfHdrMode());
        this.mUserSettings.set(mrCameraSettings.getVideoStabilizer());
        this.mUserSettings.set(mrCameraSettings.getHistogram());
        this.mUserSettings.set(mrCameraSettings.getMeteredManual());
        this.mUserSettings.set(mrCameraSettings.getIris());
        this.mUserSettings.set(mrCameraSettings.getPeaking());
        this.mUserSettings.set(mrCameraSettings.getPeakingColor());
        this.mUserSettings.setInt(UserSettingKey.FOCUS_RANGE, mrCameraSettings.getFocusProgress().intValue());
        this.mUserSettings.setExtensionValue(UserSettingKey.WHITE_BALANCE, (WbExtensionData) ExtensionData.deserialize(mrCameraSettings.getWbExtensionData(), WbExtensionData.class));
    }

    private class ProjectLoadTask implements Runnable {
        private final String mProjectName;
        private final StartPickerActivityState mStartPickerActivityState;
        private final StorageType mStorageType;

        private ProjectLoadTask(String str, StorageType storageType, StartPickerActivityState startPickerActivityState) {
            this.mProjectName = str;
            this.mStorageType = storageType;
            this.mStartPickerActivityState = startPickerActivityState;
        }

        @Override // java.lang.Runnable
        public void run() {
            ProjectInfo projectInfoCreateProject;
            ProjectInfo projectInfoCreateProject2 = null;
            if (this.mProjectName != null) {
                Context applicationContext = CinemaProActivity.this.getApplicationContext();
                if (CinemaProject.isProjectInfoExists(applicationContext, this.mStorageType, this.mProjectName)) {
                    ProjectInfo projectInfoLoadProjectInfo = CinemaProject.loadProjectInfo(applicationContext, CinemaProActivity.this.getCurrentStorageType(), this.mProjectName);
                    if (projectInfoLoadProjectInfo != null) {
                        ProjectMigrationService.migrateProject(applicationContext, projectInfoLoadProjectInfo.getProjectName(), CinemaProActivity.this.getCurrentStorageType());
                    }
                    UserSettingValue[] settings = getSettings(projectInfoLoadProjectInfo);
                    if (!isValidSettings(settings, this.mStorageType)) {
                        adjustSettingValueIfNeeded();
                    } else {
                        updateUserSettings(settings, projectInfoLoadProjectInfo);
                        return;
                    }
                } else {
                    if (this.mStartPickerActivityState != StartPickerActivityState.NONE) {
                        projectInfoCreateProject = CinemaProject.createProject(this.mProjectName, this.mStorageType);
                        adjustSettingValueIfNeeded();
                    } else if (!((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_LAST_PROJECT_STARTED)).booleanValue()) {
                        projectInfoCreateProject = CinemaProject.createProject(this.mProjectName, this.mStorageType);
                    } else {
                        adjustSettingValueIfNeeded();
                    }
                    projectInfoCreateProject2 = projectInfoCreateProject;
                }
            } else if (CinemaProActivity.this.getLastProjectName() == null) {
                projectInfoCreateProject2 = CinemaProject.createProject(null, this.mStorageType);
            }
            CinemaProActivity.this.onProjectLoadCompleted(projectInfoCreateProject2, this.mStartPickerActivityState);
        }

        private UserSettingValue[] getSettings(ProjectInfo projectInfo) {
            if (projectInfo == null) {
                return null;
            }
            CapturingMode capturingMode = (CapturingMode) CinemaProActivity.this.getUserSettings().get(UserSettingKey.CAPTURING_MODE);
            Fps fpsValueOf = Fps.valueOf(capturingMode, projectInfo.fpsSetting);
            VideoCodec videoCodecValue = VideoCodec.value(projectInfo.videoCodecSetting);
            VideoHdr videoHdrValueOf = VideoHdr.valueOf(capturingMode, projectInfo.videoHdrSetting);
            VideoSize videoSizeValueOf = VideoSize.valueOf(capturingMode, projectInfo.videoSizeSetting);
            boolean z = CinemaProActivity.this.mLoadProjectName.equals(CinemaProActivity.this.getLastProjectName()) && CinemaProActivity.this.mLoadStorageType == CinemaProActivity.this.getLastStorageType();
            if (this.mStartPickerActivityState != StartPickerActivityState.NONE && !z) {
                return new UserSettingValue[]{fpsValueOf, fpsValueOf != null ? CaptureFps.getOptions(VideoSize.getOptions(capturingMode), fpsValueOf)[0] : null, videoCodecValue, videoHdrValueOf, videoSizeValueOf};
            }
            return new UserSettingValue[]{fpsValueOf, videoCodecValue, videoHdrValueOf, videoSizeValueOf};
        }

        private boolean isValidSettings(UserSettingValue[] userSettingValueArr, StorageType storageType) {
            if (userSettingValueArr == null) {
                return false;
            }
            VideoSize videoSize = null;
            Fps fps = null;
            for (UserSettingValue userSettingValue : userSettingValueArr) {
                if (userSettingValue == null) {
                    return false;
                }
                int i = C099020.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingValue.getKey().ordinal()];
                if (i == 1) {
                    videoSize = (VideoSize) userSettingValue;
                } else if (i == 2) {
                    fps = (Fps) userSettingValue;
                }
            }
            return (videoSize == null || fps == null || (RecordingProfile.isHighBitrateForSDcard(videoSize, fps) && storageType == StorageType.EXTERNAL_CARD)) ? false : true;
        }

        private void updateUserSettings(final UserSettingValue[] userSettingValueArr, final ProjectInfo projectInfo) {
            CinemaProActivity.this.runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.CinemaProActivity.ProjectLoadTask.1
                @Override // java.lang.Runnable
                public void run() {
                    if (CinemaProActivity.this.getUserSettings() == null) {
                        return;
                    }
                    for (UserSettingValue userSettingValue : userSettingValueArr) {
                        CinemaProActivity.this.getUserSettings().set(userSettingValue);
                    }
                    Lens fpsSupportedLens = FpsUtil.INSTANCE.getFpsSupportedLens((Lens) CinemaProActivity.this.mUserSettings.get(UserSettingKey.LENS), ((Fps) CinemaProActivity.this.mUserSettings.get(UserSettingKey.FPS)).getFpsIntValue());
                    if (fpsSupportedLens != null) {
                        CinemaProActivity.this.mUserSettings.set(fpsSupportedLens);
                        CinemaProActivity.this.mUserSettings.changeCapturingMode(fpsSupportedLens.getCapturingMode());
                    }
                    CinemaProActivity.this.onProjectLoadCompleted(projectInfo, ProjectLoadTask.this.mStartPickerActivityState);
                }
            });
        }

        private void adjustSettingValueIfNeeded() {
            VideoSize videoSize = (VideoSize) CinemaProActivity.this.getUserSettings().get(UserSettingKey.VIDEO_SIZE);
            Fps defaultValue = (Fps) CinemaProActivity.this.getUserSettings().get(UserSettingKey.FPS);
            if (RecordingProfile.isHighBitrateForSDcard(videoSize, defaultValue) && this.mStorageType == StorageType.EXTERNAL_CARD) {
                defaultValue = Fps.getDefaultValue();
                CinemaProActivity.this.mUserSettings.set(defaultValue);
            }
            CinemaProActivity.this.getUserSettings().set(CaptureFps.getOptions(VideoSize.getOptions((CapturingMode) CinemaProActivity.this.getUserSettings().get(UserSettingKey.CAPTURING_MODE)), defaultValue)[0]);
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.CinemaProActivity$20 */
    static /* synthetic */ class C099020 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode */
        static final /* synthetic */ int[] f188x8860e312;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId;

        static {
            int[] iArr = new int[UserSettingKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey = iArr;
            try {
                iArr[UserSettingKey.VIDEO_SIZE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FPS.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            int[] iArr2 = new int[KeyEventTranslator.TranslatedKeyCode.values().length];
            f188x8860e312 = iArr2;
            try {
                iArr2[KeyEventTranslator.TranslatedKeyCode.OFF.ordinal()] = 1;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f188x8860e312[KeyEventTranslator.TranslatedKeyCode.GRAB.ordinal()] = 2;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f188x8860e312[KeyEventTranslator.TranslatedKeyCode.RECORDING.ordinal()] = 3;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f188x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_DOWN.ordinal()] = 4;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f188x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_UP.ordinal()] = 5;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f188x8860e312[KeyEventTranslator.TranslatedKeyCode.ZOOM_DOWN.ordinal()] = 6;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f188x8860e312[KeyEventTranslator.TranslatedKeyCode.ZOOM_UP.ordinal()] = 7;
            } catch (NoSuchFieldError unused9) {
            }
            int[] iArr3 = new int[DialogId.values().length];
            $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId = iArr3;
            try {
                iArr3[DialogId.PROJECT_LOAD_FAILED.ordinal()] = 1;
            } catch (NoSuchFieldError unused10) {
            }
        }
    }

    private String[] getPermissionList() {
        return new String[]{"android.permission.CAMERA", "android.permission.RECORD_AUDIO", "android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};
    }
}
