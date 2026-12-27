package com.sonymobile.cinemapro.view;

import android.app.Activity;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.Messageable;
import com.sonymobile.cinemapro.PreviewRequestable;
import com.sonymobile.cinemapro.RecordingFileSizeMonitor;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import com.sonymobile.cinemapro.view.messagedialog.MessageDialogController;
import com.sonymobile.cinemapro.view.messagedialog.MessageDialogRequest;
import com.sonymobile.cinemapro.view.toast.ToastView;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public class ViewBinder {
    private static final int MSG_SHOW_STORAGE_FULL_DIALOG = 1;
    private static final int SHOW_STORAGE_FULL_DIALOG_DELAY_MS = 2000;
    private final Activity mActivity;
    private final MessageDialogController mMessageDialogController;
    private PreviewRequestable.PreviewRequestListener mPreviewRequestListener;
    private final Handler mShowStorageFullDialogHandler;
    private Messageable.ToastRequestListener mToastRequestListener;
    private final CopyOnWriteArrayList<CameraAccessor.FocusInfoCallback> mFocusInfoCallbacks = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.PoseRotationListener> mPoseRotationListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.RecordingEventListener> mRecordingEventListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.SettingValueChangedListener> mSettingValueChangedListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<Messageable.MessageDialogListener> mMessageDialogListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.SwitchCameraListener> mSwitchCameraListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.AwbLockStateChangedListener> mAwbLockStateChangedListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.ProjectInfoListener> mProjectInfoListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.StorageStateChangedListener> mStorageStateChangedListener = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.WbCustomStateChangedListener> mWbCustomStateChangedListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.WbCustomPrepareStateChangedListener> mWbCustomPrepareStateChangedListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.ProperExposureGapChangedListener> mProperExposureGapChangedListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.CaptureSessionListener> mCaptureSessionListener = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<RecordingFileSizeMonitor.RecordingFileSizeChangedListener> mRecordingFileSizeChangedListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.HistogramChangedListener> mHistogramChangedListeners = new CopyOnWriteArrayList<>();
    private final CopyOnWriteArrayList<CameraAccessor.ZoomChangedListener> mZoomChangedListener = new CopyOnWriteArrayList<>();

    /* JADX WARN: Multi-variable type inference failed */
    public ViewBinder(Activity activity) {
        this.mActivity = activity;
        Looper looperMyLooper = Looper.myLooper();
        this.mShowStorageFullDialogHandler = new Handler(looperMyLooper == null ? Looper.getMainLooper() : looperMyLooper) { // from class: com.sonymobile.cinemapro.view.ViewBinder.1
            @Override // android.os.Handler
            public void handleMessage(Message message) {
                super.handleMessage(message);
                StorageType storageType = (StorageType) message.obj;
                if (storageType == StorageType.INTERNAL) {
                    ViewBinder.this.showMessageDialog(DialogId.MEMORY_FULL, new Object[0]);
                } else if (storageType == StorageType.EXTERNAL_CARD) {
                    ViewBinder.this.showMessageDialog(DialogId.MEMORY_FULL_SD, new Object[0]);
                }
            }
        };
        this.mMessageDialogController = new MessageDialogController(activity, new MessageDialogOnClickPositiveListenerImpl(), new MessageDialogOnClickNegativeListenerImpl(), new MessageDialogOnCancelListenerImpl(), new MessageDialogOnDismissListenerImpl(), new MessageDialogOnOpenListenerImpl());
    }

    public void setPreviewRequestListener(PreviewRequestable.PreviewRequestListener previewRequestListener) {
        this.mPreviewRequestListener = previewRequestListener;
    }

    public void setToastRequestListener(Messageable.ToastRequestListener toastRequestListener) {
        this.mToastRequestListener = toastRequestListener;
    }

    public void registerFocusInfoCallback(CameraAccessor.FocusInfoCallback focusInfoCallback) {
        this.mFocusInfoCallbacks.addIfAbsent(focusInfoCallback);
    }

    public void unregisterFocusInfoCallback(CameraAccessor.FocusInfoCallback focusInfoCallback) {
        this.mFocusInfoCallbacks.remove(focusInfoCallback);
    }

    public void registerRecordingEventListener(CameraAccessor.RecordingEventListener recordingEventListener) {
        this.mRecordingEventListeners.addIfAbsent(recordingEventListener);
    }

    public void unregisterRecordingEventListener(CameraAccessor.RecordingEventListener recordingEventListener) {
        this.mRecordingEventListeners.remove(recordingEventListener);
    }

    public void registerSettingValueChangedListener(CameraAccessor.SettingValueChangedListener settingValueChangedListener) {
        this.mSettingValueChangedListeners.addIfAbsent(settingValueChangedListener);
    }

    public void unregisterSettingValueChangedListener(CameraAccessor.SettingValueChangedListener settingValueChangedListener) {
        this.mSettingValueChangedListeners.remove(settingValueChangedListener);
    }

    public void registerMessageDialogListener(Messageable.MessageDialogListener messageDialogListener) {
        this.mMessageDialogListeners.addIfAbsent(messageDialogListener);
    }

    public void unregisterMessageDialogListener(Messageable.MessageDialogListener messageDialogListener) {
        this.mMessageDialogListeners.remove(messageDialogListener);
    }

    public void registerSwitchCameraListener(CameraAccessor.SwitchCameraListener switchCameraListener) {
        this.mSwitchCameraListeners.addIfAbsent(switchCameraListener);
    }

    public void unregisterSwitchCameraListener(CameraAccessor.SwitchCameraListener switchCameraListener) {
        this.mSwitchCameraListeners.remove(switchCameraListener);
    }

    public void registerAwbLockStateChangedListener(CameraAccessor.AwbLockStateChangedListener awbLockStateChangedListener) {
        this.mAwbLockStateChangedListeners.addIfAbsent(awbLockStateChangedListener);
    }

    public void unregisterAwbLockStateChangedListener(CameraAccessor.AwbLockStateChangedListener awbLockStateChangedListener) {
        this.mAwbLockStateChangedListeners.remove(awbLockStateChangedListener);
    }

    public void registerProjectInfoListener(CameraAccessor.ProjectInfoListener projectInfoListener) {
        this.mProjectInfoListeners.addIfAbsent(projectInfoListener);
    }

    public void unregisterProjectInfoListener(CameraAccessor.ProjectInfoListener projectInfoListener) {
        this.mProjectInfoListeners.remove(projectInfoListener);
    }

    public void registerStorageStateChangedListener(CameraAccessor.StorageStateChangedListener storageStateChangedListener) {
        this.mStorageStateChangedListener.addIfAbsent(storageStateChangedListener);
    }

    public void unregisterStorageStateChangedListener(CameraAccessor.StorageStateChangedListener storageStateChangedListener) {
        this.mStorageStateChangedListener.remove(storageStateChangedListener);
    }

    public void registerPoseRotationListener(CameraAccessor.PoseRotationListener poseRotationListener) {
        this.mPoseRotationListeners.addIfAbsent(poseRotationListener);
    }

    public void unregisterPoseRotationListener(CameraAccessor.PoseRotationListener poseRotationListener) {
        this.mPoseRotationListeners.remove(poseRotationListener);
    }

    public void registerWbCustomStateChangedListener(CameraAccessor.WbCustomStateChangedListener wbCustomStateChangedListener) {
        this.mWbCustomStateChangedListeners.addIfAbsent(wbCustomStateChangedListener);
    }

    public void unregisterWbCustomStateChangedListener(CameraAccessor.WbCustomStateChangedListener wbCustomStateChangedListener) {
        this.mWbCustomStateChangedListeners.remove(wbCustomStateChangedListener);
    }

    public void registerWbCustomPrepareStateChangedListener(CameraAccessor.WbCustomPrepareStateChangedListener wbCustomPrepareStateChangedListener) {
        this.mWbCustomPrepareStateChangedListeners.addIfAbsent(wbCustomPrepareStateChangedListener);
    }

    public void unregisterWbCustomPrepareStateChangedListener(CameraAccessor.WbCustomPrepareStateChangedListener wbCustomPrepareStateChangedListener) {
        this.mWbCustomPrepareStateChangedListeners.remove(wbCustomPrepareStateChangedListener);
    }

    public void registerProperExposureGapChangedListener(CameraAccessor.ProperExposureGapChangedListener properExposureGapChangedListener, CaptureResultNotifier.ProperExposureGapResult properExposureGapResult) {
        properExposureGapChangedListener.onProperExposureGapChanged(properExposureGapResult);
        this.mProperExposureGapChangedListeners.addIfAbsent(properExposureGapChangedListener);
    }

    public void unregisterProperExposureGapChangedListener(CameraAccessor.ProperExposureGapChangedListener properExposureGapChangedListener) {
        this.mProperExposureGapChangedListeners.remove(properExposureGapChangedListener);
    }

    public void registerHistogramChangedListener(CameraAccessor.HistogramChangedListener histogramChangedListener) {
        this.mHistogramChangedListeners.addIfAbsent(histogramChangedListener);
    }

    public void unregisterHistogramChangedListener(CameraAccessor.HistogramChangedListener histogramChangedListener) {
        this.mHistogramChangedListeners.remove(histogramChangedListener);
    }

    public void registerCaptureSessionListener(CameraAccessor.CaptureSessionListener captureSessionListener) {
        this.mCaptureSessionListener.addIfAbsent(captureSessionListener);
    }

    public void unregisterCaptureSessionListener(CameraAccessor.CaptureSessionListener captureSessionListener) {
        this.mCaptureSessionListener.remove(captureSessionListener);
    }

    public void registerZoomChangedListener(CameraAccessor.ZoomChangedListener zoomChangedListener) {
        this.mZoomChangedListener.addIfAbsent(zoomChangedListener);
    }

    public void unregisterZoomChangedListener(CameraAccessor.ZoomChangedListener zoomChangedListener) {
        this.mZoomChangedListener.remove(zoomChangedListener);
    }

    public void onSettingChanged(final UserSettingValue userSettingValue) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.2
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mSettingValueChangedListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.SettingValueChangedListener) it.next()).onSettingChanged(userSettingValue);
                }
            }
        });
    }

    public void registerRecordingFileSizeChangedListener(RecordingFileSizeMonitor.RecordingFileSizeChangedListener recordingFileSizeChangedListener) {
        this.mRecordingFileSizeChangedListeners.addIfAbsent(recordingFileSizeChangedListener);
    }

    public void unregisterRecordingFileSizeChangedListener(RecordingFileSizeMonitor.RecordingFileSizeChangedListener recordingFileSizeChangedListener) {
        this.mRecordingFileSizeChangedListeners.remove(recordingFileSizeChangedListener);
    }

    public void onRecordingFileSizeChanged(final long j) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.3
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mRecordingFileSizeChangedListeners.iterator();
                while (it.hasNext()) {
                    ((RecordingFileSizeMonitor.RecordingFileSizeChangedListener) it.next()).onRecordingFileSizeChanged(j);
                }
            }
        });
    }

    public void showMessageDialog(final DialogId dialogId, final Object... objArr) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.4
            @Override // java.lang.Runnable
            public void run() {
                if (dialogId.getCheckBoxKey() == null || !((Boolean) CinemaSettings.getInstance().get(dialogId.getCheckBoxKey())).booleanValue()) {
                    MessageDialogRequest messageDialogRequest = new MessageDialogRequest();
                    messageDialogRequest.mDialogId = dialogId;
                    messageDialogRequest.mOptions = objArr;
                    ViewBinder.this.mMessageDialogController.request(messageDialogRequest);
                }
            }
        });
    }

    public void dismissMessageDialog(final DialogId dialogId) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.5
            @Override // java.lang.Runnable
            public void run() {
                ViewBinder.this.mMessageDialogController.dismiss(dialogId);
            }
        });
    }

    public void onMessageDialogOpened(final MessageDialogRequest messageDialogRequest) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.6
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mMessageDialogListeners.iterator();
                while (it.hasNext()) {
                    ((Messageable.MessageDialogListener) it.next()).onOpened(messageDialogRequest);
                }
            }
        });
    }

    public void onClickMessageDialog(final MessageDialogRequest messageDialogRequest, final int i) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.7
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mMessageDialogListeners.iterator();
                while (it.hasNext()) {
                    ((Messageable.MessageDialogListener) it.next()).onClick(messageDialogRequest, i);
                }
            }
        });
    }

    public void onDismissMessageDialog(final MessageDialogRequest messageDialogRequest) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.8
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mMessageDialogListeners.iterator();
                while (it.hasNext()) {
                    ((Messageable.MessageDialogListener) it.next()).onDismiss(messageDialogRequest);
                }
            }
        });
    }

    public void requestCheckEvfPreparationRetrying() {
        PreviewRequestable.PreviewRequestListener previewRequestListener = this.mPreviewRequestListener;
        if (previewRequestListener != null) {
            previewRequestListener.onCheckEvfPreparationRetryingRequested();
        }
    }

    public void requestResizeEvfScope(Rect rect) {
        PreviewRequestable.PreviewRequestListener previewRequestListener = this.mPreviewRequestListener;
        if (previewRequestListener != null) {
            previewRequestListener.onResizeEvfScopeRequested(rect);
        }
    }

    public void showSurface() {
        PreviewRequestable.PreviewRequestListener previewRequestListener = this.mPreviewRequestListener;
        if (previewRequestListener != null) {
            previewRequestListener.onShowSurfaceRequested();
        }
    }

    public void hideSurface() {
        PreviewRequestable.PreviewRequestListener previewRequestListener = this.mPreviewRequestListener;
        if (previewRequestListener != null) {
            previewRequestListener.onHideSurfaceRequested();
        }
    }

    public void showBlackScreen() {
        PreviewRequestable.PreviewRequestListener previewRequestListener = this.mPreviewRequestListener;
        if (previewRequestListener != null) {
            previewRequestListener.onShowBlackScreenRequested();
        }
    }

    public void hideBlackScreen() {
        PreviewRequestable.PreviewRequestListener previewRequestListener = this.mPreviewRequestListener;
        if (previewRequestListener != null) {
            previewRequestListener.onHideBlackScreenRequested();
        }
    }

    public void requestScaleUpAnimation(ProjectInfo projectInfo) {
        PreviewRequestable.PreviewRequestListener previewRequestListener = this.mPreviewRequestListener;
        if (previewRequestListener != null) {
            previewRequestListener.onScaleUpAnimationRequested(projectInfo);
        }
    }

    public void requestScaleDownAnimation() {
        PreviewRequestable.PreviewRequestListener previewRequestListener = this.mPreviewRequestListener;
        if (previewRequestListener != null) {
            previewRequestListener.onScaleDownAnimationRequested();
        }
    }

    public void requestShowToast(ToastView.MessageType messageType) {
        Messageable.ToastRequestListener toastRequestListener = this.mToastRequestListener;
        if (toastRequestListener != null) {
            toastRequestListener.onShowToastRequested(messageType);
        }
    }

    public void requestHideToast() {
        Messageable.ToastRequestListener toastRequestListener = this.mToastRequestListener;
        if (toastRequestListener != null) {
            toastRequestListener.onHideToastRequested();
        }
    }

    public void onFocusRangeChanged(final int i, final boolean z) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.9
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mFocusInfoCallbacks.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.FocusInfoCallback) it.next()).onFocusRangeChanged(i, z);
                }
            }
        });
    }

    public void onPoseRotationChanged(final CaptureResultNotifier.PoseRotationResult poseRotationResult, final CameraInfo.CameraId cameraId) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.10
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mPoseRotationListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.PoseRotationListener) it.next()).onPoseRotationChanged(poseRotationResult, cameraId);
                }
            }
        });
    }

    public void onStartRecording() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.11
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mRecordingEventListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.RecordingEventListener) it.next()).onStartRecording();
                }
            }
        });
    }

    public void onStopRecording() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.12
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mRecordingEventListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.RecordingEventListener) it.next()).onStopRecording();
                }
            }
        });
    }

    public void onRecordingProgressChanged(final long j) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.13
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mRecordingEventListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.RecordingEventListener) it.next()).onRecordingProgressChanged(j);
                }
            }
        });
    }

    public void onRecordingFailed() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.14
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mRecordingEventListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.RecordingEventListener) it.next()).onRecordingFailed();
                }
            }
        });
    }

    public void onMaxDurationReached() {
        showMessageDialog(DialogId.MAX_DURATION_REACHED, new Object[0]);
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.15
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mRecordingEventListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.RecordingEventListener) it.next()).onMaxDurationReached();
                }
            }
        });
    }

    public void onMaxFileSizeReached() {
        showMessageDialog(DialogId.MAX_FILESIZE_REACHED, new Object[0]);
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.16
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mRecordingEventListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.RecordingEventListener) it.next()).onMaxFileSizeReached();
                }
            }
        });
    }

    public void onSwitchCameraStarted() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.17
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mSwitchCameraListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.SwitchCameraListener) it.next()).onStarted();
                }
            }
        });
    }

    public void onSwitchCameraFinished() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.18
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mSwitchCameraListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.SwitchCameraListener) it.next()).onFinished();
                }
            }
        });
    }

    public void onAwbLockStateChanged() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.19
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mAwbLockStateChangedListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.AwbLockStateChangedListener) it.next()).onAwbLockStateChanged();
                }
            }
        });
    }

    public void onProjectLoadStarted() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.20
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mProjectInfoListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.ProjectInfoListener) it.next()).onProjectLoadStarted();
                }
            }
        });
    }

    public void onProjectLoadCompleted(final ProjectInfo projectInfo) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.21
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mProjectInfoListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.ProjectInfoListener) it.next()).onProjectLoadCompleted(projectInfo);
                }
            }
        });
    }

    public void onProjectUpdated(final ProjectInfo projectInfo) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.22
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mProjectInfoListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.ProjectInfoListener) it.next()).onProjectUpdated(projectInfo);
                }
            }
        });
    }

    public void onProjectLoadFailed() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.23
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mProjectInfoListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.ProjectInfoListener) it.next()).onProjectLoadFailed();
                }
            }
        });
    }

    public void onStorageMounted() {
        if (this.mShowStorageFullDialogHandler.hasMessages(1)) {
            this.mShowStorageFullDialogHandler.removeMessages(1);
        }
    }

    public void onStorageUnmounted() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.24
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mStorageStateChangedListener.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.StorageStateChangedListener) it.next()).onStorageUnmounted();
                }
            }
        });
    }

    public void onWbCustomStateChanged(final CaptureResultNotifier.WbCustomStatusResult wbCustomStatusResult) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.25
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mWbCustomStateChangedListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.WbCustomStateChangedListener) it.next()).onWbCustomStateChanged(wbCustomStatusResult);
                }
            }
        });
    }

    public void onWbCustomPrepareStateChanged(final boolean z) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.26
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mWbCustomPrepareStateChangedListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.WbCustomPrepareStateChangedListener) it.next()).onWbCustomPrepareStateChanged(z);
                }
            }
        });
    }

    public void onProperExposureGapChanged(final CaptureResultNotifier.ProperExposureGapResult properExposureGapResult) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.27
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mProperExposureGapChangedListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.ProperExposureGapChangedListener) it.next()).onProperExposureGapChanged(properExposureGapResult);
                }
            }
        });
    }

    public void onCaptureRequested() {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.28
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mCaptureSessionListener.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.CaptureSessionListener) it.next()).onCaptureRequested();
                }
            }
        });
    }

    public void onHistogramChanged(final CaptureResultNotifier.HistogramResult histogramResult) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.29
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mHistogramChangedListeners.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.HistogramChangedListener) it.next()).onHistogramChanged(histogramResult);
                }
            }
        });
    }

    public void onZoomChanged(final float f) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.ViewBinder.30
            @Override // java.lang.Runnable
            public void run() {
                Iterator it = ViewBinder.this.mZoomChangedListener.iterator();
                while (it.hasNext()) {
                    ((CameraAccessor.ZoomChangedListener) it.next()).onZoomChanged(f);
                }
            }
        });
    }

    public boolean isMessageDialogOpened() {
        return this.mMessageDialogController.isOpened();
    }

    public void onStorageErrorDetected(StorageType storageType, Storage.StorageState storageState, boolean z) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onStorageErrorDetected: StorageType = " + storageType + ", StorageState = " + storageState);
        }
        int i = C120631.f291x98bd92e8[storageState.ordinal()];
        if (i == 1) {
            if (this.mShowStorageFullDialogHandler.hasMessages(1)) {
                return;
            }
            this.mShowStorageFullDialogHandler.sendMessageDelayed(this.mShowStorageFullDialogHandler.obtainMessage(1, storageType), z ? 0 : 2000);
            return;
        }
        if (i == 2) {
            if (storageType == StorageType.INTERNAL) {
                showMessageDialog(DialogId.MEMORY_UNAVAILABLE_FATAL, new Object[0]);
                return;
            } else {
                if (storageType == StorageType.EXTERNAL_CARD) {
                    showMessageDialog(DialogId.UNMOUNTED_SD, new Object[0]);
                    return;
                }
                return;
            }
        }
        if (i == 3 || i == 4) {
            showMessageDialog(DialogId.MEMORY_UNAVAILABLE, new Object[0]);
            return;
        }
        if (i != 5) {
            return;
        }
        if (storageType == StorageType.INTERNAL) {
            showMessageDialog(DialogId.MEMORY_UNAVAILABLE_FATAL, new Object[0]);
        } else if (storageType == StorageType.EXTERNAL_CARD) {
            showMessageDialog(DialogId.MEMORY_UNAVAILABLE, new Object[0]);
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.ViewBinder$31 */
    static /* synthetic */ class C120631 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$cameracommon$storage$Storage$StorageState */
        static final /* synthetic */ int[] f291x98bd92e8;

        static {
            int[] iArr = new int[Storage.StorageState.values().length];
            f291x98bd92e8 = iArr;
            try {
                iArr[Storage.StorageState.FULL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f291x98bd92e8[Storage.StorageState.REMOVED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f291x98bd92e8[Storage.StorageState.UNAVAILABLE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f291x98bd92e8[Storage.StorageState.READ_ONLY.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f291x98bd92e8[Storage.StorageState.CORRUPT.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f291x98bd92e8[Storage.StorageState.AVAILABLE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f291x98bd92e8[Storage.StorageState.AVAILABLE_NEAR_FULL.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    private void runOnUiThread(Runnable runnable) {
        this.mActivity.runOnUiThread(runnable);
    }

    private class MessageDialogOnClickPositiveListenerImpl implements MessageDialogController.MessageDialogOnClickListener {
        private MessageDialogOnClickPositiveListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.view.messagedialog.MessageDialogController.MessageDialogOnClickListener
        public void onClick(MessageDialogRequest messageDialogRequest) {
            if (CamLog.DEBUG) {
                CamLog.m77d("onClickPositiveListener onClick()");
            }
            ViewBinder.this.onClickMessageDialog(messageDialogRequest, -1);
        }
    }

    private class MessageDialogOnClickNegativeListenerImpl implements MessageDialogController.MessageDialogOnClickListener {
        private MessageDialogOnClickNegativeListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.view.messagedialog.MessageDialogController.MessageDialogOnClickListener
        public void onClick(MessageDialogRequest messageDialogRequest) {
            if (CamLog.DEBUG) {
                CamLog.m77d("onClickNegativeListener onClick()");
            }
            ViewBinder.this.onClickMessageDialog(messageDialogRequest, -2);
        }
    }

    private static class MessageDialogOnCancelListenerImpl implements MessageDialogController.MessageDialogOnCancelListener {
        private MessageDialogOnCancelListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.view.messagedialog.MessageDialogController.MessageDialogOnCancelListener
        public void onCancel(MessageDialogRequest messageDialogRequest) {
            if (CamLog.DEBUG) {
                CamLog.m77d("OnCancelListener onCancel()");
            }
        }
    }

    private class MessageDialogOnDismissListenerImpl implements MessageDialogController.MessageDialogOnDismissListener {
        private MessageDialogOnDismissListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.view.messagedialog.MessageDialogController.MessageDialogOnDismissListener
        public void onDismiss(MessageDialogRequest messageDialogRequest) {
            if (CamLog.DEBUG) {
                CamLog.m77d("OnDismissListener onDismiss()");
            }
            ViewBinder.this.onDismissMessageDialog(messageDialogRequest);
        }
    }

    private class MessageDialogOnOpenListenerImpl implements MessageDialogController.MessageDialogOnOpenListener {
        private MessageDialogOnOpenListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.view.messagedialog.MessageDialogController.MessageDialogOnOpenListener
        public void onOpen(MessageDialogRequest messageDialogRequest) {
            ViewBinder.this.onMessageDialogOpened(messageDialogRequest);
        }
    }
}
