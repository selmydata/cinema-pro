package com.sonymobile.cinemapro.controller;

import android.app.NotificationManager;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.service.notification.StatusBarNotification;
import com.sonyericsson.cameracommon.mediasaving.MediaSavingConstants;
import com.sonyericsson.cameracommon.mediasaving.MediaSavingResult;
import com.sonyericsson.cameracommon.mediasaving.StoreDataResult;
import com.sonyericsson.cameracommon.mediasaving.takenstatus.TakenStatusCommon;
import com.sonyericsson.cameracommon.mediasaving.takenstatus.TakenStatusVideo;
import com.sonyericsson.cameracommon.storage.RequestFactory;
import com.sonyericsson.cameracommon.storage.SavingRequest;
import com.sonyericsson.cameracommon.storage.SavingTaskManager;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonyericsson.cameracommon.utility.LayoutOrientationResolver;
import com.sonyericsson.cameracommon.utility.PositionConverter;
import com.sonyericsson.cameracommon.utility.RotationUtil;
import com.sonymobile.cameracommon.evf.Evf;
import com.sonymobile.cinemapro.AutoPowerOffTimer;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.CinemaProActivity;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;
import com.sonymobile.cinemapro.common.util.project.CinemaProject;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.AwbLock;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.FocusMode;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Histogram;
import com.sonymobile.cinemapro.configuration.parameters.Iris;
import com.sonymobile.cinemapro.configuration.parameters.Iso;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.Look;
import com.sonymobile.cinemapro.configuration.parameters.MeteredManual;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.Peaking;
import com.sonymobile.cinemapro.configuration.parameters.PeakingColor;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.VideoCodec;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.VideoStabilizer;
import com.sonymobile.cinemapro.configuration.parameters.WbExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WbMode;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.configuration.parameters.ZoomRatio;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;
import com.sonymobile.cinemapro.device.CaptureSavingRequestHolder;
import com.sonymobile.cinemapro.recorder.AudioDeviceManager;
import com.sonymobile.cinemapro.recorder.RecorderController;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.service.SavingService;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.util.MaxVideoSize;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.LayoutDependencyResolver;
import com.sonymobile.cinemapro.view.ViewBinder;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import com.sonymobile.cinemapro.view.messagedialog.UiComponentKind;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArraySet;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public class StateMachine {
    private static final int RESUME_TIMEOUT = 7000;
    private static final String TAG = "StateMachine";
    private static final int TERMINATE_WAIT_TIME = 4000;
    private static final String THREAD_NAME = "RequestStore";
    private static final boolean USE_PROGRESS_ON_PHOTO_THUMBNAIL = false;
    private static final boolean USE_PROGRESS_ON_VIDEO_THUMBNAIL = false;
    private final CinemaProActivity mActivity;
    private AutoPowerOffTimer mAutoPowerOffTimer;
    private CameraDeviceHandler mCameraDeviceHandler;
    private boolean mMarkInFlag;
    private final Runnable mNotifyResumeTimeoutTask;
    private PreviewState mPreviewState;
    private final ProjectInfo mProjectInfo;
    private final UserSettingApplicable mSettingController;
    private Storage mStorage;
    private final UserSettings mUserSettings;
    private ViewBinder mViewBinder;
    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private RequestFactory.VideoSavingRequestBuilder mLastVideoSavingRequest = null;
    private final ExecutorService mExecService = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), THREAD_NAME);
    private boolean mIsVideoRecording = false;
    private final List<RequestFactory.PhotoSavingRequestBuilder> mPhotoSavingRequestList = new ArrayList();
    private State mCurrentState = new StateNone();
    private GrabState mGrabState = GrabState.STATE_NORMAL;
    private StartRecordingTask mStartRecordingTask = null;
    private Optional<Long> mRecordDuration = null;
    private final List<Runnable> mPendingTaskListForStandby = new ArrayList();
    private boolean mIsSavingServiceRunning = false;
    private StorageStateAdapter mStorageStateListener = new StorageStateAdapter();
    private Storage.OnStoreCompletedListener mOnStoreCompletedListener = new Storage.OnStoreCompletedListener() { // from class: com.sonymobile.cinemapro.controller.StateMachine.1
        @Override // com.sonyericsson.cameracommon.storage.Storage.OnStoreCompletedListener
        public void onStoreCompleted(Uri uri, SavingRequest savingRequest, StorageType storageType) {
            ContentRecordSettingsItem contentRecordSettingsItemCreateContentRecordSettingsItem = createContentRecordSettingsItem();
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke uri:" + uri + ", request:" + savingRequest + ", savedStorage:" + storageType + ", isFlagged:" + StateMachine.this.mMarkInFlag + ", look:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getLook() + ", resolution:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getResolution() + ", projectFps:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getProjectFps() + ", fps:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getFps() + ", lens:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getLens() + ", stabilizer:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getStabilizer() + ", whiteBalance:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getWhiteBalance() + ", temperature:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getTemperature() + ", ab:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getAb() + ", gm:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getGm() + ", iso:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getIso() + ", shutterAngle:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getShutterAngle() + ", focusRange:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getFocus() + ", AudioLevel:" + contentRecordSettingsItemCreateContentRecordSettingsItem.getAudioLevel());
            }
            saveContentParams(savingRequest, StateMachine.this.mMarkInFlag, contentRecordSettingsItemCreateContentRecordSettingsItem);
            notifyResult(new StoreDataResult(MediaSavingResult.SUCCESS, uri, savingRequest));
            StateMachine.this.setMarkInFlag(false);
        }

        @Override // com.sonyericsson.cameracommon.storage.Storage.OnStoreCompletedListener
        public void onStoreFailed(Uri uri, SavingRequest savingRequest, int i) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke uri:" + uri + ", request:" + savingRequest + ", reason:" + i);
            }
            notifyResult(new StoreDataResult(MediaSavingResult.FAIL, uri, savingRequest));
            StateMachine.this.setMarkInFlag(false);
        }

        private void notifyResult(final StoreDataResult storeDataResult) {
            StateMachine.this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.1.1
                @Override // java.lang.Runnable
                public void run() {
                    StateMachine.this.sendEvent(TransitterEvent.EVENT_ON_STORE_COMPLETED, storeDataResult);
                }
            });
        }

        private ContentRecordSettingsItem createContentRecordSettingsItem() {
            String temperatureDisplayText;
            VideoSize videoSize = (VideoSize) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_SIZE);
            Fps fps = (Fps) StateMachine.this.mUserSettings.get(UserSettingKey.FPS);
            CaptureFps captureFps = (CaptureFps) StateMachine.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS);
            Look look = (Look) StateMachine.this.mUserSettings.get(UserSettingKey.LOOK);
            Lens lens = (Lens) StateMachine.this.mUserSettings.get(UserSettingKey.LENS);
            VideoStabilizer videoStabilizer = (VideoStabilizer) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_STABILIZER);
            WhiteBalance whiteBalance = (WhiteBalance) StateMachine.this.mUserSettings.get(UserSettingKey.WHITE_BALANCE);
            WbExtensionData wbExtensionData = (WbExtensionData) StateMachine.this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE);
            float[] abGmValue = wbExtensionData.getAbGmValue(whiteBalance.getValue());
            float temperature = wbExtensionData.getTemperature(whiteBalance.getValue());
            if (whiteBalance != WhiteBalance.AUTO && StateMachine.this.mUserSettings.get(UserSettingKey.WB_MODE) == WbMode.TEMPERATURE) {
                temperatureDisplayText = WhiteBalance.getTemperatureDisplayText(StateMachine.this.mActivity, StateMachine.this.getCurrentCameraId(), temperature, C1007R.string.cinema_rec_temperature_kelvin_txt);
            } else {
                temperatureDisplayText = "";
            }
            return new ContentRecordSettingsItem(videoSize.toString(), fps.toString(), captureFps.toString(), look.toString(), StateMachine.this.mActivity.getString(UserSettingResource.getMiddleStringResId(lens)), videoStabilizer.toString(), whiteBalance.toString(), temperatureDisplayText, abGmValue[0], abGmValue[1], ((Iso) StateMachine.this.mUserSettings.get(UserSettingKey.ISO)).getIsoValue(), ((ShutterSpeed) StateMachine.this.mUserSettings.get(UserSettingKey.SHUTTER_SPEED)).getShutterSpeedValue(), ((FocusRange) StateMachine.this.mUserSettings.get(UserSettingKey.FOCUS_RANGE)).toString(), AudioDeviceManager.getInstance().getAudioLevel().toString());
        }

        private void saveContentParams(SavingRequest savingRequest, boolean z, ContentRecordSettingsItem contentRecordSettingsItem) {
            if (StateMachine.this.mProjectInfo == null) {
                return;
            }
            ProjectDatabaseManager.getInstance().insert(StateMachine.this.mActivity, StateMachine.this.mProjectInfo.getProjectName(), createContentValue(savingRequest, z, contentRecordSettingsItem), StateMachine.this.getCurrentStorage());
        }

        private ContentValues createContentValue(SavingRequest savingRequest, boolean z, ContentRecordSettingsItem contentRecordSettingsItem) {
            String projectRelativePath = StateMachine.this.mProjectInfo.getProjectRelativePath();
            ContentValues contentValues = new ContentValues();
            contentValues.put("_data", Paths.get(projectRelativePath, new String[0]).relativize(Paths.get(savingRequest.getRelativeFilePath(), new String[0])).toString());
            contentValues.put(ProjectDataStore.ContentMetadata.FLAGGED, Boolean.valueOf(z));
            contentValues.put(ProjectDataStore.ContentMetadata.LOOK, contentRecordSettingsItem.getLook());
            contentValues.put(ProjectDataStore.ContentMetadata.RESOLUTION, contentRecordSettingsItem.getResolution());
            contentValues.put(ProjectDataStore.ContentMetadata.PROJECT_FPS, contentRecordSettingsItem.getProjectFps());
            contentValues.put(ProjectDataStore.ContentMetadata.FPS, contentRecordSettingsItem.getFps());
            contentValues.put(ProjectDataStore.ContentMetadata.LENS, contentRecordSettingsItem.getLens());
            contentValues.put(ProjectDataStore.ContentMetadata.STABILIZER, contentRecordSettingsItem.getStabilizer());
            contentValues.put(ProjectDataStore.ContentMetadata.WHITE_BALANCE, contentRecordSettingsItem.getWhiteBalance());
            contentValues.put(ProjectDataStore.ContentMetadata.TEMPERATURE, contentRecordSettingsItem.getTemperature());
            contentValues.put(ProjectDataStore.ContentMetadata.AB, Float.valueOf(contentRecordSettingsItem.getAb()));
            contentValues.put(ProjectDataStore.ContentMetadata.GM, Float.valueOf(contentRecordSettingsItem.getGm()));
            contentValues.put("iso", Integer.valueOf(contentRecordSettingsItem.getIso()));
            contentValues.put(ProjectDataStore.ContentMetadata.SHUTTER_ANGLE, Float.valueOf(contentRecordSettingsItem.getShutterAngle()));
            contentValues.put(ProjectDataStore.ContentMetadata.FOCUS, contentRecordSettingsItem.getFocus());
            contentValues.put(ProjectDataStore.ContentMetadata.AUDIO_LEVEL, contentRecordSettingsItem.getAudioLevel());
            return contentValues;
        }
    };
    private final Set<OnStateChangedListener> mOnStateChangedListenerSet = new CopyOnWriteArraySet();

    private enum GrabState {
        STATE_NORMAL,
        STATE_GRABBING
    }

    public interface OnStateChangedListener {
        void onStateChanged(CaptureState captureState, Object... objArr);
    }

    private enum PreviewState {
        PREPARE,
        READY
    }

    public enum StaticEvent {
        EVENT_ON_RECORDING_STARTED
    }

    public enum TransitterEvent {
        EVENT_INITIALIZE,
        EVENT_RESUME,
        EVENT_RESUME_TIMEOUT,
        EVENT_PAUSE,
        EVENT_FINALIZE,
        EVENT_ON_HEATED_OVER_WARNING,
        EVENT_ON_HEATED_OVER_WARNING_EXTRA,
        EVENT_ON_HEATED_OVER_COOLING_LOW,
        EVENT_ON_HEATED_OVER_COOLING_ULTRA_LOW,
        EVENT_ON_HEATED_OVER_CRITICAL,
        EVENT_ON_HEATED_OVER_NORMAL,
        EVENT_ON_REACH_BATTERY_LOW,
        EVENT_ON_REACH_BATTERY_LIMIT,
        EVENT_ON_BATTERY_LEVEL_CHANGED,
        EVENT_ON_EVF_PREPARED,
        EVENT_ON_EVF_PREPARATION_FAILED,
        EVENT_ON_EVF_FINALIZED,
        EVENT_ON_TAKE_PICTURE_DONE,
        EVENT_ON_VIDEO_RECORDING_DONE,
        EVENT_ON_SWITCH_CAMERA,
        EVENT_ON_STORE_REQUESTED,
        EVENT_ON_STORE_COMPLETED,
        EVENT_STORAGE_ERROR,
        EVENT_STORAGE_MOUNTED,
        EVENT_STORAGE_READY_STATE_CHANGED,
        EVENT_SET_TOUCHED_POSITION,
        EVENT_CLEAR_FOCUS,
        EVENT_ON_RECORDING_ERROR,
        EVENT_DIALOG_CLOSED,
        EVENT_ON_CAMERA_DEVICE_OPENED,
        EVENT_ON_CAMERA_DEVICE_CLOSED,
        EVENT_ON_CAMERA_ACTIVATED,
        EVENT_START_RECORDING,
        EVENT_STOP_RECORDING,
        EVENT_PROJECT_LOAD_TIMEOUT,
        EVENT_PREPARE_WB_CUSTOM,
        EVENT_START_WB_CUSTOM_TRIGGER,
        EVENT_STOP_WB_CUSTOM_TRIGGER,
        EVENT_START_MONITOR_POSEROTATION,
        EVENT_STOP_MONITOR_POSEROTATION,
        EVENT_START_MONITOR_HISTOGRAM,
        EVENT_STOP_MONITOR_HISTOGRAM,
        EVENT_START_MONITOR_ZOOM,
        EVENT_STOP_MONITOR_ZOOM
    }

    private boolean checkSaveDestinationCanBeChange(StorageType storageType) {
        return false;
    }

    private int getSensorOrientation() {
        return 2;
    }

    private class StorageStateAdapter implements Storage.StorageStateListener {
        private Map<StorageType, Storage.StorageState> mOldStorageState;

        @Override // com.sonyericsson.cameracommon.storage.Storage.StorageStateListener
        public void onStorageSizeChanged(StorageType storageType, long j) {
        }

        private StorageStateAdapter() {
            this.mOldStorageState = new ConcurrentHashMap();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void resume() {
            Iterator<StorageType> it = StorageUtil.getMountableStorageTypes().iterator();
            while (it.hasNext()) {
                this.mOldStorageState.put(it.next(), Storage.StorageState.AVAILABLE);
            }
        }

        @Override // com.sonyericsson.cameracommon.storage.Storage.StorageStateListener
        public synchronized void onStorageStateChanged(StorageType storageType, Storage.StorageState storageState, Storage.StorageReadyState storageReadyState) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke type:" + storageType + ", state:" + storageState + ", readyState:" + storageReadyState);
            }
            if (storageReadyState == Storage.StorageReadyState.ACCESSIBLE || storageReadyState == Storage.StorageReadyState.COMPLETED) {
                CinemaProApplication.getUiThreadHandler().post(new StorageStateChangeTask(storageType, storageState));
            }
        }

        private class StorageStateChangeTask implements Runnable {
            private final Storage.StorageState mStorageState;
            private final StorageType mStorageType;

            private StorageStateChangeTask(StorageType storageType, Storage.StorageState storageState) {
                this.mStorageType = storageType;
                this.mStorageState = storageState;
            }

            @Override // java.lang.Runnable
            public void run() {
                StorageType currentStorage = StateMachine.this.getCurrentStorage();
                Storage.StorageState currentState = StateMachine.this.mStorage.getCurrentState(currentStorage);
                Storage.StorageState storageState = (Storage.StorageState) StorageStateAdapter.this.mOldStorageState.get(currentStorage);
                if (this.mStorageType != currentStorage) {
                    return;
                }
                if (this.mStorageState.isWritable() || currentState.isWritable()) {
                    StateMachine stateMachine = StateMachine.this;
                    TransitterEvent transitterEvent = TransitterEvent.EVENT_STORAGE_MOUNTED;
                    Object[] objArr = new Object[2];
                    objArr[0] = this.mStorageType;
                    objArr[1] = Boolean.valueOf(storageState == Storage.StorageState.FULL);
                    stateMachine.sendEvent(transitterEvent, objArr);
                } else {
                    StateMachine.this.sendEvent(TransitterEvent.EVENT_STORAGE_ERROR, this.mStorageType, this.mStorageState);
                    if (storageState == Storage.StorageState.REMOVED && (currentState == Storage.StorageState.UNGRANTED || currentState == Storage.StorageState.FULL || currentState == Storage.StorageState.READ_ONLY)) {
                        StateMachine.this.sendEvent(TransitterEvent.EVENT_STORAGE_MOUNTED, this.mStorageType, false);
                    }
                }
                StorageStateAdapter.this.mOldStorageState.put(currentStorage, currentState);
            }
        }
    }

    public void setMarkInFlag(boolean z) {
        this.mMarkInFlag = z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isVideo() {
        return getCurrentCapturingMode().getType() == 2;
    }

    public void releaseContentsViewController() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke");
        }
    }

    public enum CaptureState {
        STATE_NONE(false),
        STATE_INITIALIZE(false),
        STATE_RESUME(false),
        STATE_AWAIT_CAMERA_CLOSE_TO_SWITCH(false),
        STATE_CAMERA_SWITCHING(false),
        STATE_PREPARE_FOR_RECORDING(true),
        STATE_VIDEO_RECORDING(true),
        STATE_VIDEO_STORE(true),
        STATE_VIDEO_STOPPING(true),
        STATE_PAUSE(false),
        STATE_WARNING(false),
        STATE_FINALIZE(false),
        STATE_VIDEO_RECORDING_PAUSING(true),
        STATE_VIDEO_READY(false),
        STATE_FATAL(false);

        private final boolean mIsRecordingState;

        CaptureState(boolean z) {
            this.mIsRecordingState = z;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean isRecording() {
            return this.mIsRecordingState;
        }
    }

    public UserSettings getUserSetting() {
        return this.mUserSettings;
    }

    public void addOnStateChangedListener(OnStateChangedListener onStateChangedListener) {
        this.mOnStateChangedListenerSet.add(onStateChangedListener);
    }

    public void removeOnStateChangedListener(OnStateChangedListener onStateChangedListener) {
        this.mOnStateChangedListenerSet.remove(onStateChangedListener);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public StateMachine(CinemaProActivity cinemaProActivity, Storage storage, ViewBinder viewBinder, AutoPowerOffTimer autoPowerOffTimer, ProjectInfo projectInfo, UserSettings userSettings) {
        SettingsController settingsController = new SettingsController();
        this.mSettingController = settingsController;
        this.mNotifyResumeTimeoutTask = new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.2
            @Override // java.lang.Runnable
            public void run() {
                if (CamLog.DEBUG) {
                    CamLog.m77d("invoke NotifyResumeTimeoutTask");
                }
                StateMachine.this.sendEvent(TransitterEvent.EVENT_RESUME_TIMEOUT, new Object[0]);
            }
        };
        this.mActivity = cinemaProActivity;
        this.mStorage = storage;
        this.mViewBinder = viewBinder;
        this.mAutoPowerOffTimer = autoPowerOffTimer;
        this.mProjectInfo = projectInfo;
        this.mUserSettings = userSettings;
        userSettings.register(settingsController);
    }

    public synchronized boolean isPreviewStateReady() {
        return this.mPreviewState == PreviewState.READY;
    }

    private class SettingsController implements UserSettingApplicable {
        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(WbMode wbMode) {
        }

        private SettingsController() {
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(CapturingMode capturingMode) {
            VideoSize videoSize = (VideoSize) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_SIZE);
            StateMachine.this.mCameraDeviceHandler.setCapturingMode(capturingMode);
            StateMachine.this.mCameraDeviceHandler.setFocalLength(CameraInfoUtil.getFocalLength(capturingMode));
            StateMachine.this.mCameraDeviceHandler.setVideoSize(videoSize);
            notifySettingChanged(capturingMode);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(FocusMode focusMode) {
            StateMachine.this.mCameraDeviceHandler.setFocusMode(focusMode);
            notifySettingChanged(focusMode);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(Iso iso) {
            StateMachine.this.mCameraDeviceHandler.setIso(iso, ((CaptureFps) StateMachine.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getFpsValue());
            notifySettingChanged(iso);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(VideoStabilizer videoStabilizer) {
            StateMachine.this.mCameraDeviceHandler.setVideoStabilizer(videoStabilizer);
            notifySettingChanged(videoStabilizer);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(MfHdrMode mfHdrMode) {
            StateMachine.this.mCameraDeviceHandler.setMfHdrMode(mfHdrMode);
            StateMachine.this.mCameraDeviceHandler.setVideoStabilizer((VideoStabilizer) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_STABILIZER));
            notifySettingChanged(mfHdrMode);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(VideoSize videoSize) {
            CapturingMode capturingMode = (CapturingMode) StateMachine.this.mUserSettings.get(UserSettingKey.CAPTURING_MODE);
            StateMachine.this.mCameraDeviceHandler.setPreviewSizeForVideo(CameraInfoUtil.getCameraId(capturingMode), videoSize);
            StateMachine.this.mCameraDeviceHandler.setVideoSize(videoSize);
            StateMachine.this.mCameraDeviceHandler.setMfHdrMode((MfHdrMode) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_MFHDR));
            StateMachine.this.mCameraDeviceHandler.setVideoStabilizer((VideoStabilizer) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_STABILIZER));
            notifySettingChanged(videoSize);
            StateMachine.this.requestResizeEvf(capturingMode, true);
            StateMachine.this.changePreviewState(PreviewState.PREPARE);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(VideoHdr videoHdr) {
            CapturingMode capturingMode = (CapturingMode) StateMachine.this.mUserSettings.get(UserSettingKey.CAPTURING_MODE);
            VideoSize videoSize = (VideoSize) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_SIZE);
            StateMachine.this.mCameraDeviceHandler.setVideoHdr(videoHdr);
            StateMachine.this.mCameraDeviceHandler.setVideoStabilizer((VideoStabilizer) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_STABILIZER));
            notifySettingChanged(videoHdr);
            StateMachine.this.mCameraDeviceHandler.setPreviewSizeForVideo(CameraInfoUtil.getCameraId(capturingMode), videoSize);
            StateMachine.this.requestResizeEvf(capturingMode, true);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(WhiteBalance whiteBalance) {
            WbExtensionData wbExtensionData = (WbExtensionData) StateMachine.this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE);
            if (whiteBalance.isWhiteBalanceCustom()) {
                StateMachine.this.mCameraDeviceHandler.setWhiteBalanceRatio(wbExtensionData.getCustomRatio(whiteBalance.getValue()));
                StateMachine.this.mCameraDeviceHandler.setCustomGm(wbExtensionData.getCustomGm(StateMachine.this.mUserSettings.get(UserSettingKey.WHITE_BALANCE).getValue()));
            }
            if (whiteBalance.isWhiteBalanceTemperature()) {
                StateMachine.this.mCameraDeviceHandler.setWhiteBalanceTemperature(wbExtensionData.getTemperature(whiteBalance.getValue()));
            }
            float[] abGmValue = wbExtensionData.getAbGmValue(StateMachine.this.mUserSettings.get(UserSettingKey.WHITE_BALANCE).getValue());
            StateMachine.this.mCameraDeviceHandler.setWhiteBalance(whiteBalance, abGmValue[0], abGmValue[1]);
            notifySettingChanged(whiteBalance);
            ResearchUtil.getInstance().setAdditionalSettingsValue(UserSettingKey.WHITE_BALANCE, whiteBalance, wbExtensionData);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(AwbLock awbLock) {
            StateMachine.this.mCameraDeviceHandler.setAwbLock(awbLock);
            if (StateMachine.this.mViewBinder != null) {
                StateMachine.this.mViewBinder.onAwbLockStateChanged();
            }
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void commit() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke");
            }
            if (StateMachine.this.isVideo()) {
                RecordingProfile recordingProfileCreateRecordingProfile = StateMachine.this.createRecordingProfile();
                StateMachine.this.mCameraDeviceHandler.updateRecordingProfile(recordingProfileCreateRecordingProfile);
                StateMachine.this.mViewBinder.onRecordingFileSizeChanged(recordingProfileCreateRecordingProfile.getMinFileSize());
            }
            StateMachine.this.mCameraDeviceHandler.commit();
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(VideoCodec videoCodec) {
            notifySettingChanged(videoCodec);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(FocusRange focusRange) {
            if (StateMachine.this.mUserSettings.get(UserSettingKey.FOCUS_MODE) != FocusMode.FIXED) {
                StateMachine.this.mCameraDeviceHandler.setFocusRange(focusRange, StateMachine.this.mUserSettings.getInt(UserSettingKey.FOCUS_RANGE));
                notifySettingChanged(focusRange);
            }
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(ShutterSpeed shutterSpeed) {
            StateMachine.this.mCameraDeviceHandler.setShutterSpeed(shutterSpeed, ((CaptureFps) StateMachine.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getFpsValue());
            notifySettingChanged(shutterSpeed);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(Fps fps) {
            notifySettingChanged(fps);
            AudioDeviceManager.getInstance().setEnabled(!(fps.getFpsIntValue() != ((CaptureFps) StateMachine.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue()));
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(CaptureFps captureFps) {
            StateMachine.this.mCameraDeviceHandler.setShutterSpeed((ShutterSpeed) StateMachine.this.mUserSettings.get(UserSettingKey.SHUTTER_SPEED), captureFps.getFpsValue());
            StateMachine.this.mCameraDeviceHandler.setIso((Iso) StateMachine.this.mUserSettings.get(UserSettingKey.ISO), captureFps.getFpsValue());
            StateMachine.this.mCameraDeviceHandler.setCaptureFps(captureFps);
            StateMachine.this.mCameraDeviceHandler.setMfHdrMode((MfHdrMode) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_MFHDR));
            StateMachine.this.mCameraDeviceHandler.setVideoStabilizer((VideoStabilizer) StateMachine.this.mUserSettings.get(UserSettingKey.VIDEO_STABILIZER));
            notifySettingChanged(captureFps);
            AudioDeviceManager.getInstance().setEnabled(!(((Fps) StateMachine.this.mUserSettings.get(UserSettingKey.FPS)).getFpsIntValue() != captureFps.getCaptureFpsIntValue()));
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(Lens lens) {
            notifySettingChanged(lens);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(Look look) {
            StateMachine.this.mCameraDeviceHandler.setLook(look);
            notifySettingChanged(look);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(MeteredManual meteredManual) {
            notifySettingChanged(meteredManual);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(Histogram histogram) {
            notifySettingChanged(histogram);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(Iris iris) {
            StateMachine.this.mCameraDeviceHandler.setIris(iris);
            notifySettingChanged(iris);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(ZoomRatio zoomRatio) {
            StateMachine.this.mCameraDeviceHandler.setZoomRatio(Float.valueOf(StateMachine.this.mUserSettings.getFloat(UserSettingKey.ZOOM_RATIO)));
            notifySettingChanged(zoomRatio);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(Peaking peaking) {
            StateMachine.this.mCameraDeviceHandler.setPeaking(peaking);
            notifySettingChanged(peaking);
        }

        @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingApplicable
        public void set(PeakingColor peakingColor) {
            StateMachine.this.mCameraDeviceHandler.setPeakingColor(peakingColor);
            notifySettingChanged(peakingColor);
        }

        private void notifySettingChanged(UserSettingValue userSettingValue) {
            synchronized (StateMachine.this) {
                if (StateMachine.this.mViewBinder != null && StateMachine.this.mCurrentState.getCaptureState() != CaptureState.STATE_CAMERA_SWITCHING) {
                    StateMachine.this.mViewBinder.onSettingChanged(userSettingValue);
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void requestResizeEvf(CapturingMode capturingMode, boolean z) {
        if ((this.mCurrentState.getCaptureState() == CaptureState.STATE_INITIALIZE || this.mCurrentState.getCaptureState() == CaptureState.STATE_PAUSE) && z) {
            return;
        }
        Rect previewRect = this.mCameraDeviceHandler.getPreviewRect(CameraInfoUtil.getCameraId(capturingMode), ((VideoSize) this.mUserSettings.get(capturingMode, UserSettingKey.VIDEO_SIZE)).getVideoRect());
        if (previewRect != null) {
            this.mViewBinder.requestResizeEvfScope(previewRect);
        }
    }

    public void setDependencies(CameraDeviceHandler cameraDeviceHandler) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke");
        }
        this.mCameraDeviceHandler = cameraDeviceHandler;
    }

    public void registerCameraDeviceCallback() {
        this.mCameraDeviceHandler.registerCallback(new CameraDeviceHandlerCallbackImpl(), this.mHandler);
    }

    public void unregisterCameraDeviceCallback() {
        this.mCameraDeviceHandler.unregisterCallback();
    }

    class State {
        protected CaptureState mCaptureState;

        public void entry() {
        }

        public void exit() {
        }

        public void handleClearFocus(Object... objArr) {
        }

        public void handleDialogClosed(Object... objArr) {
        }

        public void handleFinalize(Object... objArr) {
        }

        public void handleInitialize(Object... objArr) {
        }

        public void handleOnCameraActivated(Object... objArr) {
        }

        public void handleOnCameraDeviceClosed(Object... objArr) {
        }

        public void handleOnCameraDeviceOpened(Object... objArr) {
        }

        public void handleOnEvfPrepared(Object... objArr) {
        }

        public void handleOnHeatedOverCoolingLow(Object... objArr) {
        }

        public void handleOnHeatedOverCoolingUltraLow(Object... objArr) {
        }

        public void handleOnHeatedOverNormal(Object... objArr) {
        }

        public void handleOnHeatedOverWarning(Object... objArr) {
        }

        public void handleOnHeatedOverWarningExtra(Object... objArr) {
        }

        public void handleOnReachBatteryLevelChanged(Object... objArr) {
        }

        public void handleOnReachBatteryLow(Object... objArr) {
        }

        public void handleOnRecordingError(Object... objArr) {
        }

        public void handleOnRecordingStarted(Object... objArr) {
        }

        public void handleOnStorageReadyStateChanged(Object... objArr) {
        }

        public void handleOnStoreRequested(Object... objArr) {
        }

        public void handleOnVideoRecordingDone(Object... objArr) {
        }

        public void handlePause(Object... objArr) {
        }

        public void handleResumeTimeout(Object... objArr) {
        }

        public void handleSetTouchedPosition(Object... objArr) {
        }

        public void handleStartRecording(Object... objArr) {
        }

        public void handleStopRecording(Object... objArr) {
        }

        public void handleStorageMounted(Object... objArr) {
        }

        public void handleSwitchCamera(Object... objArr) {
        }

        private State() {
            this.mCaptureState = CaptureState.STATE_NONE;
        }

        public String toString() {
            CaptureState captureState = this.mCaptureState;
            if (captureState == null) {
                return CaptureState.STATE_NONE.toString();
            }
            return captureState.toString();
        }

        public CaptureState getCaptureState() {
            return this.mCaptureState;
        }

        public void handleResume(Object... objArr) {
            if (StateMachine.this.mCameraDeviceHandler.isCameraDisabled()) {
                StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_USE_OF_CAMERA_RESTRICTED, new Object[0]);
            }
        }

        public void handleOnHeatedOverCritical(Object... objArr) {
            boolean zBooleanValue = ((Boolean) objArr[0]).booleanValue();
            StateMachine stateMachine = StateMachine.this;
            stateMachine.changeTo(new StateFatal(false, zBooleanValue), new Object[0]);
            StateMachine.this.changePreviewState(PreviewState.PREPARE);
        }

        public void handleOnTakePictureDone(Object... objArr) {
            Bitmap bitmap = (Bitmap) objArr[0];
            CaptureSavingRequestHolder captureSavingRequestHolder = (CaptureSavingRequestHolder) objArr[1];
            StateMachine.this.mGrabState = GrabState.STATE_NORMAL;
            CameraAccessor.CaptureCallback captureCallback = captureSavingRequestHolder.getCaptureCallback();
            if (captureCallback != null) {
                if (bitmap == null) {
                    onCaptureFailed(captureCallback);
                    return;
                }
                onCaptureCompleted(captureCallback);
            }
            RequestFactory.PhotoSavingRequestBuilder photoSavingRequestBuilderCreatePhotoSavingRequest = StateMachine.this.createPhotoSavingRequest(bitmap, captureSavingRequestHolder);
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke id:" + photoSavingRequestBuilderCreatePhotoSavingRequest.getRequestId());
            }
            StateMachine.this.requestStorePicture(photoSavingRequestBuilderCreatePhotoSavingRequest);
        }

        private void onCaptureCompleted(final CameraAccessor.CaptureCallback captureCallback) {
            StateMachine.this.mActivity.runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.State.1
                @Override // java.lang.Runnable
                public void run() {
                    captureCallback.onCaptureCompleted();
                }
            });
        }

        private void onCaptureFailed(final CameraAccessor.CaptureCallback captureCallback) {
            StateMachine.this.mActivity.runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.State.2
                @Override // java.lang.Runnable
                public void run() {
                    captureCallback.onCaptureFailed();
                }
            });
        }

        public void handleOnStoreCompleted(Object... objArr) {
            if (StateMachine.this.mIsSavingServiceRunning) {
                StateMachine.this.stopSavingService();
            }
        }

        public void handleStorageError(Object... objArr) {
            StateMachine.this.mViewBinder.onStorageErrorDetected((StorageType) objArr[0], (Storage.StorageState) objArr[1], false);
        }

        public void handleOnReachBatteryLimit(Object... objArr) {
            StateMachine stateMachine = StateMachine.this;
            boolean z = false;
            stateMachine.changeTo(new StateFatal(z, z), objArr);
            StateMachine.this.changePreviewState(PreviewState.PREPARE);
        }

        public void handleOnEvfFinalized(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.stopPreview();
        }

        public void handleProjectLoadTimeout(Object... objArr) {
            StateMachine stateMachine = StateMachine.this;
            boolean z = false;
            stateMachine.changeTo(new StateFatal(z, z), new Object[0]);
        }

        public void handlePrepareWbCustom(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.setSpotAe(true);
        }

        public void handleStartWbCustomTrigger(Object... objArr) {
            StateMachine.this.mUserSettings.set(AwbLock.getDefaultValue());
            StateMachine.this.mCameraDeviceHandler.startWbCustomTrigger();
        }

        public void handleStopWbCustomTrigger(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.stopWbCustomTrigger();
            StateMachine.this.mCameraDeviceHandler.setSpotAe(false);
        }

        public void handleStartPoseRotationMonitoring(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.startPoseRotationMonitoring();
        }

        public void handleStopPoseRotationMonitoring(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.stopPoseRotationMonitoring();
        }

        public void handleStartHistogramMonitoring(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.startHistogramMonitoring();
        }

        public void handleStopHistogramMonitoring(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.stopHistogramMonitoring();
        }

        public void handleStartZoomMonitoring(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.startZoomMonitoring();
        }

        public void handleStopZoomMonitoring(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.stopZoomMonitoring();
        }
    }

    class StateNone extends State {
        private StateNone() {
            super();
            this.mCaptureState = CaptureState.STATE_NONE;
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleInitialize(Object... objArr) {
            StateMachine.this.changeTo(new StateInitialize(), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }
    }

    class StateInitialize extends State {
        private Evf mEvf;

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void entry() {
            StateMachine.this.mCameraDeviceHandler.preloadCamera(CameraInfoUtil.getCameraId(StateMachine.this.getCurrentCapturingMode()));
        }

        private StateInitialize() {
            super();
            this.mCaptureState = CaptureState.STATE_INITIALIZE;
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleResume(Object... objArr) {
            if (StateMachine.this.mCameraDeviceHandler.isCameraDisabled()) {
                StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_USE_OF_CAMERA_RESTRICTED, new Object[0]);
            } else {
                StateMachine.this.changeTo(new StateResume(this.mEvf), false, objArr);
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnEvfPrepared(Object... objArr) {
            this.mEvf = (Evf) objArr[0];
        }
    }

    class StateAwaitCameraCloseToSwitch extends State {
        private static final String TAG = "StateMachine.StateAwaitCameraCloseToSwitch";
        private final CapturingMode mCapturingMode;

        private StateAwaitCameraCloseToSwitch(CapturingMode capturingMode) {
            super();
            this.mCapturingMode = capturingMode;
            this.mCaptureState = CaptureState.STATE_AWAIT_CAMERA_CLOSE_TO_SWITCH;
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnCameraDeviceClosed(Object... objArr) {
            super.handleOnCameraDeviceClosed(objArr);
            StateMachine stateMachine = StateMachine.this;
            StateMachine.this.changeTo(new StateCameraSwitching(stateMachine.prepareCameraDeviceHandler(this.mCapturingMode, stateMachine.mUserSettings)), new Object[0]);
            StateMachine.this.requestResizeEvf(this.mCapturingMode, false);
            StateMachine.this.mViewBinder.requestCheckEvfPreparationRetrying();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }
    }

    class StateCameraSwitching extends State {
        private static final String TAG = "StateMachine.StateCameraSwitching";
        private boolean mIsCameraOpened;
        private boolean mIsEvfPrepared;
        private final CameraDeviceHandler.CameraSessionId mSessionId;

        private StateCameraSwitching(CameraDeviceHandler.CameraSessionId cameraSessionId) {
            super();
            this.mIsEvfPrepared = false;
            this.mIsCameraOpened = false;
            this.mCaptureState = CaptureState.STATE_CAMERA_SWITCHING;
            this.mSessionId = cameraSessionId;
            StateMachine.this.mHandler.removeCallbacks(StateMachine.this.mNotifyResumeTimeoutTask);
            StateMachine.this.mHandler.postDelayed(StateMachine.this.mNotifyResumeTimeoutTask, 7000L);
        }

        private void moveStateIfCaptureReady() {
            if (this.mIsCameraOpened && this.mIsEvfPrepared) {
                StateMachine.this.mViewBinder.onSwitchCameraFinished();
                StateMachine.this.startFastCapture();
                StateMachine.this.changeToVideoReadyIfPossible();
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnCameraActivated(Object... objArr) {
            if (((CameraDeviceHandler.CameraSessionId) objArr[0]) == this.mSessionId) {
                this.mIsCameraOpened = true;
                moveStateIfCaptureReady();
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnEvfPrepared(Object... objArr) {
            StateMachine.this.setEvfSurfaceToCameraDeviceHandler((Evf) objArr[0]);
            this.mIsEvfPrepared = true;
            moveStateIfCaptureReady();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleResumeTimeout(Object... objArr) {
            CamLog.m81i(TAG, "[CameraNotAvailable] resume timeout.");
            PlatformCapability.setDeviceError(true);
            StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_ANOTHER_APPLICATION, new Object[0]);
            StateMachine.this.changeTo(new StateWarning(), new Object[0]);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void exit() {
            super.exit();
            StateMachine.this.mHandler.removeCallbacks(StateMachine.this.mNotifyResumeTimeoutTask);
        }
    }

    class StateResume extends State {
        private boolean mIsCameraStarted;
        private boolean mIsCurrentStorageReady;
        private boolean mIsEvfPrepared;
        private boolean mIsResumeSequenceStarted;
        private CameraDeviceHandler.CameraSessionId mSessionId;
        private Storage.StorageReadyStateListener mStorageReadyStateListener;

        private StateResume(Evf evf) {
            super();
            this.mStorageReadyStateListener = new Storage.StorageReadyStateListener() { // from class: com.sonymobile.cinemapro.controller.StateMachine.StateResume.1
                @Override // com.sonyericsson.cameracommon.storage.Storage.StorageReadyStateListener
                public void onStorageReadyStateChanged(final StorageType storageType, final Storage.StorageReadyState storageReadyState) {
                    if (CamLog.DEBUG) {
                        CamLog.m77d("invoke type:" + storageType + ", state:" + storageReadyState + ", getCurrentStorage:" + StateMachine.this.getCurrentStorage());
                    }
                    if (storageReadyState != Storage.StorageReadyState.SUSPENDED) {
                        StateMachine.this.mStorage.addStorageStateListener(StateMachine.this.mStorageStateListener);
                    }
                    if (StateMachine.this.getCurrentStorage() == storageType) {
                        StateMachine.this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.StateResume.1.1
                            @Override // java.lang.Runnable
                            public void run() {
                                StateMachine.this.sendEvent(TransitterEvent.EVENT_STORAGE_READY_STATE_CHANGED, storageType, storageReadyState);
                            }
                        });
                    }
                }
            };
            PerfLog.STATE_RESUME.begin();
            this.mCaptureState = CaptureState.STATE_RESUME;
            this.mIsResumeSequenceStarted = false;
            this.mIsCameraStarted = false;
            this.mIsCurrentStorageReady = StateMachine.this.mStorage.isStorageReadable(StateMachine.this.getCurrentStorage());
            if (evf != null) {
                StateMachine.this.setEvfSurfaceToCameraDeviceHandler(evf);
                this.mIsEvfPrepared = true;
            } else {
                this.mIsEvfPrepared = false;
            }
            AudioDeviceManager.getInstance().init(!(((Fps) StateMachine.this.mUserSettings.get(UserSettingKey.FPS)).getFpsIntValue() != ((CaptureFps) StateMachine.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue()));
        }

        private void moveStateIfCaptureReady() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke isStorageReady:" + this.mIsCurrentStorageReady + ", isCameraStarted:" + this.mIsCameraStarted + ", isEvfPrepared:" + this.mIsEvfPrepared);
            }
            if (this.mIsCameraStarted && this.mIsEvfPrepared && this.mIsCurrentStorageReady) {
                StateMachine.this.mActivity.reportFullyDrawnOnce();
                StateMachine.this.startFastCapture();
                StateMachine.this.changeToVideoReadyIfPossible();
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void entry() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke StateResume");
            }
            super.entry();
            if (StateMachine.this.mIsSavingServiceRunning) {
                StateMachine.this.stopSavingService();
            }
            StateMachine.this.mStorageStateListener.resume();
            StateMachine.this.mLastVideoSavingRequest = null;
            this.mIsCurrentStorageReady = StateMachine.this.mStorage.isStorageReadable(StateMachine.this.getCurrentStorage());
            StateMachine.this.mStorage.addStorageReadyStateListener(this.mStorageReadyStateListener);
            if (FpsUtil.INSTANCE.isHighSpeedFps(((CaptureFps) StateMachine.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue())) {
                this.mSessionId = null;
            } else {
                StateMachine stateMachine = StateMachine.this;
                this.mSessionId = stateMachine.prepareCameraDeviceHandler(stateMachine.getCurrentCapturingMode(), StateMachine.this.mUserSettings);
            }
            if (StateMachine.this.mIsVideoRecording) {
                StateMachine.this.mAutoPowerOffTimer.disableAutoPowerOffTimer();
            } else {
                startResuming();
                moveStateIfCaptureReady();
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void exit() {
            super.exit();
            StateMachine.this.mStorage.removeStorageReadyStateListener(this.mStorageReadyStateListener);
            StateMachine.this.mHandler.removeCallbacks(StateMachine.this.mNotifyResumeTimeoutTask);
            PerfLog.STATE_RESUME.end();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnEvfPrepared(Object... objArr) {
            if (!this.mIsResumeSequenceStarted) {
                StateMachine.this.mViewBinder.requestCheckEvfPreparationRetrying();
                return;
            }
            PerfLog.RESIZE_EVF.end();
            if (!this.mIsEvfPrepared) {
                this.mIsEvfPrepared = true;
                if (this.mSessionId == null) {
                    StateMachine stateMachine = StateMachine.this;
                    stateMachine.prepareCameraDeviceHandler(stateMachine.getCurrentCapturingMode(), StateMachine.this.mUserSettings);
                }
            }
            StateMachine.this.setEvfSurfaceToCameraDeviceHandler((Evf) objArr[0]);
            moveStateIfCaptureReady();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnVideoRecordingDone(Object... objArr) {
            StateMachine.this.mAutoPowerOffTimer.enableAutoPowerOffTimer();
            startResuming();
            moveStateIfCaptureReady();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnCameraDeviceOpened(Object... objArr) {
            CameraDeviceHandler.CameraSessionId cameraSessionId = (CameraDeviceHandler.CameraSessionId) objArr[0];
            CameraDeviceHandler.CameraSessionId cameraSessionId2 = this.mSessionId;
            if (cameraSessionId == cameraSessionId2 || cameraSessionId2 == null) {
                if (cameraSessionId2 == null) {
                    this.mSessionId = cameraSessionId;
                }
                if (StateMachine.this.mActivity != null) {
                    StateMachine.this.mActivity.disablePreviewScreenshots();
                }
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnCameraDeviceClosed(Object... objArr) {
            if (this.mIsResumeSequenceStarted) {
                return;
            }
            startResuming();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnCameraActivated(Object... objArr) {
            this.mIsCameraStarted = true;
            moveStateIfCaptureReady();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleResumeTimeout(Object... objArr) {
            CamLog.m79e(StateMachine.TAG, "Camera application resume is timed-out.");
            CamLog.m79e(StateMachine.TAG, "  CameraDevice is ready:" + this.mIsCameraStarted);
            CamLog.m79e(StateMachine.TAG, "  Evf is ready:" + this.mIsEvfPrepared);
            CamLog.m79e(StateMachine.TAG, "  Storage is ready:" + this.mIsCurrentStorageReady);
            PlatformCapability.setDeviceError(true);
            StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_ANOTHER_APPLICATION, new Object[0]);
            StateMachine.this.changeTo(new StateWarning(), new Object[0]);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnStorageReadyStateChanged(Object... objArr) {
            boolean zIsStorageReadable = StateMachine.this.mStorage.isStorageReadable(StateMachine.this.getCurrentStorage());
            this.mIsCurrentStorageReady = zIsStorageReadable;
            if (zIsStorageReadable) {
                moveStateIfCaptureReady();
            }
        }

        private void startResuming() {
            AudioDeviceManager.getInstance().start();
            this.mIsResumeSequenceStarted = true;
            StateMachine.this.mViewBinder.showSurface();
            StateMachine stateMachine = StateMachine.this;
            stateMachine.requestResizeEvf(stateMachine.getCurrentCapturingMode(), false);
            PerfLog.RESIZE_EVF.begin();
            StateMachine.this.mHandler.postDelayed(StateMachine.this.mNotifyResumeTimeoutTask, 7000L);
        }
    }

    class StateVideoReady extends StateVideoBase {
        private static final String TAG = "StateMachine.StateVideoReady";
        private State mBeforeState;

        public StateVideoReady() {
            super();
            synchronized (StateMachine.this) {
                this.mBeforeState = StateMachine.this.mCurrentState;
            }
            this.mCaptureState = CaptureState.STATE_VIDEO_READY;
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void entry() {
            if (StateMachine.this.mActivity != null) {
                StateMachine.this.checkThermalWarning();
            }
            if (!StateMachine.this.mPendingTaskListForStandby.isEmpty()) {
                Iterator it = StateMachine.this.mPendingTaskListForStandby.iterator();
                while (it.hasNext()) {
                    StateMachine.this.mHandler.post((Runnable) it.next());
                }
                StateMachine.this.mPendingTaskListForStandby.clear();
            }
            if (PlatformCapability.hasDeviceError() || (this.mBeforeState instanceof StateCameraSwitching) || !CinemaProject.isClipReachedMax(StateMachine.this.mProjectInfo)) {
                return;
            }
            StateMachine.this.showMaxClipErrorDialog(false);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnEvfPrepared(Object... objArr) {
            StateMachine.this.setEvfSurfaceToCameraDeviceHandler((Evf) objArr[0]);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleStorageError(Object... objArr) {
            StorageType storageType = (StorageType) objArr[0];
            Storage.StorageState storageState = (Storage.StorageState) objArr[1];
            StateMachine.this.mViewBinder.onStorageErrorDetected(storageType, storageState, false);
            StateMachine.this.changeStateByStorageError(storageType, storageState);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleSwitchCamera(Object... objArr) {
            StateMachine.this.switchCamera();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleStartRecording(Object... objArr) {
            if (objArr != null && objArr.length > 0) {
                ProjectInfo projectInfo = (ProjectInfo) objArr[0];
                if (CinemaProject.isClipReachedMax(projectInfo)) {
                    StateMachine.this.showMaxClipErrorDialog(false);
                    return;
                } else {
                    requestStartRecording(projectInfo);
                    return;
                }
            }
            CamLog.m79e("Cannot start recording because project info is null.");
        }

        private void requestStartRecording(ProjectInfo projectInfo) {
            PerfLog.START_REC.begin();
            if (StateMachine.this.mStorage.canPushStoreRequest(projectInfo.getStorageType())) {
                StateMachine.this.mCameraDeviceHandler.playSound(StateMachine.this.getCurrentCapturingMode().getType());
                StateMachine.this.pauseAudioPlaybackForRecord();
                StateMachine.this.changeTo(new StatePrepareForRecording(), new Object[0]);
                StateMachine.this.mStartRecordingTask = StateMachine.this.new StartRecordingTask(projectInfo);
                StateMachine.this.mHandler.post(StateMachine.this.mStartRecordingTask);
                PerfLog.START_REC.end();
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverWarningExtra(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.enableFpsLimitation();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverCoolingLow(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.setLowPower();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverCoolingUltraLow(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.setUltraLowPower();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleSetTouchedPosition(Object... objArr) {
            Rect rect = (Rect) objArr[0];
            if (rect.isEmpty()) {
                return;
            }
            StateMachine.this.mCameraDeviceHandler.setFocusPositionAndCommit(rect);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleClearFocus(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.resetFocusModeAndCommit();
        }
    }

    class StatePrepareForRecording extends StateNone {
        private boolean mIsPrepareStopping;

        private StatePrepareForRecording() {
            super();
            this.mIsPrepareStopping = false;
            this.mCaptureState = CaptureState.STATE_PREPARE_FOR_RECORDING;
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleStopRecording(Object... objArr) {
            this.mIsPrepareStopping = true;
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.StateNone, com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnRecordingStarted(Object... objArr) {
            StateMachine.this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.StatePrepareForRecording.1
                @Override // java.lang.Runnable
                public void run() {
                    synchronized (StateMachine.this) {
                        if (StateMachine.this.mCurrentState.getCaptureState() == CaptureState.STATE_PAUSE) {
                            return;
                        }
                        StateMachine.this.transitionToRecordingState();
                        StateMachine.this.mViewBinder.onStartRecording();
                        if (StatePrepareForRecording.this.mIsPrepareStopping) {
                            StateMachine.this.sendEvent(TransitterEvent.EVENT_STOP_RECORDING, new Object[0]);
                            StatePrepareForRecording.this.mIsPrepareStopping = false;
                        }
                    }
                }
            });
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnRecordingError(Object... objArr) {
            StateMachine.this.doHandleRecordingError();
        }
    }

    class StateVideoBase extends State {
        StateVideoBase() {
            super();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnRecordingError(Object... objArr) {
            StateMachine.this.doHandleRecordingError();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverCritical(Object... objArr) {
            if (StateMachine.this.mIsVideoRecording) {
                StateMachine.this.doStopRecording(false);
            }
            super.handleOnHeatedOverCritical(objArr);
        }
    }

    class StateVideoStopping extends StateVideoBase {
        private static final String TAG = "StateMachine.StateVideoStopping";
        private final RecorderController.Result mResult;

        public StateVideoStopping(RecorderController.Result result) {
            super();
            this.mCaptureState = CaptureState.STATE_VIDEO_STOPPING;
            this.mResult = result;
        }

        public StateVideoStopping(StateMachine stateMachine) {
            this(RecorderController.Result.SUCCESS);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnVideoRecordingDone(Object... objArr) {
            StateMachine.this.changeTo(new StateVideoStore(this.mResult), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }
    }

    class StateVideoRecording extends StateVideoBase {
        private static final String TAG = "StateMachine.StateVideoRecording";

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleStartRecording(Object... objArr) {
        }

        protected boolean isPaused() {
            return false;
        }

        public StateVideoRecording() {
            super();
            this.mCaptureState = CaptureState.STATE_VIDEO_RECORDING;
            StateMachine.this.mIsVideoRecording = true;
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void entry() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke StateVideoRecording");
            }
            super.entry();
            StateMachine.this.checkThermalWarning();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnVideoRecordingDone(Object... objArr) {
            StateMachine.this.changeTo(new StateVideoStore(), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.doStopRecording(true);
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleStorageError(Object... objArr) {
            StorageType storageType = (StorageType) objArr[0];
            Storage.StorageState storageState = (Storage.StorageState) objArr[1];
            if (storageState == Storage.StorageState.CORRUPT) {
                CamLog.m85w("Storage corruption : state = " + StateMachine.this.mCurrentState);
                if (CamLog.DEBUG) {
                    throw new IllegalStateException();
                }
            }
            StateMachine.this.mViewBinder.onStorageErrorDetected(storageType, storageState, true);
            StateMachine.this.changeTo(new StateVideoStopping(StateMachine.this), new Object[0]);
            StateMachine.this.doStopRecording(false);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleStopRecording(Object... objArr) {
            StateMachine.this.changeTo(new StateVideoStopping(StateMachine.this), new Object[0]);
            StateMachine.this.doStopRecording(false);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverCoolingLow(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.setLowPower();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverCoolingUltraLow(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.setUltraLowPower();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnReachBatteryLimit(Object... objArr) {
            StateMachine.this.doStopRecording(false);
            StateMachine.this.changeTo(new StateFatal(true, false), objArr);
            StateMachine.this.changePreviewState(PreviewState.PREPARE);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.StateVideoBase, com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverCritical(Object... objArr) {
            super.handleOnHeatedOverCritical(objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleSetTouchedPosition(Object... objArr) {
            Rect rect = (Rect) objArr[0];
            if (rect.isEmpty()) {
                return;
            }
            StateMachine.this.mCameraDeviceHandler.setFocusPositionAndCommit(rect);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleClearFocus(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.resetFocusModeAndCommit();
        }
    }

    class StateVideoStore extends StateVideoBase {
        private final RecorderController.Result mResult;

        private StateVideoStore(RecorderController.Result result) {
            super();
            this.mCaptureState = CaptureState.STATE_VIDEO_STORE;
            this.mResult = result;
        }

        private StateVideoStore(StateMachine stateMachine) {
            this(RecorderController.Result.SUCCESS);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnStoreRequested(Object... objArr) {
            StateMachine.this.changeToVideoReadyIfPossible();
            int i = C10294.f261xf3b3cb61[this.mResult.ordinal()];
            if (i == 1) {
                StateMachine.this.mViewBinder.onMaxDurationReached();
            } else {
                if (i != 2) {
                    return;
                }
                StateMachine.this.mViewBinder.onMaxFileSizeReached();
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }
    }

    class StatePause extends State {
        private static final String TAG = "StateMachine.StatePause";

        private StatePause(boolean z) {
            super();
            this.mCaptureState = CaptureState.STATE_PAUSE;
            StateMachine.this.changePreviewState(PreviewState.PREPARE);
            if (!StateMachine.this.mPendingTaskListForStandby.isEmpty()) {
                StateMachine.this.mPendingTaskListForStandby.clear();
            }
            StateMachine.this.mCameraDeviceHandler.stopPreview();
            StateMachine.this.mStorage.removeStorageStateListener(StateMachine.this.mStorageStateListener);
            StateMachine.this.mUserSettings.set(AwbLock.getDefaultValue());
            StateMachine.this.mUserSettings.commit();
            StateMachine.this.removeStartRecordingTask();
            AudioDeviceManager.getInstance().stop();
            AudioDeviceManager.getInstance().deinit();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void entry() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke StatePause");
            }
            if (StateMachine.this.mIsVideoRecording) {
                StateMachine.this.startSavingService();
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleResume(Object... objArr) {
            if (StateMachine.this.mCameraDeviceHandler.isCameraDisabled()) {
                StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_USE_OF_CAMERA_RESTRICTED, new Object[0]);
            } else {
                StateMachine.this.changeTo(new StateResume(null), false);
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleFinalize(Object... objArr) {
            StateMachine.this.changeTo(new StateFinalize(), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleSwitchCamera(Object... objArr) {
            StateMachine.this.setCurrentCapturingMode(((Lens) StateMachine.this.getUserSetting().get(UserSettingKey.LENS)).getCapturingMode());
            StateMachine.this.getUserSetting().commit();
        }
    }

    class StateWarning extends State {
        private boolean mIsMountNotified;

        private StateWarning() {
            super();
            StateMachine.this.mIsVideoRecording = false;
            StateMachine.this.checkThermalWarning();
            this.mCaptureState = CaptureState.STATE_WARNING;
            this.mIsMountNotified = false;
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void entry() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke StateWarning");
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverCoolingLow(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.setLowPower();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverCoolingUltraLow(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.setUltraLowPower();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleResume(Object... objArr) {
            StateMachine.this.changeToVideoReadyIfPossible();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleStorageError(Object... objArr) {
            StorageType storageType = (StorageType) objArr[0];
            Storage.StorageState storageState = (Storage.StorageState) objArr[1];
            StateMachine.this.mViewBinder.onStorageErrorDetected(storageType, storageState, false);
            StateMachine.this.changeStateByStorageError(storageType, storageState);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleStorageMounted(Object... objArr) {
            if (this.mIsMountNotified) {
                return;
            }
            this.mIsMountNotified = true;
            StorageType storageType = (StorageType) objArr[0];
            boolean zBooleanValue = ((Boolean) objArr[1]).booleanValue();
            StateMachine.this.mViewBinder.onStorageMounted();
            if (zBooleanValue) {
                StateMachine.this.changeToVideoReadyIfPossible();
            } else if (StorageUtil.isStorageAccessGranted(StateMachine.this.mActivity, storageType)) {
                StateMachine.this.mActivity.onStorageMounted();
            } else {
                StateMachine.this.mActivity.startStorageAccessPermissionActivity(storageType);
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleSwitchCamera(Object... objArr) {
            StateMachine.this.switchCamera();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnHeatedOverWarningExtra(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.enableFpsLimitation();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleSetTouchedPosition(Object... objArr) {
            Rect rect = (Rect) objArr[0];
            if (rect.isEmpty()) {
                return;
            }
            StateMachine.this.mCameraDeviceHandler.setFocusPositionAndCommit(rect);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleClearFocus(Object... objArr) {
            StateMachine.this.mCameraDeviceHandler.resetFocusModeAndCommit();
        }
    }

    class StateFatal extends State {
        private static final String TAG = "StateMachine.StateFatal";
        private boolean mIsSaving;
        private boolean mLazyAbort;
        private LazyAbortTask mLazyAbortTask;
        private StoreDataResult mStoreDataResult;

        private StateFatal(boolean z, boolean z2) {
            super();
            this.mIsSaving = false;
            this.mLazyAbort = false;
            this.mStoreDataResult = null;
            this.mLazyAbortTask = null;
            this.mCaptureState = CaptureState.STATE_FATAL;
            this.mIsSaving = z;
            this.mLazyAbort = z2;
            if (!StateMachine.this.mPendingTaskListForStandby.isEmpty()) {
                StateMachine.this.mPendingTaskListForStandby.clear();
            }
            StateMachine.this.mCameraDeviceHandler.stopPreview();
            StateMachine.this.removeStartRecordingTask();
            if (!this.mLazyAbort || StateMachine.this.mViewBinder.isMessageDialogOpened()) {
                return;
            }
            doLazyAbort();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleOnStoreCompleted(Object... objArr) {
            super.handleOnStoreCompleted(objArr);
            this.mStoreDataResult = (StoreDataResult) objArr[0];
            if (StateMachine.this.mViewBinder.isMessageDialogOpened()) {
                return;
            }
            StateMachine.this.mActivity.terminateApplication();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleDialogClosed(Object... objArr) {
            if (objArr == null || objArr.length == 0 || objArr[0] != UiComponentKind.FATAL_ALERT_DIALOG) {
                return;
            }
            if (this.mLazyAbort) {
                doLazyAbort();
            } else {
                if (this.mIsSaving && this.mStoreDataResult == null) {
                    return;
                }
                StateMachine.this.mActivity.terminateApplication();
            }
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handleFinalize(Object... objArr) {
            StateMachine.this.changeTo(new StateFinalize(), objArr);
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void handlePause(Object... objArr) {
            StateMachine.this.changeTo(new StatePause(((Boolean) objArr[0]).booleanValue()), objArr);
            StateMachine.this.mActivity.terminateApplication();
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void exit() {
            if (this.mLazyAbortTask != null) {
                StateMachine.this.mHandler.removeCallbacks(this.mLazyAbortTask);
                this.mLazyAbortTask = null;
            }
        }

        private void doLazyAbort() {
            if (this.mLazyAbortTask != null) {
                StateMachine.this.mHandler.removeCallbacks(this.mLazyAbortTask);
            }
            this.mLazyAbortTask = new LazyAbortTask();
            StateMachine.this.mHandler.postDelayed(this.mLazyAbortTask, 4000L);
        }

        private class LazyAbortTask implements Runnable {
            private LazyAbortTask() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (CamLog.DEBUG) {
                    CamLog.m77d("invoke LazyAbortTask");
                }
                StateMachine.this.mActivity.terminateApplication();
            }
        }
    }

    class StateFinalize extends State {
        private StateFinalize() {
            super();
            this.mCaptureState = CaptureState.STATE_FINALIZE;
        }

        @Override // com.sonymobile.cinemapro.controller.StateMachine.State
        public void entry() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke StateFinalize");
            }
            StateMachine.this.storeSavingRequestList();
        }
    }

    public synchronized void sendEvent(TransitterEvent transitterEvent, Object... objArr) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke TransitterEvent:" + transitterEvent + ", current state:" + this.mCurrentState);
        }
        switch (C10294.f260x42acc8e6[transitterEvent.ordinal()]) {
            case 1:
                this.mCurrentState.handleInitialize(objArr);
                break;
            case 2:
                this.mCurrentState.handleResume(objArr);
                break;
            case 3:
                this.mCurrentState.handleResumeTimeout(objArr);
                break;
            case 4:
                this.mCurrentState.handlePause(objArr);
                break;
            case 5:
                this.mCurrentState.handleFinalize(objArr);
                break;
            case 6:
                this.mCurrentState.handleOnHeatedOverWarning(objArr);
                break;
            case 7:
                this.mCurrentState.handleOnHeatedOverWarningExtra(objArr);
                break;
            case 8:
                this.mCurrentState.handleOnHeatedOverCoolingLow(objArr);
                break;
            case 9:
                this.mCurrentState.handleOnHeatedOverCoolingUltraLow(objArr);
                break;
            case 10:
                this.mCurrentState.handleOnReachBatteryLimit(new Object[0]);
                break;
            case 11:
                this.mCurrentState.handleOnReachBatteryLow(new Object[0]);
                break;
            case 12:
                this.mCurrentState.handleOnReachBatteryLevelChanged(Integer.valueOf(((Integer) objArr[0]).intValue()));
                break;
            case 13:
                this.mCurrentState.handleOnHeatedOverCritical(objArr);
                break;
            case 14:
                this.mCurrentState.handleOnHeatedOverNormal(objArr);
                break;
            case 15:
                this.mCurrentState.handleOnEvfPrepared(objArr);
                break;
            case 16:
                this.mCurrentState.handleOnTakePictureDone(objArr);
                break;
            case 17:
                this.mCurrentState.handleOnVideoRecordingDone(objArr);
                break;
            case 18:
                this.mCurrentState.handleOnStoreRequested(objArr);
                break;
            case 19:
                this.mCurrentState.handleOnStoreCompleted(objArr);
                break;
            case 20:
                this.mCurrentState.handleClearFocus(objArr);
                break;
            case 21:
                this.mCurrentState.handleDialogClosed(objArr);
                break;
            case 22:
                this.mCurrentState.handleStorageError(objArr);
                break;
            case 23:
                this.mCurrentState.handleStorageMounted(objArr);
                break;
            case 24:
                this.mCurrentState.handleSetTouchedPosition(objArr);
                break;
            case 25:
                this.mCurrentState.handleOnRecordingError(objArr);
                break;
            case 26:
                this.mCurrentState.handleSwitchCamera(objArr);
                break;
            case 27:
                this.mCurrentState.handleOnCameraDeviceOpened(objArr);
                break;
            case 28:
                this.mCurrentState.handleOnCameraDeviceClosed(objArr);
                break;
            case 29:
                this.mCurrentState.handleOnCameraActivated(objArr);
                break;
            case 30:
                this.mCurrentState.handleStartRecording(objArr);
                break;
            case 31:
                this.mCurrentState.handleStopRecording(objArr);
                break;
            case 32:
                this.mCurrentState.handleOnStorageReadyStateChanged(objArr);
                break;
            case 33:
                this.mCurrentState.handleOnEvfFinalized(objArr);
                break;
            case 34:
                this.mCurrentState.handleProjectLoadTimeout(objArr);
                break;
            case 35:
                this.mCurrentState.handlePrepareWbCustom(objArr);
                break;
            case 36:
                this.mCurrentState.handleStartWbCustomTrigger(objArr);
                break;
            case 37:
                this.mCurrentState.handleStopWbCustomTrigger(objArr);
                break;
            case 38:
                this.mCurrentState.handleStartPoseRotationMonitoring(objArr);
                break;
            case 39:
                this.mCurrentState.handleStopPoseRotationMonitoring(objArr);
                break;
            case 40:
                this.mCurrentState.handleStartHistogramMonitoring(objArr);
                break;
            case 41:
                this.mCurrentState.handleStopHistogramMonitoring(objArr);
                break;
            case 42:
                this.mCurrentState.handleStartZoomMonitoring(objArr);
                break;
            case 43:
                this.mCurrentState.handleStopZoomMonitoring(objArr);
                break;
        }
    }

    public synchronized void sendStaticEvent(StaticEvent staticEvent, Object... objArr) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke StaticEvent:" + staticEvent + ", current state:" + this.mCurrentState);
        }
        if (C10294.f259xb7e9cce6[staticEvent.ordinal()] == 1) {
            this.mCurrentState.handleOnRecordingStarted(objArr);
        }
    }

    public void setFocusModeToDevice(FocusMode focusMode) {
        this.mCameraDeviceHandler.setFocusMode(focusMode);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void storeSavingRequestList() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke mPhotoSavingRequestList.size():" + this.mPhotoSavingRequestList.size());
        }
        if (this.mPhotoSavingRequestList.isEmpty()) {
            return;
        }
        for (RequestFactory.PhotoSavingRequestBuilder photoSavingRequestBuilder : this.mPhotoSavingRequestList) {
            if (CamLog.DEBUG) {
                CamLog.m77d("storePicture() requestId:" + photoSavingRequestBuilder.getRequestId());
            }
            SavingRequest savingRequestCreateSavingRequest = RequestFactory.createSavingRequest(photoSavingRequestBuilder);
            this.mStorage.requestStore(savingRequestCreateSavingRequest, savingRequestCreateSavingRequest.getStorageType(), this.mOnStoreCompletedListener);
        }
        this.mPhotoSavingRequestList.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void changeTo(State state, Object... objArr) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke current:" + this.mCurrentState.getClass().getSimpleName() + ", to:" + state.getClass().getSimpleName());
        }
        this.mCurrentState.exit();
        this.mCurrentState = state;
        Iterator<OnStateChangedListener> it = this.mOnStateChangedListenerSet.iterator();
        while (it.hasNext()) {
            it.next().onStateChanged(this.mCurrentState.getCaptureState(), objArr);
        }
        this.mCurrentState.entry();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startFastCapture() {
        Rect previewRect = getPreviewRect();
        Rect surfacePreviewRect = this.mActivity.getSurfacePreviewRect();
        if (surfacePreviewRect == null) {
            surfacePreviewRect = LayoutDependencyResolver.getSurfaceViewRect(this.mActivity, previewRect.width() / previewRect.height(), this.mActivity.getScreenAspect());
        }
        PositionConverter.getInstance().init(false, surfacePreviewRect, previewRect, PlatformCapability.getActiveArraySize(getCurrentCameraId()));
        PositionConverter.getInstance().setSurfaceSize(surfacePreviewRect.width(), surfacePreviewRect.height());
        PositionConverter.getInstance().setPreviewSize(previewRect.width(), previewRect.height());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void switchCamera() {
        Lens lens = (Lens) this.mUserSettings.get(UserSettingKey.LENS);
        if (getCurrentCapturingMode() == lens.getCapturingMode()) {
            this.mViewBinder.onSwitchCameraFinished();
            return;
        }
        if (CameraInfoUtil.getCameraId(getCurrentCapturingMode()) == CameraInfoUtil.getCameraId(lens.getCapturingMode())) {
            this.mUserSettings.resetTempParameters();
            this.mUserSettings.set(AwbLock.getDefaultValue());
            setCurrentCapturingMode(lens.getCapturingMode());
            this.mUserSettings.applyCapturingMode();
            this.mViewBinder.onSwitchCameraFinished();
            return;
        }
        switchCamera(lens.getCapturingMode());
    }

    private void switchCamera(CapturingMode capturingMode) {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke requestMode:" + capturingMode);
        }
        this.mCameraDeviceHandler.closeCamera();
        this.mViewBinder.showBlackScreen();
        changePreviewState(PreviewState.PREPARE);
        changeModeTo(capturingMode);
    }

    private void changeModeTo(CapturingMode capturingMode) {
        this.mUserSettings.resetTempParameters();
        this.mUserSettings.set(AwbLock.getDefaultValue());
        setCurrentCapturingMode(capturingMode);
        changeTo(new StateAwaitCameraCloseToSwitch(capturingMode), new Object[0]);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public CameraDeviceHandler.CameraSessionId prepareCameraDeviceHandler(CapturingMode capturingMode, UserSettings userSettings) {
        if (CamLog.DEBUG) {
            CamLog.m77d("prepareCameraDeviceHandler() capturing-mode:" + capturingMode.name());
        }
        if (!this.mCameraDeviceHandler.prepareCamera(CameraInfoUtil.getCameraId(capturingMode))) {
            CamLog.m79e("Failed to prepare camera.");
            return null;
        }
        userSettings.applyCapturingMode();
        CameraDeviceHandler.CameraSessionId cameraSessionIdOpenCamera = this.mCameraDeviceHandler.openCamera();
        this.mCameraDeviceHandler.setOnPreviewStartedListener(new OnPreviewStartedListenerImpl(cameraSessionIdOpenCamera));
        return cameraSessionIdOpenCamera;
    }

    private class OnPreviewStartedListenerImpl implements CameraDeviceHandler.OnPreviewStartedListener {
        private final CameraDeviceHandler.CameraSessionId mCameraSessionId;

        public OnPreviewStartedListenerImpl(CameraDeviceHandler.CameraSessionId cameraSessionId) {
            this.mCameraSessionId = cameraSessionId;
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.OnPreviewStartedListener
        public void onPreviewStarted(CameraDeviceHandler.CameraSessionId cameraSessionId) {
            if (this.mCameraSessionId == cameraSessionId) {
                StateMachine.this.mActivity.reportFullyDrawnOnce();
            }
        }
    }

    public void requestCapture(Context context, ProjectInfo projectInfo, CameraAccessor.CaptureCallback captureCallback) {
        if (CinemaProject.isClipReachedMax(projectInfo)) {
            captureCallback.onCaptureFailed();
            return;
        }
        this.mGrabState = GrabState.STATE_GRABBING;
        CaptureSavingRequestHolder captureSavingRequestHolderCreateSavingRequestHolder = createSavingRequestHolder(context, projectInfo, captureCallback);
        if (captureSavingRequestHolderCreateSavingRequestHolder != null) {
            this.mCameraDeviceHandler.requestCapture(getSensorOrientation(), captureSavingRequestHolderCreateSavingRequestHolder);
            if (CinemaProject.createProjectDir(this.mActivity.getApplicationContext(), projectInfo)) {
                projectInfo.setHasScreenGrab(true);
                if (CinemaProject.writeProjectParams(this.mActivity.getApplicationContext(), projectInfo)) {
                    return;
                }
                CamLog.m85w("Failed to write project params into project file.");
                return;
            }
            return;
        }
        this.mGrabState = GrabState.STATE_NORMAL;
        captureCallback.onCaptureFailed();
    }

    public synchronized CameraAccessor.CaptureAvailableState checkGrabAvailable() {
        if (this.mGrabState == GrabState.STATE_GRABBING) {
            return CameraAccessor.CaptureAvailableState.UNAVAILABLE_CAPTURING;
        }
        StorageType currentStorage = getCurrentStorage();
        Storage.StorageState currentState = this.mStorage.getCurrentState(currentStorage);
        if (Peaking.ON.equals(this.mUserSettings.get(UserSettingKey.PEAKING))) {
            return CameraAccessor.CaptureAvailableState.UNAVAILABLE_PEAKING_ON;
        }
        if (!this.mStorage.canPushStoreRequest(this.mProjectInfo.getStorageType())) {
            return getCaptureAvailableStorageState(currentStorage, currentState);
        }
        if (CinemaProject.isClipReachedMax(this.mProjectInfo)) {
            return CameraAccessor.CaptureAvailableState.UNAVAILABLE_CLIP_MAX_GRAB;
        }
        if (this.mPreviewState == PreviewState.READY && isStorageWritable(this.mProjectInfo.getStorageType()) && this.mCameraDeviceHandler.getCameraInfo() != null) {
            return CameraAccessor.CaptureAvailableState.AVAILABLE;
        }
        return CameraAccessor.CaptureAvailableState.UNAVAILABLE_CAPTURE_PREPARING;
    }

    public CameraAccessor.CaptureAvailableState checkRecordingAvailable() {
        if (isRecording()) {
            return CameraAccessor.CaptureAvailableState.UNAVAILABLE_CAPTURING;
        }
        StorageType currentStorage = getCurrentStorage();
        Storage.StorageState currentState = this.mStorage.getCurrentState(currentStorage);
        if (!this.mStorage.canPushStoreRequest(this.mProjectInfo.getStorageType())) {
            return getCaptureAvailableStorageState(currentStorage, currentState);
        }
        if (CinemaProject.isClipReachedMax(this.mProjectInfo)) {
            return CameraAccessor.CaptureAvailableState.UNAVAILABLE_CLIP_MAX_RECORD;
        }
        synchronized (this) {
            if (this.mCurrentState.getCaptureState() == CaptureState.STATE_VIDEO_READY) {
                return CameraAccessor.CaptureAvailableState.AVAILABLE;
            }
            return CameraAccessor.CaptureAvailableState.UNAVAILABLE_CAPTURE_PREPARING;
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.controller.StateMachine$4 */
    static /* synthetic */ class C10294 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$cameracommon$storage$Storage$StorageState */
        static final /* synthetic */ int[] f258x98bd92e8;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$StaticEvent */
        static final /* synthetic */ int[] f259xb7e9cce6;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$controller$StateMachine$TransitterEvent */
        static final /* synthetic */ int[] f260x42acc8e6;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$recorder$RecorderController$Result */
        static final /* synthetic */ int[] f261xf3b3cb61;

        static {
            int[] iArr = new int[Storage.StorageState.values().length];
            f258x98bd92e8 = iArr;
            try {
                iArr[Storage.StorageState.FULL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f258x98bd92e8[Storage.StorageState.REMOVED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f258x98bd92e8[Storage.StorageState.UNGRANTED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            int[] iArr2 = new int[StaticEvent.values().length];
            f259xb7e9cce6 = iArr2;
            try {
                iArr2[StaticEvent.EVENT_ON_RECORDING_STARTED.ordinal()] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            int[] iArr3 = new int[TransitterEvent.values().length];
            f260x42acc8e6 = iArr3;
            try {
                iArr3[TransitterEvent.EVENT_INITIALIZE.ordinal()] = 1;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_RESUME.ordinal()] = 2;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_RESUME_TIMEOUT.ordinal()] = 3;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_PAUSE.ordinal()] = 4;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_FINALIZE.ordinal()] = 5;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_HEATED_OVER_WARNING.ordinal()] = 6;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_HEATED_OVER_WARNING_EXTRA.ordinal()] = 7;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_HEATED_OVER_COOLING_LOW.ordinal()] = 8;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_HEATED_OVER_COOLING_ULTRA_LOW.ordinal()] = 9;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_REACH_BATTERY_LIMIT.ordinal()] = 10;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_REACH_BATTERY_LOW.ordinal()] = 11;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_BATTERY_LEVEL_CHANGED.ordinal()] = 12;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_HEATED_OVER_CRITICAL.ordinal()] = 13;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_HEATED_OVER_NORMAL.ordinal()] = 14;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_EVF_PREPARED.ordinal()] = 15;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_TAKE_PICTURE_DONE.ordinal()] = 16;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_VIDEO_RECORDING_DONE.ordinal()] = 17;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_STORE_REQUESTED.ordinal()] = 18;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_STORE_COMPLETED.ordinal()] = 19;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_CLEAR_FOCUS.ordinal()] = 20;
            } catch (NoSuchFieldError unused24) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_DIALOG_CLOSED.ordinal()] = 21;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_STORAGE_ERROR.ordinal()] = 22;
            } catch (NoSuchFieldError unused26) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_STORAGE_MOUNTED.ordinal()] = 23;
            } catch (NoSuchFieldError unused27) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_SET_TOUCHED_POSITION.ordinal()] = 24;
            } catch (NoSuchFieldError unused28) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_RECORDING_ERROR.ordinal()] = 25;
            } catch (NoSuchFieldError unused29) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_SWITCH_CAMERA.ordinal()] = 26;
            } catch (NoSuchFieldError unused30) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_CAMERA_DEVICE_OPENED.ordinal()] = 27;
            } catch (NoSuchFieldError unused31) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_CAMERA_DEVICE_CLOSED.ordinal()] = 28;
            } catch (NoSuchFieldError unused32) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_CAMERA_ACTIVATED.ordinal()] = 29;
            } catch (NoSuchFieldError unused33) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_START_RECORDING.ordinal()] = 30;
            } catch (NoSuchFieldError unused34) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_STOP_RECORDING.ordinal()] = 31;
            } catch (NoSuchFieldError unused35) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_STORAGE_READY_STATE_CHANGED.ordinal()] = 32;
            } catch (NoSuchFieldError unused36) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_ON_EVF_FINALIZED.ordinal()] = 33;
            } catch (NoSuchFieldError unused37) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_PROJECT_LOAD_TIMEOUT.ordinal()] = 34;
            } catch (NoSuchFieldError unused38) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_PREPARE_WB_CUSTOM.ordinal()] = 35;
            } catch (NoSuchFieldError unused39) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_START_WB_CUSTOM_TRIGGER.ordinal()] = 36;
            } catch (NoSuchFieldError unused40) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_STOP_WB_CUSTOM_TRIGGER.ordinal()] = 37;
            } catch (NoSuchFieldError unused41) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_START_MONITOR_POSEROTATION.ordinal()] = 38;
            } catch (NoSuchFieldError unused42) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_STOP_MONITOR_POSEROTATION.ordinal()] = 39;
            } catch (NoSuchFieldError unused43) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_START_MONITOR_HISTOGRAM.ordinal()] = 40;
            } catch (NoSuchFieldError unused44) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_STOP_MONITOR_HISTOGRAM.ordinal()] = 41;
            } catch (NoSuchFieldError unused45) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_START_MONITOR_ZOOM.ordinal()] = 42;
            } catch (NoSuchFieldError unused46) {
            }
            try {
                f260x42acc8e6[TransitterEvent.EVENT_STOP_MONITOR_ZOOM.ordinal()] = 43;
            } catch (NoSuchFieldError unused47) {
            }
            int[] iArr4 = new int[RecorderController.Result.values().length];
            f261xf3b3cb61 = iArr4;
            try {
                iArr4[RecorderController.Result.MAX_DURATION_REACHED.ordinal()] = 1;
            } catch (NoSuchFieldError unused48) {
            }
            try {
                f261xf3b3cb61[RecorderController.Result.MAX_FILESIZE_REACHED.ordinal()] = 2;
            } catch (NoSuchFieldError unused49) {
            }
            try {
                f261xf3b3cb61[RecorderController.Result.SUCCESS.ordinal()] = 3;
            } catch (NoSuchFieldError unused50) {
            }
            try {
                f261xf3b3cb61[RecorderController.Result.FAIL.ordinal()] = 4;
            } catch (NoSuchFieldError unused51) {
            }
        }
    }

    private CameraAccessor.CaptureAvailableState getCaptureAvailableStorageState(StorageType storageType, Storage.StorageState storageState) {
        int i = C10294.f258x98bd92e8[storageState.ordinal()];
        if (i == 1) {
            if (storageType == StorageType.INTERNAL) {
                return CameraAccessor.CaptureAvailableState.UNAVAILABLE_INTERNAL_STORAGE_FULL;
            }
            return CameraAccessor.CaptureAvailableState.UNAVAILABLE_SD_STORAGE_FULL;
        }
        if (i == 2 || i == 3) {
            if (storageType == StorageType.INTERNAL) {
                return CameraAccessor.CaptureAvailableState.UNAVAILABLE_INTERNAL_STORAGE_REMOVED;
            }
            return CameraAccessor.CaptureAvailableState.UNAVAILABLE_SD_STORAGE_REMOVED;
        }
        return CameraAccessor.CaptureAvailableState.UNAVAILABLE_UNKNOWN;
    }

    public synchronized boolean canStopRecording() {
        return this.mCurrentState.getCaptureState() == CaptureState.STATE_VIDEO_RECORDING;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doStartRecording(ProjectInfo projectInfo) {
        RecordingProfile recordingProfileCreateRecordingProfile = createRecordingProfile();
        RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilderCreateVideoSavingRequest = createVideoSavingRequest(recordingProfileCreateRecordingProfile, projectInfo);
        this.mLastVideoSavingRequest = videoSavingRequestBuilderCreateVideoSavingRequest;
        if (videoSavingRequestBuilderCreateVideoSavingRequest != null) {
            CountDownLatch countDownLatchRequestStopLatch = AudioDeviceManager.getInstance().requestStopLatch();
            AudioDeviceManager.getInstance().stop();
            try {
                countDownLatchRequestStopLatch.await();
            } catch (InterruptedException unused) {
                CamLog.m79e("Failed to await by InterruptedException.");
            }
            try {
                Storage.StorageWriteNotifier storageWriteNotifierCreateNotifier = this.mStorage.createNotifier(projectInfo.getStorageType(), 10);
                this.mCameraDeviceHandler.setOrientation(this.mLastVideoSavingRequest.mCommonStatus.orientation);
                if (CinemaProject.createProjectDir(this.mActivity.getApplicationContext(), projectInfo)) {
                    projectInfo.setLastClipId(projectInfo.getLastClipId() + 1);
                    if (!CinemaProject.writeProjectParams(this.mActivity.getApplicationContext(), projectInfo)) {
                        CamLog.m85w("Failed to write project params into project file.");
                    }
                }
                this.mCameraDeviceHandler.prepareRecording(this.mLastVideoSavingRequest, recordingProfileCreateRecordingProfile, storageWriteNotifierCreateNotifier);
                this.mCameraDeviceHandler.requestStartRecording();
                updateDateTaken(this.mLastVideoSavingRequest);
                return;
            } catch (RuntimeException e) {
                CamLog.m84w("Prepare recording failed.", e);
                if (!PlatformCapability.isNagaraBoard() && !PlatformCapability.isSagamiBoard() && getCurrentStorage() == StorageType.EXTERNAL_CARD) {
                    this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_SD_CARD, new Object[0]);
                    return;
                } else {
                    this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_ANOTHER_APPLICATION, new Object[0]);
                    return;
                }
            }
        }
        changeToVideoReadyIfPossible();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void transitionToRecordingState() {
        if (this.mActivity != null) {
            changeTo(new StateVideoRecording(), new Object[0]);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeStartRecordingTask() {
        this.mHandler.removeCallbacks(this.mStartRecordingTask);
    }

    private class StartRecordingTask implements Runnable {
        private final ProjectInfo mProjectInfo;

        public StartRecordingTask(ProjectInfo projectInfo) {
            this.mProjectInfo = projectInfo;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke StartRecordingTask");
            }
            StateMachine.this.doStartRecording(this.mProjectInfo);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateRecordingProgress(long j) {
        this.mAutoPowerOffTimer.restartAutoPowerOffTimer();
        ViewBinder viewBinder = this.mViewBinder;
        if (viewBinder == null) {
            return;
        }
        viewBinder.onRecordingProgressChanged(j);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Event.StopOperation getCurrentRecordingStopOperation() {
        if (this.mActivity.isAlreadyHighTemperature()) {
            return Event.StopOperation.THERMAL_STOP;
        }
        return Event.StopOperation.USER_STOP;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doStopRecording(boolean z) {
        PerfLog.STOP_REC.begin();
        this.mRecordDuration = this.mCameraDeviceHandler.stopRecording(z);
        PerfLog.STOP_REC.end();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doHandleRecordingError() {
        if (!PlatformCapability.isNagaraBoard() && !PlatformCapability.isSagamiBoard() && getCurrentStorage() == StorageType.EXTERNAL_CARD) {
            this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_SD_CARD, new Object[0]);
        } else {
            this.mViewBinder.showMessageDialog(DialogId.ERROR_UNKNOWN, new Object[0]);
        }
        this.mViewBinder.onRecordingFailed();
        changeTo(new StateWarning(), new Object[0]);
    }

    private int getOrientation() {
        int sensorOrientationDegree = this.mActivity.getSensorOrientationDegree();
        int cameraOrientation = PlatformCapability.getCameraOrientation(getCurrentCameraId());
        int normalizedRotation = RotationUtil.getNormalizedRotation(sensorOrientationDegree);
        int i = (cameraOrientation + normalizedRotation) % 360;
        if (CamLog.DEBUG) {
            CamLog.m77d("ORIENTATION:degree            :" + sensorOrientationDegree);
            CamLog.m77d("ORIENTATION:cameraOrientation :" + cameraOrientation);
            CamLog.m77d("ORIENTATION:sensorOrientation :" + normalizedRotation);
            CamLog.m77d("ORIENTATION:returnOrientation :" + i);
        }
        return i;
    }

    private TakenStatusCommon createTakenStatusCommon(SavingTaskManager.SavedFileType savedFileType, Rect rect, String str, String str2, StorageType storageType, String str3) {
        int orientation = getOrientation();
        if (orientation == -1) {
            CamLog.m77d("Orientation is unexpected value.");
            return null;
        }
        return new TakenStatusCommon(System.currentTimeMillis(), orientation, null, rect.width(), rect.height(), str, str2, savedFileType, storageType, str3, "", true);
    }

    private CaptureSavingRequestHolder createSavingRequestHolder(Context context, ProjectInfo projectInfo, CameraAccessor.CaptureCallback captureCallback) {
        TakenStatusCommon takenStatusCommonCreateTakenStatusCommon = createTakenStatusCommon(SavingTaskManager.SavedFileType.PHOTO, getPreviewRect(), MediaSavingConstants.MEDIA_TYPE_JPEG_MIME, ".JPG", projectInfo.getStorageType(), CinemaProject.getNewCinemaScreenGrabName(context, projectInfo));
        if (takenStatusCommonCreateTakenStatusCommon != null) {
            return new CaptureSavingRequestHolder(takenStatusCommonCreateTakenStatusCommon, captureCallback);
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public RequestFactory.PhotoSavingRequestBuilder createPhotoSavingRequest(Bitmap bitmap, CaptureSavingRequestHolder captureSavingRequestHolder) {
        RequestFactory.PhotoSavingRequestBuilder photoSavingRequestBuilder = new RequestFactory.PhotoSavingRequestBuilder(captureSavingRequestHolder.getTakenStatusCommon());
        photoSavingRequestBuilder.addCallback(this.mOnStoreCompletedListener);
        photoSavingRequestBuilder.setImageData(bitmap);
        return photoSavingRequestBuilder;
    }

    private RequestFactory.VideoSavingRequestBuilder createVideoSavingRequest(RecordingProfile recordingProfile, ProjectInfo projectInfo) {
        VideoSize videoSize = (VideoSize) this.mUserSettings.get(UserSettingKey.VIDEO_SIZE);
        String newCinemaClipFileName = CinemaProject.getNewCinemaClipFileName(CinemaProApplication.getContext(), projectInfo);
        MaxVideoSize maxVideoSize = this.mUserSettings.getMaxVideoSize(this.mStorage, projectInfo.getStorageType());
        long maxFileSize = maxVideoSize.getMaxFileSize();
        long maxDuration = maxVideoSize.getMaxDuration();
        TakenStatusCommon takenStatusCommonCreateTakenStatusCommon = createTakenStatusCommon(SavingTaskManager.SavedFileType.VIDEO, videoSize.getVideoRect(), recordingProfile.getMime(), recordingProfile.getExtension(), projectInfo.getStorageType(), newCinemaClipFileName);
        if (takenStatusCommonCreateTakenStatusCommon == null) {
            return null;
        }
        RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder = new RequestFactory.VideoSavingRequestBuilder(takenStatusCommonCreateTakenStatusCommon, new TakenStatusVideo(maxDuration, maxFileSize));
        videoSavingRequestBuilder.addCallback(this.mOnStoreCompletedListener);
        return videoSavingRequestBuilder;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateDateTaken(RequestFactory.RequestBuilder requestBuilder) {
        requestBuilder.setDateTaken(System.currentTimeMillis());
    }

    public void onVideoRecordingDone() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke");
        }
        this.mIsVideoRecording = false;
        sendEvent(TransitterEvent.EVENT_ON_VIDEO_RECORDING_DONE, new Object[0]);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void storePicture(RequestFactory.PhotoSavingRequestBuilder photoSavingRequestBuilder) {
        SavingRequest savingRequestCreateSavingRequest = RequestFactory.createSavingRequest(photoSavingRequestBuilder);
        this.mStorage.requestStore(savingRequestCreateSavingRequest, savingRequestCreateSavingRequest.getStorageType(), this.mOnStoreCompletedListener);
    }

    private class RequestStoreTask implements Runnable {
        private final RequestFactory.PhotoSavingRequestBuilder mRequest;

        private RequestStoreTask(RequestFactory.PhotoSavingRequestBuilder photoSavingRequestBuilder) {
            this.mRequest = photoSavingRequestBuilder;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke RequestStoreTask");
            }
            synchronized (StateMachine.this) {
                if (StateMachine.this.mCurrentState.getCaptureState() == CaptureState.STATE_PAUSE || StateMachine.this.mCurrentState.getCaptureState() == CaptureState.STATE_FINALIZE) {
                    StateMachine.this.storePicture(this.mRequest);
                } else if (StateMachine.this.mActivity.isDeviceInSecurityLock()) {
                    if (StateMachine.this.isNeedRepairRequestId(this.mRequest)) {
                        StateMachine.this.mPhotoSavingRequestList.add(this.mRequest);
                    } else {
                        StateMachine.this.storePicture(this.mRequest);
                    }
                } else {
                    this.mRequest.setRequestId(-1);
                    StateMachine.this.storePicture(this.mRequest);
                }
            }
            StateMachine.this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.RequestStoreTask.1
                @Override // java.lang.Runnable
                public void run() {
                    StateMachine.this.sendEvent(TransitterEvent.EVENT_ON_STORE_REQUESTED, new Object[0]);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void requestStorePicture(RequestFactory.PhotoSavingRequestBuilder photoSavingRequestBuilder) {
        this.mExecService.execute(new RequestStoreTask(photoSavingRequestBuilder));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void requestStoreVideo(RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder) {
        if (videoSavingRequestBuilder == null) {
            return;
        }
        videoSavingRequestBuilder.setDateTaken(System.currentTimeMillis());
        SavingRequest savingRequestCreateSavingRequest = RequestFactory.createSavingRequest(videoSavingRequestBuilder);
        this.mStorage.requestStore(savingRequestCreateSavingRequest, savingRequestCreateSavingRequest.getStorageType(), this.mOnStoreCompletedListener);
        sendEvent(TransitterEvent.EVENT_ON_STORE_REQUESTED, new Object[0]);
    }

    public void onRecordingStarted(boolean z) {
        if (z) {
            updateDateTaken(this.mLastVideoSavingRequest);
            sendStaticEvent(StaticEvent.EVENT_ON_RECORDING_STARTED, new Object[0]);
        } else {
            this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.3
                @Override // java.lang.Runnable
                public void run() {
                    if (!PlatformCapability.isNagaraBoard() && !PlatformCapability.isSagamiBoard() && StateMachine.this.getCurrentStorage() == StorageType.EXTERNAL_CARD) {
                        StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_SD_CARD, new Object[0]);
                    } else {
                        StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_ANOTHER_APPLICATION, new Object[0]);
                    }
                    StateMachine.this.changeTo(new StateWarning(), new Object[0]);
                }
            });
        }
    }

    private Rect getPreviewRect() {
        CapturingMode capturingMode = (CapturingMode) this.mUserSettings.get(UserSettingKey.CAPTURING_MODE);
        return LayoutOrientationResolver.getInstance().getRectAccordingToLayoutOrientation(this.mCameraDeviceHandler.getPreviewRect(CameraInfoUtil.getCameraId(capturingMode), ((VideoSize) this.mUserSettings.get(UserSettingKey.VIDEO_SIZE)).getVideoRect()));
    }

    public CapturingMode getCurrentCapturingMode() {
        if (getUserSetting().get(UserSettingKey.CAPTURING_MODE) == null) {
            throw new RuntimeException("Cannot get CapturingMode from UserSettings.");
        }
        return (CapturingMode) getUserSetting().get(UserSettingKey.CAPTURING_MODE);
    }

    public CameraInfo.CameraId getCurrentCameraId() {
        return CameraInfoUtil.getCameraId(getCurrentCapturingMode());
    }

    public boolean isRecording() {
        State state = this.mCurrentState;
        if (state != null) {
            return state.getCaptureState().isRecording();
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setCurrentCapturingMode(CapturingMode capturingMode) {
        getUserSetting().changeCapturingMode(capturingMode);
    }

    @Deprecated
    public synchronized CaptureState getCurrentCaptureState() {
        return this.mCurrentState.getCaptureState();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pauseAudioPlaybackForRecord() {
        this.mActivity.pauseAudioPlayback();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkThermalWarning() {
        if (PlatformCapability.isPowerSavingSupported(getCurrentCameraId())) {
            if (this.mActivity.isThermalWarningReceived()) {
                sendEvent(TransitterEvent.EVENT_ON_HEATED_OVER_COOLING_ULTRA_LOW, new Object[0]);
            } else if (this.mActivity.isThermalWarningExtraState()) {
                sendEvent(TransitterEvent.EVENT_ON_HEATED_OVER_COOLING_LOW, new Object[0]);
            }
        }
    }

    private void checkupThermalCoolingRequest() {
        if (PlatformCapability.isPowerSavingSupported(getCurrentCameraId())) {
            if (this.mActivity.isThermalWarningReceived()) {
                sendEvent(TransitterEvent.EVENT_ON_HEATED_OVER_COOLING_ULTRA_LOW, new Object[0]);
            } else if (this.mActivity.isThermalWarningExtraState()) {
                sendEvent(TransitterEvent.EVENT_ON_HEATED_OVER_COOLING_LOW, new Object[0]);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void changeToVideoReadyIfPossible() {
        StorageType currentStorage = getCurrentStorage();
        Storage.StorageState currentState = this.mStorage.getCurrentState(currentStorage);
        if (!isStorageWritable(currentStorage)) {
            changeStateByStorageError(currentStorage, currentState);
        } else {
            changeTo(new StateVideoReady(), new Object[0]);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    public void changeStateByStorageError(StorageType storageType, Storage.StorageState storageState) {
        Object[] objArr = 0;
        boolean z = false;
        if (storageType == StorageType.INTERNAL && storageState == Storage.StorageState.CORRUPT) {
            CamLog.m85w("Storage corruption : type = " + storageType + ", state = " + this.mCurrentState);
            changeTo(new StateFatal(z, z), new Object[0]);
        } else {
            if (storageState == Storage.StorageState.REMOVED || storageState == Storage.StorageState.UNGRANTED) {
                this.mViewBinder.onStorageUnmounted();
            }
            changeTo(new StateWarning(), new Object[0]);
        }
    }

    private boolean isStorageWritable(StorageType storageType) {
        Storage.StorageState currentState = this.mStorage.getCurrentState(storageType);
        return currentState != null && currentState.isWritable();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public StorageType getCurrentStorage() {
        return this.mActivity.getCurrentStorageType();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isNeedRepairRequestId(RequestFactory.PhotoSavingRequestBuilder photoSavingRequestBuilder) {
        return photoSavingRequestBuilder.getRequestId() == -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public RecordingProfile createRecordingProfile() {
        VideoSize videoSize = (VideoSize) this.mUserSettings.get(UserSettingKey.VIDEO_SIZE);
        VideoHdr videoHdr = (VideoHdr) this.mUserSettings.get(UserSettingKey.VIDEO_HDR);
        Fps fps = (Fps) this.mUserSettings.get(UserSettingKey.FPS);
        return new RecordingProfile.Builder().videoSize(videoSize).videoHdr(videoHdr).fps(fps).captureFps((CaptureFps) this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).intelligentActive(this.mCameraDeviceHandler.isIntelligentActiveEnabled()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setEvfSurfaceToCameraDeviceHandler(Evf evf) {
        this.mCameraDeviceHandler.setPreviewSurface(evf.asSurface());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMaxClipErrorDialog(boolean z) {
        DialogId dialogId;
        if (this.mViewBinder != null) {
            if (z) {
                dialogId = DialogId.MAX_CLIP_NUMBER_REACHED_FOR_CAPTURE;
            } else {
                dialogId = DialogId.MAX_CLIP_NUMBER_REACHED_FOR_RECORDING;
            }
            this.mViewBinder.showMessageDialog(dialogId, new Object[0]);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void changePreviewState(PreviewState previewState) {
        CamLog.m77d("Change preview state { " + this.mPreviewState + " } to { " + previewState + " }");
        this.mPreviewState = previewState;
    }

    public long getMinRecordingFileSize() {
        return createRecordingProfile().getMinFileSize();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startSavingService() {
        if (this.mActivity != null) {
            try {
                this.mActivity.startForegroundService(new Intent(this.mActivity, (Class<?>) SavingService.class));
                this.mIsSavingServiceRunning = true;
            } catch (RuntimeException e) {
                CamLog.m84w("start SavingService failed.", e);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopSavingService() {
        CinemaProActivity cinemaProActivity = this.mActivity;
        if (cinemaProActivity != null) {
            for (StatusBarNotification statusBarNotification : ((NotificationManager) cinemaProActivity.getSystemService("notification")).getActiveNotifications()) {
                if (statusBarNotification.getId() == 1) {
                    try {
                        this.mActivity.stopService(new Intent(this.mActivity, (Class<?>) SavingService.class));
                        this.mIsSavingServiceRunning = false;
                    } catch (RuntimeException e) {
                        CamLog.m84w("stop SavingService failed.", e);
                    }
                }
            }
        }
    }

    private class CameraDeviceHandlerCallbackImpl implements CameraDeviceHandler.CameraDeviceHandlerCallback {
        private CameraDeviceHandlerCallbackImpl() {
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onDeviceError() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke");
            }
            PowerManager powerManager = (PowerManager) StateMachine.this.mActivity.getSystemService("power");
            PlatformCapability.setDeviceError(true);
            if (powerManager.isScreenOn()) {
                CamLog.m79e("ERROR:[Screen backlight is ON.");
                StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_ANOTHER_APPLICATION, new Object[0]);
            } else {
                CamLog.m79e("ERROR:[Screen backlight is OFF. Force close application.]");
                StateMachine.this.mActivity.finishAndKillProcess();
            }
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onCameraOpened(CameraDeviceHandler.CameraSessionId cameraSessionId) {
            StateMachine.this.sendEvent(TransitterEvent.EVENT_ON_CAMERA_DEVICE_OPENED, cameraSessionId);
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onCameraClosed(CameraDeviceHandler.CameraSessionId cameraSessionId) {
            StateMachine.this.sendEvent(TransitterEvent.EVENT_ON_CAMERA_DEVICE_CLOSED, cameraSessionId);
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onCameraActivated(CameraDeviceHandler.CameraSessionId cameraSessionId) {
            StateMachine.this.sendEvent(TransitterEvent.EVENT_ON_CAMERA_ACTIVATED, cameraSessionId);
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onCaptureRequested() {
            if (StateMachine.this.mViewBinder != null) {
                StateMachine.this.mViewBinder.onCaptureRequested();
            }
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onPreviewStarted() {
            StateMachine.this.changePreviewState(PreviewState.READY);
            StateMachine.this.mViewBinder.hideBlackScreen();
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onRecordingStarted(boolean z) {
            if (z) {
                StateMachine stateMachine = StateMachine.this;
                stateMachine.updateDateTaken(stateMachine.mLastVideoSavingRequest);
                StateMachine.this.sendStaticEvent(StaticEvent.EVENT_ON_RECORDING_STARTED, new Object[0]);
                return;
            }
            StateMachine.this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.CameraDeviceHandlerCallbackImpl.1
                @Override // java.lang.Runnable
                public void run() {
                    if (!PlatformCapability.isNagaraBoard() && !PlatformCapability.isSagamiBoard() && StateMachine.this.getCurrentStorage() == StorageType.EXTERNAL_CARD) {
                        StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_SD_CARD, new Object[0]);
                    } else {
                        StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_ANOTHER_APPLICATION, new Object[0]);
                    }
                    StateMachine.this.changeTo(new StateWarning(), new Object[0]);
                }
            });
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onStartRecordingFailed() {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke");
            }
            StateMachine.this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.controller.StateMachine.CameraDeviceHandlerCallbackImpl.2
                @Override // java.lang.Runnable
                public void run() {
                    if (StateMachine.this.mCurrentState.getCaptureState() != CaptureState.STATE_PAUSE) {
                        if (!PlatformCapability.isNagaraBoard() && !PlatformCapability.isSagamiBoard() && StateMachine.this.getCurrentStorage() == StorageType.EXTERNAL_CARD) {
                            StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_SD_CARD, new Object[0]);
                        } else {
                            StateMachine.this.mViewBinder.showMessageDialog(DialogId.ERROR_IN_USE_BY_ANOTHER_APPLICATION, new Object[0]);
                        }
                    }
                }
            });
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onRecordError(int i, int i2) {
            boolean z;
            CamLog.m79e("ERROR:MediaRecorder (" + i + ", " + i2 + ")");
            StateMachine.this.mIsVideoRecording = false;
            synchronized (StateMachine.this) {
                z = StateMachine.this.mCurrentState.getCaptureState() != CaptureState.STATE_PAUSE;
            }
            if (z) {
                StateMachine.this.sendEvent(TransitterEvent.EVENT_ON_RECORDING_ERROR, new Object[0]);
            }
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onRecordProgress(long j) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke progressMillis:" + j);
            }
            StateMachine.this.updateRecordingProgress((int) j);
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onRecordFinished(RecorderController.Result result, RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke result:" + result);
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke onRecordFinished");
            }
            int i = C10294.f261xf3b3cb61[result.ordinal()];
            if (i == 1 || i == 2) {
                StateMachine.this.changeTo(StateMachine.this.new StateVideoStopping(result), new Object[0]);
                StateMachine.this.doStopRecording(false);
            } else if (i == 3) {
                StateMachine.this.onVideoRecordingDone();
                StateMachine.this.mViewBinder.onStopRecording();
                AudioDeviceManager.getInstance().start();
                StateMachine.this.requestStoreVideo(videoSavingRequestBuilder);
            } else if (i == 4) {
                AudioDeviceManager.getInstance().start();
                StateMachine.this.sendEvent(TransitterEvent.EVENT_ON_RECORDING_ERROR, new Object[0]);
            }
            if (StateMachine.this.mRecordDuration == null || !StateMachine.this.mRecordDuration.isPresent()) {
                return;
            }
            ResearchUtil.getInstance().sendRecordingEvent(StateMachine.this.getCurrentRecordingStopOperation(), ((Long) StateMachine.this.mRecordDuration.get()).intValue());
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onTakePictureDone(Bitmap bitmap, CaptureSavingRequestHolder captureSavingRequestHolder) {
            StateMachine.this.sendEvent(TransitterEvent.EVENT_ON_TAKE_PICTURE_DONE, bitmap, captureSavingRequestHolder);
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onProperExposureGapChanged(CaptureResultNotifier.ProperExposureGapResult properExposureGapResult) {
            if (StateMachine.this.mViewBinder != null) {
                StateMachine.this.mViewBinder.onProperExposureGapChanged(properExposureGapResult);
            }
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onFocusRangeChanged(CaptureResultNotifier.FocusRangeResult focusRangeResult) {
            if (CamLog.DEBUG) {
                CamLog.m77d("invoke");
            }
            if (StateMachine.this.mActivity.isThermalWarningReceived()) {
                return;
            }
            float distance = focusRangeResult.getDistance();
            float focusRangeKnobPosition = Float.compare(distance, 0.0f) >= 0 ? FocusRange.getFocusRangeKnobPosition(StateMachine.this.mCameraDeviceHandler.getCameraId(), distance) : -1.0f;
            if (CamLog.DEBUG) {
                CamLog.m77d("convert focus distance {" + focusRangeResult.getDistance() + "} to range {" + focusRangeKnobPosition + "}");
            }
            if (StateMachine.this.mViewBinder != null) {
                StateMachine.this.mViewBinder.onFocusRangeChanged((int) focusRangeKnobPosition, focusRangeResult.isSuccess());
            }
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onWbStatusChanged(CaptureResultNotifier.WbCustomStatusResult wbCustomStatusResult) {
            if (StateMachine.this.mViewBinder != null) {
                StateMachine.this.mViewBinder.onWbCustomStateChanged(wbCustomStatusResult);
            }
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onZoomRatioChanged(float f) {
            if (StateMachine.this.mViewBinder != null) {
                StateMachine.this.mViewBinder.onZoomChanged(f);
            }
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onHistogramChanged(CaptureResultNotifier.HistogramResult histogramResult) {
            if (StateMachine.this.mViewBinder != null) {
                StateMachine.this.mViewBinder.onHistogramChanged(histogramResult);
            }
        }

        @Override // com.sonymobile.cinemapro.device.CameraDeviceHandler.CameraDeviceHandlerCallback
        public void onPoseRotationChanged(CaptureResultNotifier.PoseRotationResult poseRotationResult, CameraInfo.CameraId cameraId) {
            if (StateMachine.this.mViewBinder != null) {
                StateMachine.this.mViewBinder.onPoseRotationChanged(poseRotationResult, cameraId);
            }
        }
    }
}
