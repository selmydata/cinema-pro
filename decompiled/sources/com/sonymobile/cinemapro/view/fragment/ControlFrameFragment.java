package com.sonymobile.cinemapro.view.fragment;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TableLayout;
import android.widget.TableRow;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.ConstraintSet;
import androidx.core.view.KeyEventDispatcher;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.sonyericsson.cameracommon.storage.SavingRequest;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.KeyEventNotifier;
import com.sonymobile.cinemapro.Messageable;
import com.sonymobile.cinemapro.PreviewRequestable;
import com.sonymobile.cinemapro.RecordButtonEventNotifier;
import com.sonymobile.cinemapro.RecordingFileSizeMonitor;
import com.sonymobile.cinemapro.SystemEventNotifier;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import com.sonymobile.cinemapro.common.util.ArchiveIntents;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.debug.DebugParameterUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.Peaking;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import com.sonymobile.cinemapro.recorder.AudioDeviceManager;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.setting.parameters.Disp;
import com.sonymobile.cinemapro.setting.parameters.Mic;
import com.sonymobile.cinemapro.setting.parameters.RecordButtonPosition;
import com.sonymobile.cinemapro.setting.parameters.RemainingMemoryFormat;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import com.sonymobile.cinemapro.view.messagedialog.MessageDialogRequest;
import com.sonymobile.cinemapro.view.settingdialog.AudioLevelSettingDialog;
import com.sonymobile.cinemapro.view.settingdialog.BaseDialog;
import com.sonymobile.cinemapro.view.settingdialog.CaptureFpsSettingDialog;
import com.sonymobile.cinemapro.view.settingdialog.ExposureSettingDialog;
import com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog;
import com.sonymobile.cinemapro.view.settingdialog.FpsSettingDialog;
import com.sonymobile.cinemapro.view.settingdialog.GlobalMenuDialog;
import com.sonymobile.cinemapro.view.settingdialog.LensSettingDialog;
import com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog;
import com.sonymobile.cinemapro.view.settingdialog.ResolutionSettingDialog;
import com.sonymobile.cinemapro.view.settingdialog.WhiteBalanceSettingDialog;
import com.sonymobile.cinemapro.view.widget.BatteryTextView;
import com.sonymobile.cinemapro.view.widget.ClipBillboardView;
import com.sonymobile.cinemapro.view.widget.MemoryView;
import com.sonymobile.cinemapro.view.widget.SettingsButton;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class ControlFrameFragment extends Fragment {
    private static final String KEY_CAPTURING_STATE = "capturing_state";
    private CameraAccessor mCameraAccessor;
    private KeyEventNotifier mKeyEventNotifier;
    private Messageable mMessageable;
    private PreviewRequestable mPreviewRequestable;
    private ProjectInfo mProjectInfo;
    private RecordButtonEventNotifier mRecordButtonEventNotifier;
    private RecordingFileSizeMonitor mRecordingFileSizeMonitor;
    private SystemEventNotifier mSystemEventNotifier;
    private UpdateDisplayMonitor mUpdateDisplayMonitor;
    private UserSettings mUserSettings;
    private final SettingValueChangedListenerImpl mSettingValueChangedListener = new SettingValueChangedListenerImpl();
    private final SystemEventListenerImpl mSystemEventListener = new SystemEventListenerImpl();
    private final StoreCompletedListenerImpl mStoreCompletedListener = new StoreCompletedListenerImpl();
    private final RecordButtonEventListenerImpl mRecordButtonEventListener = new RecordButtonEventListenerImpl();
    private final CaptureCallbackImpl mCaptureCallback = new CaptureCallbackImpl();
    private final ProjectInfoListenerImpl mProjectInfoListener = new ProjectInfoListenerImpl();
    private final StorageStateChangedListenerImpl mStorageStateChangedListener = new StorageStateChangedListenerImpl();
    private final AwbLockStateChangedListenerImpl mAwbLockStateChangedListener = new AwbLockStateChangedListenerImpl();
    private final CinemaSettingChangedListenerImpl mCinemaSettingChangedListener = new CinemaSettingChangedListenerImpl();
    private final MessageDialogListenerImpl mMessageDialogListener = new MessageDialogListenerImpl();
    private final AudioResourceChangedListenerImpl mAudioResourceChangedListener = new AudioResourceChangedListenerImpl();
    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private final KeyEventListenerImpl mKeyEventListener = new KeyEventListenerImpl();
    private FragmentManager.FragmentLifecycleCallbacks mFragmentLifecycleCallbacks = new FragmentManager.FragmentLifecycleCallbacks() { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.16
        @Override // androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks
        public void onFragmentAttached(FragmentManager fragmentManager, Fragment fragment, Context context) {
            super.onFragmentAttached(fragmentManager, fragment, context);
            if (fragment instanceof BaseDialog) {
                ControlFrameFragment.this.setMenuListClickable(false);
                ControlFrameFragment.this.setOtherViewsClickable(false);
            }
        }

        @Override // androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks
        public void onFragmentDetached(FragmentManager fragmentManager, Fragment fragment) {
            super.onFragmentDetached(fragmentManager, fragment);
            if (fragment instanceof BaseDialog) {
                ControlFrameFragment.this.setMenuListClickable(true);
                ControlFrameFragment.this.setOtherViewsClickable(true);
                ControlFrameFragment.this.focusToRecButton();
            }
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public void handleRecordButtonCanceled() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean handleRecordButtonPressed() {
        return true;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        TableRow.LayoutParams layoutParams;
        View viewInflate = layoutInflater.inflate(C1007R.layout.fragment_control, (ViewGroup) null);
        addSettingView(viewInflate);
        updateLayout(viewInflate);
        KeyEventDispatcher.Component activity = getActivity();
        if (activity instanceof CameraAccessor) {
            this.mCameraAccessor = (CameraAccessor) activity;
            this.mSettingValueChangedListener.setFragment(this);
            this.mCameraAccessor.registerSettingValueChangedListener(this.mSettingValueChangedListener);
            this.mAwbLockStateChangedListener.setFragment(this);
            this.mCameraAccessor.registerAwbLockStateChangedListener(this.mAwbLockStateChangedListener);
            this.mProjectInfoListener.setFragment(this);
            this.mCameraAccessor.registerProjectInfoListener(this.mProjectInfoListener);
            this.mStorageStateChangedListener.setFragment(this);
            this.mCameraAccessor.registerStorageStateChangedListener(this.mStorageStateChangedListener);
            Storage storage = this.mCameraAccessor.getStorage();
            if (storage != null) {
                storage.addStorageStateListener((MemoryView) viewInflate.findViewById(C1007R.id.memory_value));
                this.mStoreCompletedListener.setFragment(this);
                storage.registerStoreCompletedListener(this.mStoreCompletedListener);
            }
        }
        if (activity instanceof PreviewRequestable) {
            this.mPreviewRequestable = (PreviewRequestable) activity;
        }
        if (activity instanceof SystemEventNotifier) {
            SystemEventNotifier systemEventNotifier = (SystemEventNotifier) activity;
            this.mSystemEventNotifier = systemEventNotifier;
            systemEventNotifier.registerSystemEventListener((BatteryTextView) viewInflate.findViewById(C1007R.id.batt_value));
        }
        if (activity instanceof UpdateDisplayMonitor) {
            UpdateDisplayMonitor updateDisplayMonitor = (UpdateDisplayMonitor) activity;
            this.mUpdateDisplayMonitor = updateDisplayMonitor;
            updateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.audio_level_widget));
            this.mUpdateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.spirit_level));
            this.mUpdateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.batt_value));
            this.mUpdateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.memory_value));
        }
        if (activity instanceof RecordButtonEventNotifier) {
            this.mRecordButtonEventNotifier = (RecordButtonEventNotifier) activity;
            this.mRecordButtonEventListener.setFragment(this);
            this.mRecordButtonEventNotifier.registerRecordButtonEventListener(this.mRecordButtonEventListener);
        }
        if (activity instanceof RecordingFileSizeMonitor) {
            this.mRecordingFileSizeMonitor = (RecordingFileSizeMonitor) activity;
            this.mRecordingFileSizeMonitor.registerRecordingFileSizeChangedListener((MemoryView) viewInflate.findViewById(C1007R.id.memory_value));
        }
        if (activity instanceof Messageable) {
            Messageable messageable = (Messageable) activity;
            this.mMessageable = messageable;
            messageable.registerMessageDialogListener(this.mMessageDialogListener);
        }
        if (activity instanceof KeyEventNotifier) {
            this.mKeyEventNotifier = (KeyEventNotifier) activity;
            this.mKeyEventListener.setFragment(this);
            this.mKeyEventNotifier.registerKeyEventListener(this.mKeyEventListener);
        }
        if (getFragmentManager() != null) {
            getFragmentManager().registerFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks, false);
        }
        AudioDeviceManager.getInstance().registerAudioRecordListener((AudioDeviceManager.AudioRecorderListener) viewInflate.findViewById(C1007R.id.audio_level_widget));
        AudioDeviceManager.getInstance().registerAudioResourceChangedListener(this.mAudioResourceChangedListener);
        CinemaSettings.getInstance().registerCinemaSettingChangedListener(this.mCinemaSettingChangedListener, this.mHandler);
        viewInflate.findViewById(C1007R.id.global_menu).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.1
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                ControlFrameFragment.this.showSettingDialog(new GlobalMenuDialog());
            }
        });
        if (getContext() != null && getContext().getResources().getDisplayMetrics().densityDpi > 420) {
            layoutParams = new TableRow.LayoutParams(0, getResources().getDimensionPixelSize(C1007R.dimen.f199x256b4bca));
        } else {
            layoutParams = new TableRow.LayoutParams(0, getResources().getDimensionPixelSize(C1007R.dimen.f200x719e23f0));
        }
        layoutParams.weight = 1.0f;
        viewInflate.findViewById(C1007R.id.resolution_view).setLayoutParams(layoutParams);
        viewInflate.findViewById(C1007R.id.fps_view).setLayoutParams(layoutParams);
        viewInflate.findViewById(C1007R.id.resolution_view).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.2
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                if ((ControlFrameFragment.this.mProjectInfo == null || !StorageUtil.isStorageMounted(ControlFrameFragment.this.getContext(), ControlFrameFragment.this.mProjectInfo.getStorageType())) && (ControlFrameFragment.this.mProjectInfo == null || (!ControlFrameFragment.this.isInternalProject() && !StorageUtil.isStorageMounted(ControlFrameFragment.this.getContext(), ControlFrameFragment.this.mProjectInfo.getStorageType())))) {
                    ControlFrameFragment.this.showMessageDialog(DialogId.UNAVAILABLE_CHANGE_SETTINGS_DUE_TO_UNMOUNTED_SD);
                } else if (ControlFrameFragment.this.canChangeProjectSettings()) {
                    ControlFrameFragment.this.showSettingDialog(ResolutionSettingDialog.newInstance(UserSettingKey.VIDEO_SIZE, ControlFrameFragment.this.mProjectInfo.getStorageType()));
                } else {
                    ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_PROJECT_SETTING_DUE_TO_AFTER_REC);
                }
            }
        });
        viewInflate.findViewById(C1007R.id.fps_view).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.3
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                if ((ControlFrameFragment.this.mProjectInfo == null || !StorageUtil.isStorageMounted(ControlFrameFragment.this.getContext(), ControlFrameFragment.this.mProjectInfo.getStorageType())) && (ControlFrameFragment.this.mProjectInfo == null || (!ControlFrameFragment.this.isInternalProject() && !StorageUtil.isStorageMounted(ControlFrameFragment.this.getContext(), ControlFrameFragment.this.mProjectInfo.getStorageType())))) {
                    ControlFrameFragment.this.showMessageDialog(DialogId.UNAVAILABLE_CHANGE_SETTINGS_DUE_TO_UNMOUNTED_SD);
                } else if (ControlFrameFragment.this.canChangeProjectSettings()) {
                    ControlFrameFragment.this.showSettingDialog(FpsSettingDialog.newInstance(UserSettingKey.FPS, ControlFrameFragment.this.mProjectInfo.getStorageType()));
                } else {
                    ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_PROJECT_SETTING_DUE_TO_AFTER_REC);
                }
            }
        });
        View viewFindViewById = viewInflate.findViewById(C1007R.id.capture_fps_view);
        if (viewFindViewById != null) {
            if (PlatformCapability.isHighSpeedVideoSupported(VideoSize.values())) {
                viewFindViewById.setVisibility(0);
                viewFindViewById.setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.4
                    @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
                    public void onClickEvent(View view) {
                        VideoSize videoSize = (VideoSize) ControlFrameFragment.this.mUserSettings.get(UserSettingKey.VIDEO_SIZE);
                        if ((ControlFrameFragment.this.isInternalProject() || !RecordingProfile.isHighBitrateForSDcard(videoSize, CaptureFps.CAPTURE_FPS_120)) && UserSettingKey.CAPTURE_FPS.isSelectable()) {
                            ControlFrameFragment.this.showSettingDialog(CaptureFpsSettingDialog.newInstance(UserSettingKey.CAPTURE_FPS));
                            return;
                        }
                        if (!ControlFrameFragment.this.isInternalProject() && RecordingProfile.isHighBitrateForSDcard(videoSize, CaptureFps.CAPTURE_FPS_120)) {
                            ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_FPS_DUE_TO_RECORDING_SD_CARD);
                            return;
                        }
                        if (ControlFrameFragment.this.mUserSettings.get(UserSettingKey.FPS) == Fps.FPS_119_88) {
                            ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_FPS_DUE_TO_PROJECT_FPS_120);
                        } else if (ControlFrameFragment.this.canChangeProjectSettings()) {
                            ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING);
                        } else {
                            ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING_AFTER_REC);
                        }
                    }
                });
            } else {
                viewFindViewById.setVisibility(8);
            }
        }
        viewInflate.findViewById(C1007R.id.look_view).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.5
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                ControlFrameFragment.this.showOtherSettingDialog(UserSettingKey.LOOK);
            }
        });
        viewInflate.findViewById(C1007R.id.lens_view).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.6
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                if (!ControlFrameFragment.this.canSwitchCameraWithCurrentProjectFps()) {
                    if (ControlFrameFragment.this.canChangeProjectSettings()) {
                        ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_PROJECT_FPS_SETTING);
                        return;
                    } else {
                        ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_PROJECT_FPS_SETTING_AFTER_REC);
                        return;
                    }
                }
                if (!ControlFrameFragment.this.canSwitchCameraWithCurrentCaptureFps()) {
                    ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_FPS_SETTING);
                } else {
                    ControlFrameFragment.this.showSettingDialog(LensSettingDialog.newInstance(UserSettingKey.LENS));
                }
            }
        });
        SettingsButton settingsButton = (SettingsButton) viewInflate.findViewById(C1007R.id.iris_view);
        if (settingsButton != null) {
            settingsButton.setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.7
                @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
                public void onClickEvent(View view) {
                    if (UserSettingKey.IRIS.isSelectable()) {
                        ControlFrameFragment.this.showOtherSettingDialog(UserSettingKey.IRIS);
                    } else {
                        ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_IRIS_SETTING_IN_CURRENT_LENS);
                    }
                }
            });
        }
        viewInflate.findViewById(C1007R.id.iso_view).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.8
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                ControlFrameFragment.this.showSettingDialog(ExposureSettingDialog.newInstance(UserSettingKey.ISO));
            }
        });
        viewInflate.findViewById(C1007R.id.wb_view).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.9
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                ControlFrameFragment.this.showSettingDialog(WhiteBalanceSettingDialog.newInstance(UserSettingKey.WHITE_BALANCE));
            }
        });
        viewInflate.findViewById(C1007R.id.shutter_view).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.10
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                ControlFrameFragment.this.showSettingDialog(ExposureSettingDialog.newInstance(UserSettingKey.SHUTTER_SPEED));
            }
        });
        viewInflate.findViewById(C1007R.id.focus_view).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.11
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                ControlFrameFragment.this.showSettingDialog(FocusSettingDialog.newInstance());
            }
        });
        ((ClipBillboardView) viewInflate.findViewById(C1007R.id.view_clip_billboard)).setOnClickListener(new ClipBillboardView.BillboardClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.12
            @Override // com.sonymobile.cinemapro.view.widget.ClipBillboardView.BillboardClickListener
            public void onClipClick(Uri uri, ArrayList<Uri> arrayList, String str, StorageType storageType, String str2) {
                if (isClickValid()) {
                    ArchiveIntents.startPlayerActivity(ControlFrameFragment.this.getActivity(), uri, arrayList, str, storageType, ClipBillboardView.ORDER, str2, ((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_ACCEPT_CTA_PRIVACY_POLICY)).booleanValue());
                }
            }

            @Override // com.sonymobile.cinemapro.view.widget.ClipBillboardView.BillboardClickListener
            public void onAllClipsClick(String str, StorageType storageType) {
                if (isClickValid()) {
                    ArchiveIntents.startProjectActivity(ControlFrameFragment.this.getActivity(), str, storageType);
                }
            }

            private boolean isClickValid() {
                return ControlFrameFragment.this.mCameraAccessor.isPreviewStateReady() && !ControlFrameFragment.this.isCapturing() && ControlFrameFragment.this.isResumed();
            }
        });
        viewInflate.findViewById(C1007R.id.grab).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.13
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            public void onClickEvent(View view) {
                if (ControlFrameFragment.this.mCameraAccessor != null) {
                    CameraAccessor.CaptureAvailableState captureAvailableStateCheckGrabAvailable = ControlFrameFragment.this.mCameraAccessor.checkGrabAvailable();
                    if (captureAvailableStateCheckGrabAvailable.isAvailable() && !ControlFrameFragment.this.isHidden()) {
                        ControlFrameFragment.this.mCaptureCallback.setFragment(ControlFrameFragment.this);
                        ControlFrameFragment.this.mCameraAccessor.requestCapture(ControlFrameFragment.this.mCaptureCallback);
                        ResearchUtil.getInstance().setCaptureTrigger(Event.CaptureTrigger.SW_BUTTON.toString());
                        ResearchUtil.getInstance().sendGrabEvent();
                        return;
                    }
                    ControlFrameFragment.this.showCaptureUnavailableDialog(captureAvailableStateCheckGrabAvailable);
                }
            }
        });
        viewInflate.findViewById(C1007R.id.audio_level_widget).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.14
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            void onClickEvent(View view) {
                if (view.isEnabled()) {
                    ControlFrameFragment.this.showSettingDialog(new AudioLevelSettingDialog());
                } else {
                    ControlFrameFragment.this.showMessageDialog(DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_FPS_SETTING);
                }
            }
        });
        viewInflate.findViewById(C1007R.id.disp).setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.15
            @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
            void onClickEvent(View view) {
                Disp disp = (Disp) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_DISP);
                Disp nextDisp = ControlFrameFragment.this.getNextDisp(disp);
                CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_DISP, nextDisp);
                ResearchUtil.getInstance().sendChangeDispEvent(Event.Disp.DISP.toString(), disp, nextDisp, Event.ChangeLocation.MENU);
            }
        });
        return viewInflate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Disp getNextDisp(Disp disp) {
        int i = C122318.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp[disp.ordinal()];
        if (i == 1) {
            return Disp.OFF;
        }
        if (i == 2) {
            return Disp.ON;
        }
        return Disp.ON;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Peaking getNextPeaking(Peaking peaking) {
        int i = C122318.f293xdb74baf7[peaking.ordinal()];
        if (i == 1) {
            return Peaking.OFF;
        }
        if (i == 2) {
            return Peaking.ON;
        }
        return Peaking.OFF;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setMenuListClickable(boolean z) {
        View view = getView();
        if (view == null) {
            return;
        }
        View[] viewArr = {view.findViewById(C1007R.id.global_menu), view.findViewById(C1007R.id.resolution_view), view.findViewById(C1007R.id.fps_view), view.findViewById(C1007R.id.look_view), view.findViewById(C1007R.id.capture_fps_view), view.findViewById(C1007R.id.lens_view), view.findViewById(C1007R.id.iris_view), view.findViewById(C1007R.id.iso_view), view.findViewById(C1007R.id.wb_view), view.findViewById(C1007R.id.shutter_view), view.findViewById(C1007R.id.focus_view)};
        for (int i = 0; i < 11; i++) {
            View view2 = viewArr[i];
            if (view2 != null) {
                view2.setClickable(z);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setOtherViewsClickable(boolean z) {
        View view = getView();
        if (view == null) {
            return;
        }
        View[] viewArr = {view.findViewById(C1007R.id.all_clips), view.findViewById(C1007R.id.view_clip_billboard), view.findViewById(C1007R.id.audio_level_widget), view.findViewById(C1007R.id.disp), view.findViewById(C1007R.id.grab)};
        for (int i = 0; i < 5; i++) {
            View view2 = viewArr[i];
            if (view2 != null) {
                view2.setClickable(z);
            }
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            this.mUserSettings = cameraAccessor.getUserSettings();
        }
        if (this.mUserSettings == null) {
            if (getFragmentManager() != null) {
                getFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss();
            }
        } else if (this.mSystemEventNotifier != null) {
            this.mSystemEventListener.setFragment(this);
            this.mSystemEventNotifier.registerSystemEventListener(this.mSystemEventListener);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        applyProjectSettingsToView(getView());
        applySettingsValueToViews();
        setClipThumbnail(getView());
        updateStorageInfo(getView());
        updateMic(getView());
        updatePeaking(getView());
        focusToRecButton();
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this.mUserSettings = null;
        this.mSettingValueChangedListener.setFragment(null);
        this.mSystemEventListener.setFragment(null);
        this.mStoreCompletedListener.setFragment(null);
        this.mRecordButtonEventListener.setFragment(null);
        this.mCaptureCallback.setFragment(null);
        this.mKeyEventListener.setFragment(null);
        this.mStorageStateChangedListener.setFragment(null);
        View view = getView();
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.unregisterSettingValueChangedListener(this.mSettingValueChangedListener);
            this.mCameraAccessor.unregisterAwbLockStateChangedListener(this.mAwbLockStateChangedListener);
            Storage storage = this.mCameraAccessor.getStorage();
            if (storage != null) {
                storage.unregisterStoreCompletedListener(this.mStoreCompletedListener);
                if (view != null) {
                    storage.removeStorageStateListener((MemoryView) view.findViewById(C1007R.id.memory_value));
                }
            }
            this.mCameraAccessor.unregisterProjectInfoListener(this.mProjectInfoListener);
            this.mCameraAccessor.unregisterStorageStateChangedListener(this.mStorageStateChangedListener);
        }
        SystemEventNotifier systemEventNotifier = this.mSystemEventNotifier;
        if (systemEventNotifier != null) {
            systemEventNotifier.unregisterSystemEventListener(this.mSystemEventListener);
            if (view != null) {
                this.mSystemEventNotifier.unregisterSystemEventListener((BatteryTextView) view.findViewById(C1007R.id.batt_value));
            }
            this.mSystemEventNotifier = null;
        }
        UpdateDisplayMonitor updateDisplayMonitor = this.mUpdateDisplayMonitor;
        if (updateDisplayMonitor != null) {
            if (view != null) {
                updateDisplayMonitor.unregisterUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) view.findViewById(C1007R.id.audio_level_widget));
                this.mUpdateDisplayMonitor.unregisterUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) view.findViewById(C1007R.id.spirit_level));
                this.mUpdateDisplayMonitor.unregisterUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) view.findViewById(C1007R.id.batt_value));
                this.mUpdateDisplayMonitor.unregisterUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) view.findViewById(C1007R.id.memory_value));
            }
            this.mUpdateDisplayMonitor = null;
        }
        RecordButtonEventNotifier recordButtonEventNotifier = this.mRecordButtonEventNotifier;
        if (recordButtonEventNotifier != null) {
            recordButtonEventNotifier.unregisterRecordButtonEventListener(this.mRecordButtonEventListener);
            this.mRecordButtonEventNotifier = null;
        }
        RecordingFileSizeMonitor recordingFileSizeMonitor = this.mRecordingFileSizeMonitor;
        if (recordingFileSizeMonitor != null) {
            if (view != null) {
                recordingFileSizeMonitor.unregisterRecordingFileSizeChangedListener((MemoryView) view.findViewById(C1007R.id.memory_value));
            }
            this.mRecordingFileSizeMonitor = null;
        }
        Messageable messageable = this.mMessageable;
        if (messageable != null) {
            messageable.unregisterMessageDialogListener(this.mMessageDialogListener);
            this.mMessageable = null;
        }
        KeyEventNotifier keyEventNotifier = this.mKeyEventNotifier;
        if (keyEventNotifier != null) {
            keyEventNotifier.unregisterKeyEventListener(this.mKeyEventListener);
            this.mKeyEventNotifier = null;
        }
        if (view != null) {
            AudioDeviceManager.getInstance().unregisterAudioRecordListener((AudioDeviceManager.AudioRecorderListener) view.findViewById(C1007R.id.audio_level_widget));
            AudioDeviceManager.getInstance().unregisterAudioResourceChangedListener(this.mAudioResourceChangedListener);
        }
        if (getFragmentManager() != null) {
            getFragmentManager().unregisterFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks);
        }
        CinemaSettings.getInstance().unregisterCinemaSettingChangedListener(this.mCinemaSettingChangedListener);
        this.mCameraAccessor = null;
        this.mPreviewRequestable = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void focusToRecButton() {
        View viewFindViewById;
        View view = getView();
        if (view == null || (viewFindViewById = view.findViewById(C1007R.id.rec_button_container)) == null) {
            return;
        }
        viewFindViewById.requestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean handleRecordButtonReleased() {
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor == null) {
            return true;
        }
        CameraAccessor.CaptureAvailableState captureAvailableStateCheckRecordingAvailable = cameraAccessor.checkRecordingAvailable();
        if (captureAvailableStateCheckRecordingAvailable.isAvailable() && isRecordingEnabled()) {
            CamLog.m77d("requestStartRecording");
            PerfLog.RECORDING_BUTTON_TAP.transit();
            ResearchUtil.getInstance().setIsDialogShown(isDialogOpened());
            closeSettingDialog();
            PreviewRequestable previewRequestable = this.mPreviewRequestable;
            if (previewRequestable != null) {
                previewRequestable.requestScaleUpAnimation();
            }
            disableFragment();
            return true;
        }
        showCaptureUnavailableDialog(captureAvailableStateCheckRecordingAvailable);
        handleRecordButtonCanceled();
        return true;
    }

    public void disableFragment() {
        getFragmentManager().beginTransaction().hide(this).commitAllowingStateLoss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showOtherSettingDialog(UserSettingKey userSettingKey) {
        showSettingDialog(PickerSettingDialog.newInstance(userSettingKey));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showSettingDialog(Fragment fragment) {
        FragmentManager fragmentManager = getFragmentManager();
        if (fragmentManager == null || isDialogOpened()) {
            return;
        }
        FragmentTransaction fragmentTransactionBeginTransaction = fragmentManager.beginTransaction();
        fragmentTransactionBeginTransaction.add(C1007R.id.entire_setting_dialog, fragment, BaseDialog.TAG_SETTING_DIALOG);
        fragmentTransactionBeginTransaction.commit();
    }

    private void closeSettingDialog() {
        FragmentManager supportFragmentManager = getActivity().getSupportFragmentManager();
        for (Fragment fragment : supportFragmentManager.getFragments()) {
            if (BaseDialog.TAG_SETTING_DIALOG.equals(fragment.getTag())) {
                supportFragmentManager.beginTransaction().remove(fragment).commit();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMessageDialog(DialogId dialogId) {
        Messageable messageable = this.mMessageable;
        if (messageable != null) {
            messageable.requestShowDialog(dialogId);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showCaptureUnavailableDialog(CameraAccessor.CaptureAvailableState captureAvailableState) {
        switch (C122318.f292xd58068d6[captureAvailableState.ordinal()]) {
            case 1:
                showMessageDialog(DialogId.MEMORY_FULL);
                break;
            case 2:
                showMessageDialog(DialogId.MEMORY_FULL_SD);
                break;
            case 3:
                showMessageDialog(DialogId.UNMOUNTED_SD);
                break;
            case 4:
                showMessageDialog(DialogId.MAX_CLIP_NUMBER_REACHED_FOR_RECORDING);
                break;
            case 5:
                showMessageDialog(DialogId.MAX_CLIP_NUMBER_REACHED_FOR_CAPTURE);
                break;
            case 6:
            case 7:
                showMessageDialog(DialogId.MEMORY_UNAVAILABLE);
                break;
            case 8:
                showMessageDialog(DialogId.UNABLE_TO_TAKE_GRAB_DUE_TO_PEAKING);
                break;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applySettingsValueToViews() {
        updateSettingButton(UserSettingKey.VIDEO_HDR);
        updateSettingButton(UserSettingKey.VIDEO_CODEC);
        updateSettingButton(UserSettingKey.VIDEO_SIZE);
        updateSettingButton(UserSettingKey.FPS);
        updateSettingButton(UserSettingKey.CAPTURE_FPS);
        updateSettingButton(UserSettingKey.LOOK);
        updateSettingButton(UserSettingKey.LENS);
        updateSettingButton(UserSettingKey.WHITE_BALANCE);
        updateSettingButton(UserSettingKey.FOCUS_RANGE);
        updateSettingButton(UserSettingKey.ISO);
        updateSettingButton(UserSettingKey.SHUTTER_SPEED);
        updateSettingButton(UserSettingKey.IRIS);
        updateSettingButton(UserSettingKey.PEAKING);
    }

    private void updateSettingButton(UserSettingKey userSettingKey) {
        switch (C122318.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()]) {
            case 1:
                updateSettingButton(userSettingKey, -1, C1007R.id.hdr_value);
                break;
            case 2:
                updateSettingButton(userSettingKey, -1, C1007R.id.format_value);
                break;
            case 3:
                updateSettingButton(userSettingKey, C1007R.id.resolution_view, C1007R.id.resolution_value);
                break;
            case 4:
                updateSettingButton(userSettingKey, C1007R.id.fps_view, C1007R.id.fps_value);
                break;
            case 5:
                updateSettingButton(userSettingKey, C1007R.id.capture_fps_view, C1007R.id.capture_fps_value);
                break;
            case 6:
                updateSettingButton(userSettingKey, C1007R.id.look_view, C1007R.id.look_value);
                break;
            case 7:
                updateSettingButton(userSettingKey, C1007R.id.lens_view, C1007R.id.lens_value);
                break;
            case 8:
                updateSettingButton(userSettingKey, C1007R.id.wb_view, C1007R.id.wb_value);
                break;
            case 9:
                updateSettingButton(userSettingKey, C1007R.id.focus_view, C1007R.id.focus_value);
                break;
            case 10:
                updateSettingButton(userSettingKey, C1007R.id.iso_view, C1007R.id.iso_value);
                break;
            case 11:
                updateSettingButton(userSettingKey, C1007R.id.shutter_view, C1007R.id.shutter_value);
                break;
            case 12:
                updateSettingButton(userSettingKey, C1007R.id.iris_view, C1007R.id.iris_value);
                break;
            case 13:
                updateSettingButton(userSettingKey, -1, C1007R.id.peaking_value);
                break;
        }
    }

    private void updateSettingButton(UserSettingKey userSettingKey, int i, int i2) {
        UserSettings userSettings;
        int longStringResId;
        SettingsButton settingsButton;
        if (getView() == null || (userSettings = this.mUserSettings) == null) {
            return;
        }
        UserSettingValue userSettingValue = userSettings.get(userSettingKey);
        if (i != -1 && (settingsButton = (SettingsButton) getView().findViewById(i)) != null) {
            int i3 = C122318.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()];
            boolean z = true;
            if (i3 == 3 || i3 == 4) {
                settingsButton.setTextColorEnabled(canChangeProjectSettings() && userSettingKey.isSelectable());
            } else if (i3 == 5) {
                VideoSize videoSize = (VideoSize) this.mUserSettings.get(UserSettingKey.VIDEO_SIZE);
                if (!userSettingKey.isSelectable() || (!isInternalProject() && RecordingProfile.isHighBitrateForSDcard(videoSize, CaptureFps.CAPTURE_FPS_120))) {
                    z = false;
                }
                settingsButton.setTextColorEnabled(z);
            } else if (i3 == 7) {
                settingsButton.setTextColorEnabled(canSwitchCameraWithCurrentCaptureFps());
            } else if (i3 == 8) {
                settingsButton.setContentDescription(getString(C1007R.string.cinema_rec_accessibility_wb_txt) + getString(UserSettingResource.getContentDescriptionResId(userSettingValue)));
                settingsButton.setEnabled(userSettingKey.isSelectable());
            } else if (i3 == 12) {
                settingsButton.setTextColorEnabled(userSettingKey.isSelectable());
            } else {
                settingsButton.setEnabled(userSettingKey.isSelectable());
            }
        }
        TextView textView = (TextView) getView().findViewById(i2);
        if (textView != null) {
            switch (userSettingKey) {
                case LOOK:
                    View viewFindViewById = getView().findViewById(C1007R.id.capture_fps_view);
                    if (viewFindViewById != null && viewFindViewById.getVisibility() == 0) {
                        longStringResId = UserSettingResource.getShortStringResId(userSettingValue);
                    } else {
                        longStringResId = UserSettingResource.getLongStringResId(userSettingValue);
                    }
                    textView.setText(longStringResId);
                    break;
                case LENS:
                    textView.setContentDescription(((Lens) userSettingValue).getFocalLengthContentDescription(getContext()));
                    textView.setText(UserSettingResource.getShortStringResId(userSettingValue));
                    break;
                case WHITE_BALANCE:
                    textView.setText((userSettingValue == WhiteBalance.AUTO && this.mCameraAccessor.isAwbLocked()) ? C1007R.string.cinema_rec_1st_value_wb_lock_txt : UserSettingResource.getShortStringResId(userSettingValue));
                    break;
                case FOCUS_RANGE:
                    textView.setText(!userSettingKey.isSelectable() ? C1007R.string.cinema_rec_1st_value_focus_fixed_txt : UserSettingResource.getShortStringResId(userSettingValue));
                    break;
                case ISO:
                default:
                    textView.setText(UserSettingResource.getShortStringResId(userSettingValue));
                    break;
                case SHUTTER_SPEED:
                    textView.setText(Float.toString(((ShutterSpeed) userSettingValue).getShutterSpeedValue()));
                    break;
            }
        }
    }

    private void applyProjectSettingsToView(View view) {
        if (view == null || this.mProjectInfo == null) {
            return;
        }
        ((TextView) view.findViewById(C1007R.id.project_name)).setText(this.mProjectInfo.getProjectName());
        setClipId(view);
        MemoryView memoryView = (MemoryView) view.findViewById(C1007R.id.memory_value);
        Storage storage = this.mCameraAccessor.getStorage();
        if (memoryView != null && storage != null) {
            memoryView.updateMemoryType(this.mProjectInfo.getStorageType(), storage.getRemainStorage(this.mProjectInfo.getStorageType()));
        }
        applySettingsValueToViews();
        if (canChangeProjectSettings() && UserSettingKey.VIDEO_SIZE.isSelectable()) {
            ResearchUtil.getInstance().sendCreateProjectEvent(Event.CreateProjectAction.CREATE, this.mProjectInfo.getStorageType());
        } else {
            ResearchUtil.getInstance().sendCreateProjectEvent(Event.CreateProjectAction.LOAD, this.mProjectInfo.getStorageType());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean canChangeProjectSettings() {
        if (DebugParameterUtils.INSTANCE.isChangeProjectSettingEnabled(getContext())) {
            return true;
        }
        ProjectInfo projectInfo = this.mProjectInfo;
        return (projectInfo == null || projectInfo.getLastClipId() != 0 || this.mProjectInfo.hasScreenGrab()) ? false : true;
    }

    private void setClipId(View view) {
        TextView textView;
        if (view == null || (textView = (TextView) view.findViewById(C1007R.id.clip_value)) == null) {
            return;
        }
        int lastClipId = this.mProjectInfo.getLastClipId();
        int i = 999;
        if (lastClipId >= 999) {
            textView.setTextColor(getResources().getColor(C1007R.color.cinema_pro_text_color_red, null));
        } else {
            i = lastClipId + 1;
            textView.setTextColor(getResources().getColor(C1007R.color.cinema_pro_text_color_primary, null));
        }
        textView.setText(String.format(Locale.US, "%03d", Integer.valueOf(i)));
    }

    private void setClipThumbnail(View view) {
        if (getContext() == null || view == null) {
            return;
        }
        ClipBillboardView clipBillboardView = (ClipBillboardView) view.findViewById(C1007R.id.view_clip_billboard);
        ProjectInfo projectInfo = this.mProjectInfo;
        if (projectInfo == null) {
            clipBillboardView.reset();
        } else {
            clipBillboardView.load(projectInfo.getStorageType(), this.mProjectInfo.getProjectName());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateStorageInfo(View view) {
        if (view == null) {
            return;
        }
        MemoryView memoryView = (MemoryView) view.findViewById(C1007R.id.memory_value);
        memoryView.setRemainingMemoryFormatType((RemainingMemoryFormat) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT));
        memoryView.onRecordingFileSizeChanged(this.mCameraAccessor.getMinRecordingFileSize());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateMic(View view) {
        if (view == null) {
            return;
        }
        TextView textView = (TextView) view.findViewById(C1007R.id.mic_value);
        if (AudioDeviceManager.getInstance().isExternalMicConnected()) {
            textView.setText(C1007R.string.cinema_rec_1st_value_mic_external_mic_txt);
        } else if (CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_MIC) == Mic.LR) {
            textView.setText(C1007R.string.cinema_rec_1st_value_mic_lr_txt);
        } else {
            textView.setText(C1007R.string.cinema_rec_1st_value_mic_rear_txt);
        }
    }

    private void updatePeaking(View view) {
        if (view != null && PlatformCapability.isPeakingSupported(CameraInfoUtil.getCameraId((CapturingMode) this.mUserSettings.get(UserSettingKey.CAPTURING_MODE)))) {
            final View viewFindViewById = view.findViewById(C1007R.id.grab);
            final ImageView imageView = (ImageView) view.findViewById(C1007R.id.grab_image);
            final TextView textView = (TextView) view.findViewById(C1007R.id.grab_text);
            if (Peaking.ON.equals(this.mUserSettings.get(UserSettingKey.PEAKING))) {
                viewFindViewById.setActivated(false);
                imageView.setActivated(false);
                textView.setAlpha(0.4f);
            } else {
                viewFindViewById.setActivated(true);
                imageView.setActivated(true);
                textView.setAlpha(1.0f);
            }
            View viewFindViewById2 = view.findViewById(C1007R.id.peaking_area);
            final TextView textView2 = (TextView) view.findViewById(C1007R.id.peaking_value);
            viewFindViewById2.setVisibility(0);
            viewFindViewById2.setOnClickListener(new OnClickListenerImpl(this) { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.17
                @Override // com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.OnClickListenerImpl
                void onClickEvent(View view2) {
                    Peaking peaking = (Peaking) ControlFrameFragment.this.mUserSettings.get(UserSettingKey.PEAKING);
                    Peaking nextPeaking = ControlFrameFragment.this.getNextPeaking(peaking);
                    textView2.setText(UserSettingResource.getShortStringResId(nextPeaking));
                    ControlFrameFragment.this.mUserSettings.set(nextPeaking);
                    if (Peaking.ON.equals(nextPeaking)) {
                        viewFindViewById.setActivated(false);
                        imageView.setActivated(false);
                        textView.setAlpha(0.4f);
                    } else {
                        viewFindViewById.setActivated(true);
                        imageView.setActivated(true);
                        textView.setAlpha(1.0f);
                    }
                    ResearchUtil.getInstance().setSettingsValue(peaking, nextPeaking, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateThermalAlertVisibility(SystemEventNotifier.ThermalState thermalState) {
        View viewFindViewById;
        View view = getView();
        if (view == null || (viewFindViewById = view.findViewById(C1007R.id.thermal_alert)) == null) {
            return;
        }
        viewFindViewById.setVisibility((thermalState == SystemEventNotifier.ThermalState.CRITICAL || thermalState == SystemEventNotifier.ThermalState.WARNING || thermalState == SystemEventNotifier.ThermalState.WARNING_EXTRA) ? 0 : 8);
    }

    private void addSettingView(View view) {
        if (view == null) {
            return;
        }
        TableLayout tableLayout = (TableLayout) view.findViewById(C1007R.id.clip_setting);
        TableRow tableRow = new TableRow(getContext());
        TableRow.LayoutParams layoutParams = new TableRow.LayoutParams(-1, -2);
        tableRow.setLayoutParams(layoutParams);
        List<View> settingButtonList = getSettingButtonList();
        for (int i = 0; i < settingButtonList.size(); i++) {
            View view2 = settingButtonList.get(i);
            setSettingButtonLayout(view2, i % 2 != 0);
            tableRow.addView(view2);
            if (tableRow.getChildCount() == 2) {
                tableLayout.addView(tableRow);
                if (i != settingButtonList.size() - 1) {
                    tableRow = new TableRow(getContext());
                    tableRow.setLayoutParams(layoutParams);
                }
            }
        }
    }

    private List<View> getSettingButtonList() {
        LinkedList linkedList = new LinkedList();
        linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_look, (ViewGroup) null));
        linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_capture_fps, (ViewGroup) null));
        linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_lens, (ViewGroup) null));
        if (isApertureSettingSupported()) {
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_iris, (ViewGroup) null));
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_wb, (ViewGroup) null));
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_iso, (ViewGroup) null));
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_focus, (ViewGroup) null));
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_shutter, (ViewGroup) null));
        } else {
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_iso, (ViewGroup) null));
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_wb, (ViewGroup) null));
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_shutter, (ViewGroup) null));
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_focus, (ViewGroup) null));
        }
        if (linkedList.size() % 2 != 0) {
            linkedList.add(LayoutInflater.from(getContext()).inflate(C1007R.layout.view_settings_space, (ViewGroup) null));
        }
        return linkedList;
    }

    private void setSettingButtonLayout(View view, boolean z) {
        TableRow.LayoutParams layoutParams;
        if (getContext() != null && getContext().getResources().getDisplayMetrics().densityDpi > 420) {
            layoutParams = new TableRow.LayoutParams(0, getResources().getDimensionPixelSize(C1007R.dimen.f201x1d62cb43));
        } else {
            layoutParams = new TableRow.LayoutParams(0, getResources().getDimensionPixelSize(C1007R.dimen.f202x9c3945d7));
        }
        layoutParams.weight = 1.0f;
        if (z) {
            layoutParams.setMarginStart(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_setting_frame_divider_width));
        }
        layoutParams.topMargin = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_setting_frame_divider_width);
        view.setLayoutParams(layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateLayout(View view) {
        if (view == null) {
            return;
        }
        ConstraintLayout constraintLayout = (ConstraintLayout) view.findViewById(C1007R.id.entire_setting_dialog);
        ConstraintSet constraintSet = new ConstraintSet();
        int i = C122318.f295xb81fbeb2[((RecordButtonPosition) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION)).ordinal()];
        if (i == 1) {
            constraintSet.clone(constraintLayout.getContext(), C1007R.layout.fragment_control_lower);
        } else if (i == 2) {
            constraintSet.clone(constraintLayout.getContext(), C1007R.layout.fragment_control_upper);
        }
        constraintSet.applyTo(constraintLayout);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onStoreCompleted() {
        setClipThumbnail(getView());
        applyProjectSettingsToView(getView());
    }

    private boolean isDialogOpened() {
        return getActivity().getSupportFragmentManager().findFragmentByTag(BaseDialog.TAG_SETTING_DIALOG) != null;
    }

    private boolean isRecordingEnabled() {
        BaseDialog baseDialog = (BaseDialog) getActivity().getSupportFragmentManager().findFragmentByTag(BaseDialog.TAG_SETTING_DIALOG);
        if (baseDialog != null) {
            return baseDialog.isRecordingEnabled();
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isCapturing() {
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor == null) {
            return false;
        }
        return cameraAccessor.checkGrabAvailable() == CameraAccessor.CaptureAvailableState.UNAVAILABLE_CAPTURING || this.mCameraAccessor.checkRecordingAvailable() == CameraAccessor.CaptureAvailableState.UNAVAILABLE_CAPTURING;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onCaptureFinished() {
        applyProjectSettingsToView(getView());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onProjectLoadStarted() {
        this.mProjectInfo = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onProjectLoadCompleted(ProjectInfo projectInfo) {
        if (this.mProjectInfo == null) {
            this.mProjectInfo = new ProjectInfo();
        }
        this.mProjectInfo.copyFrom(projectInfo);
        applyProjectSettingsToView(getView());
        applySettingsValueToViews();
        setClipThumbnail(getView());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onProjectUpdated(ProjectInfo projectInfo) {
        ProjectInfo projectInfo2 = this.mProjectInfo;
        if (projectInfo2 == null) {
            return;
        }
        projectInfo2.copyFrom(projectInfo);
        applyProjectSettingsToView(getView());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onStorageUnmounted() {
        this.mProjectInfo = null;
        applySettingsValueToViews();
        setClipThumbnail(getView());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean canSwitchCameraWithCurrentCaptureFps() {
        return Lens.getFpsSupportedOptions(((CaptureFps) this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), VideoSize.getOptions(((Lens) this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode())).length > 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean canSwitchCameraWithCurrentProjectFps() {
        return Lens.getFpsSupportedOptions(((Fps) this.mUserSettings.get(UserSettingKey.FPS)).getFpsIntValue(), VideoSize.getOptions(((Lens) this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode())).length > 1;
    }

    private static boolean isApertureSettingSupported() {
        List<Float> supportedApertures;
        for (CapturingMode capturingMode : CapturingMode.values()) {
            if (CameraInfoUtil.isCapturingModeSupported(capturingMode) && (supportedApertures = PlatformCapability.getSupportedApertures(CameraInfoUtil.getCameraId(capturingMode))) != null && supportedApertures.size() > 1) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isInternalProject() {
        ProjectInfo projectInfo = this.mProjectInfo;
        return projectInfo != null && projectInfo.getStorageType() == StorageType.INTERNAL;
    }

    private static abstract class OnClickListenerImpl implements View.OnClickListener {
        private ControlFrameFragment mFragment;

        abstract void onClickEvent(View view);

        private OnClickListenerImpl(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (!this.mFragment.mCameraAccessor.isPreviewStateReady() || this.mFragment.isCapturing()) {
                return;
            }
            onClickEvent(view);
        }
    }

    private static class SystemEventListenerImpl implements SystemEventNotifier.SystemEventListener {
        private ControlFrameFragment mFragment;

        @Override // com.sonymobile.cinemapro.SystemEventNotifier.SystemEventListener
        public void onBatteryStateChanged(SystemEventNotifier.BatteryState batteryState, int i) {
        }

        private SystemEventListenerImpl() {
        }

        void setFragment(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.SystemEventNotifier.SystemEventListener
        public void onThermalStateChanged(SystemEventNotifier.ThermalState thermalState) {
            ControlFrameFragment controlFrameFragment = this.mFragment;
            if (controlFrameFragment != null) {
                controlFrameFragment.updateThermalAlertVisibility(thermalState);
            }
        }
    }

    private static class SettingValueChangedListenerImpl implements CameraAccessor.SettingValueChangedListener {
        private ControlFrameFragment mFragment;

        private SettingValueChangedListenerImpl() {
        }

        void setFragment(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.SettingValueChangedListener
        public void onSettingChanged(UserSettingValue userSettingValue) {
            ControlFrameFragment controlFrameFragment = this.mFragment;
            if (controlFrameFragment != null) {
                controlFrameFragment.applySettingsValueToViews();
            }
        }
    }

    private static class StoreCompletedListenerImpl implements Storage.OnStoreCompletedListener {
        private ControlFrameFragment mFragment;

        private StoreCompletedListenerImpl() {
        }

        void setFragment(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // com.sonyericsson.cameracommon.storage.Storage.OnStoreCompletedListener
        public void onStoreCompleted(Uri uri, SavingRequest savingRequest, StorageType storageType) {
            if (this.mFragment != null) {
                new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.StoreCompletedListenerImpl.1
                    @Override // java.lang.Runnable
                    public void run() {
                        StoreCompletedListenerImpl.this.mFragment.onStoreCompleted();
                    }
                });
            }
        }

        @Override // com.sonyericsson.cameracommon.storage.Storage.OnStoreCompletedListener
        public void onStoreFailed(Uri uri, SavingRequest savingRequest, int i) {
            CamLog.m77d("Failed to store video or capture.");
        }
    }

    private static class RecordButtonEventListenerImpl implements RecordButtonEventNotifier.RecordButtonEventListener {
        private ControlFrameFragment mFragment;

        private RecordButtonEventListenerImpl() {
        }

        void setFragment(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.RecordButtonEventNotifier.RecordButtonEventListener
        public void onRecordButtonEvent(RecordControlFrameFragment.RecordButtonState recordButtonState) {
            ControlFrameFragment controlFrameFragment = this.mFragment;
            if (controlFrameFragment != null) {
                if (controlFrameFragment.mCameraAccessor.isPreviewStateReady() && !this.mFragment.isCapturing()) {
                    int i = C122318.f296x9dea6bd0[recordButtonState.ordinal()];
                    if (i == 1) {
                        this.mFragment.handleRecordButtonPressed();
                        return;
                    } else if (i == 2) {
                        this.mFragment.handleRecordButtonReleased();
                        return;
                    } else {
                        if (i != 3) {
                            return;
                        }
                        this.mFragment.handleRecordButtonCanceled();
                        return;
                    }
                }
                this.mFragment.handleRecordButtonCanceled();
            }
        }
    }

    private static class CaptureCallbackImpl implements CameraAccessor.CaptureCallback {
        private ControlFrameFragment mFragment;

        private CaptureCallbackImpl() {
        }

        void setFragment(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.CaptureCallback
        public void onCaptureCompleted() {
            finish();
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.CaptureCallback
        public void onCaptureFailed() {
            CamLog.m77d("Failed to capture.");
            finish();
        }

        private void finish() {
            ControlFrameFragment controlFrameFragment = this.mFragment;
            if (controlFrameFragment != null) {
                controlFrameFragment.onCaptureFinished();
            }
        }
    }

    private static class AwbLockStateChangedListenerImpl implements CameraAccessor.AwbLockStateChangedListener {
        private ControlFrameFragment mFragment;

        private AwbLockStateChangedListenerImpl() {
        }

        void setFragment(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.AwbLockStateChangedListener
        public void onAwbLockStateChanged() {
            ControlFrameFragment controlFrameFragment = this.mFragment;
            if (controlFrameFragment != null) {
                controlFrameFragment.applySettingsValueToViews();
            }
        }
    }

    private static class ProjectInfoListenerImpl implements CameraAccessor.ProjectInfoListener {
        private ControlFrameFragment mFragment;

        private ProjectInfoListenerImpl() {
        }

        void setFragment(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.ProjectInfoListener
        public void onProjectLoadStarted() {
            if (this.mFragment != null) {
                CamLog.m77d("Project loading.");
                this.mFragment.onProjectLoadStarted();
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.ProjectInfoListener
        public void onProjectLoadCompleted(ProjectInfo projectInfo) {
            if (this.mFragment != null) {
                CamLog.m77d("New project information : " + projectInfo);
                this.mFragment.onProjectLoadCompleted(projectInfo);
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.ProjectInfoListener
        public void onProjectUpdated(ProjectInfo projectInfo) {
            if (this.mFragment != null) {
                CamLog.m77d("Update project information : " + projectInfo);
                this.mFragment.onProjectUpdated(projectInfo);
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.ProjectInfoListener
        public void onProjectLoadFailed() {
            CamLog.m77d("Project update is failed.");
        }
    }

    private static class StorageStateChangedListenerImpl implements CameraAccessor.StorageStateChangedListener {
        private ControlFrameFragment mFragment;

        private StorageStateChangedListenerImpl() {
        }

        void setFragment(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.StorageStateChangedListener
        public void onStorageUnmounted() {
            ControlFrameFragment controlFrameFragment = this.mFragment;
            if (controlFrameFragment != null) {
                controlFrameFragment.onStorageUnmounted();
            }
        }
    }

    private class CinemaSettingChangedListenerImpl implements CinemaSettings.CinemaSettingChangedListener {
        private CinemaSettingChangedListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.setting.CinemaSettings.CinemaSettingChangedListener
        public <T> void onSettingChanged(CinemaSettingKeys.Key<T> key, T t) {
            if (key == CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION) {
                ControlFrameFragment controlFrameFragment = ControlFrameFragment.this;
                controlFrameFragment.updateLayout(controlFrameFragment.getView());
            } else if (key == CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT) {
                ControlFrameFragment controlFrameFragment2 = ControlFrameFragment.this;
                controlFrameFragment2.updateStorageInfo(controlFrameFragment2.getView());
            } else if (key == CinemaSettingKeys.KEY_MIC) {
                ControlFrameFragment controlFrameFragment3 = ControlFrameFragment.this;
                controlFrameFragment3.updateMic(controlFrameFragment3.getView());
            }
        }
    }

    private class MessageDialogListenerImpl implements Messageable.MessageDialogListener {
        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onDismiss(MessageDialogRequest messageDialogRequest) {
        }

        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onOpened(MessageDialogRequest messageDialogRequest) {
        }

        private MessageDialogListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onClick(MessageDialogRequest messageDialogRequest, int i) {
            int i2 = C122318.$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[messageDialogRequest.mDialogId.ordinal()];
            if ((i2 == 1 || i2 == 2 || i2 == 3) && i == -2) {
                ControlFrameFragment.this.mCameraAccessor.requestProjectPickerActivity();
            }
        }
    }

    private class AudioResourceChangedListenerImpl implements AudioDeviceManager.AudioResourceChangedListener {
        private AudioResourceChangedListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.recorder.AudioDeviceManager.AudioResourceChangedListener
        public void onAudioResourceChanged() {
            ControlFrameFragment.this.getActivity().runOnUiThread(new Runnable() { // from class: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment.AudioResourceChangedListenerImpl.1
                @Override // java.lang.Runnable
                public void run() {
                    ControlFrameFragment.this.updateMic(ControlFrameFragment.this.getView());
                }
            });
        }
    }

    private boolean consumeKeyGrab(KeyEvent keyEvent) {
        CameraAccessor cameraAccessor;
        if (keyEvent.getAction() != 0 || keyEvent.getRepeatCount() != 0 || (cameraAccessor = this.mCameraAccessor) == null) {
            return true;
        }
        CameraAccessor.CaptureAvailableState captureAvailableStateCheckGrabAvailable = cameraAccessor.checkGrabAvailable();
        if (captureAvailableStateCheckGrabAvailable.isAvailable() && isRecordingEnabled()) {
            closeSettingDialog();
            this.mCaptureCallback.setFragment(this);
            this.mCameraAccessor.requestCapture(this.mCaptureCallback);
            ResearchUtil.getInstance().sendGrabEvent();
            return true;
        }
        showCaptureUnavailableDialog(captureAvailableStateCheckGrabAvailable);
        return true;
    }

    private boolean consumeKeyMaualFocus(KeyEvent keyEvent) {
        if (keyEvent.getRepeatCount() == 0 && keyEvent.getAction() == 0) {
            FragmentManager supportFragmentManager = getActivity().getSupportFragmentManager();
            Fragment fragmentFindFragmentByTag = supportFragmentManager.findFragmentByTag(BaseDialog.TAG_SETTING_DIALOG);
            if (fragmentFindFragmentByTag != null) {
                if (((BaseDialog) fragmentFindFragmentByTag).isEnabled() && !(fragmentFindFragmentByTag instanceof FocusSettingDialog)) {
                    FragmentTransaction fragmentTransactionBeginTransaction = supportFragmentManager.beginTransaction();
                    fragmentTransactionBeginTransaction.replace(C1007R.id.entire_setting_dialog, FocusSettingDialog.newInstance(), BaseDialog.TAG_SETTING_DIALOG);
                    fragmentTransactionBeginTransaction.commit();
                }
            } else {
                showSettingDialog(FocusSettingDialog.newInstance());
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.fragment.ControlFrameFragment$18 */
    static /* synthetic */ class C122318 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$CameraAccessor$CaptureAvailableState */
        static final /* synthetic */ int[] f292xd58068d6;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking */
        static final /* synthetic */ int[] f293xdb74baf7;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode */
        static final /* synthetic */ int[] f294x8860e312;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition */
        static final /* synthetic */ int[] f295xb81fbeb2;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState */
        static final /* synthetic */ int[] f296x9dea6bd0;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId;

        static {
            int[] iArr = new int[KeyEventTranslator.TranslatedKeyCode.values().length];
            f294x8860e312 = iArr;
            try {
                iArr[KeyEventTranslator.TranslatedKeyCode.GRAB.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f294x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_UP.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f294x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_DOWN.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            int[] iArr2 = new int[DialogId.values().length];
            $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId = iArr2;
            try {
                iArr2[DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING_AFTER_REC.ordinal()] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_PROJECT_FPS_SETTING_AFTER_REC.ordinal()] = 2;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_PROJECT_SETTING_DUE_TO_AFTER_REC.ordinal()] = 3;
            } catch (NoSuchFieldError unused6) {
            }
            int[] iArr3 = new int[RecordControlFrameFragment.RecordButtonState.values().length];
            f296x9dea6bd0 = iArr3;
            try {
                iArr3[RecordControlFrameFragment.RecordButtonState.PRESSED.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f296x9dea6bd0[RecordControlFrameFragment.RecordButtonState.RELEASED.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f296x9dea6bd0[RecordControlFrameFragment.RecordButtonState.CANCELED.ordinal()] = 3;
            } catch (NoSuchFieldError unused9) {
            }
            int[] iArr4 = new int[RecordButtonPosition.values().length];
            f295xb81fbeb2 = iArr4;
            try {
                iArr4[RecordButtonPosition.LOWER.ordinal()] = 1;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f295xb81fbeb2[RecordButtonPosition.UPPER.ordinal()] = 2;
            } catch (NoSuchFieldError unused11) {
            }
            int[] iArr5 = new int[UserSettingKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey = iArr5;
            try {
                iArr5[UserSettingKey.VIDEO_HDR.ordinal()] = 1;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_CODEC.ordinal()] = 2;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_SIZE.ordinal()] = 3;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FPS.ordinal()] = 4;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.CAPTURE_FPS.ordinal()] = 5;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.LOOK.ordinal()] = 6;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.LENS.ordinal()] = 7;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.WHITE_BALANCE.ordinal()] = 8;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FOCUS_RANGE.ordinal()] = 9;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.ISO.ordinal()] = 10;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.SHUTTER_SPEED.ordinal()] = 11;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.IRIS.ordinal()] = 12;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.PEAKING.ordinal()] = 13;
            } catch (NoSuchFieldError unused24) {
            }
            int[] iArr6 = new int[CameraAccessor.CaptureAvailableState.values().length];
            f292xd58068d6 = iArr6;
            try {
                iArr6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_INTERNAL_STORAGE_FULL.ordinal()] = 1;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                f292xd58068d6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_SD_STORAGE_FULL.ordinal()] = 2;
            } catch (NoSuchFieldError unused26) {
            }
            try {
                f292xd58068d6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_SD_STORAGE_REMOVED.ordinal()] = 3;
            } catch (NoSuchFieldError unused27) {
            }
            try {
                f292xd58068d6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_CLIP_MAX_RECORD.ordinal()] = 4;
            } catch (NoSuchFieldError unused28) {
            }
            try {
                f292xd58068d6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_CLIP_MAX_GRAB.ordinal()] = 5;
            } catch (NoSuchFieldError unused29) {
            }
            try {
                f292xd58068d6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_INTERNAL_STORAGE_REMOVED.ordinal()] = 6;
            } catch (NoSuchFieldError unused30) {
            }
            try {
                f292xd58068d6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_UNKNOWN.ordinal()] = 7;
            } catch (NoSuchFieldError unused31) {
            }
            try {
                f292xd58068d6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_PEAKING_ON.ordinal()] = 8;
            } catch (NoSuchFieldError unused32) {
            }
            try {
                f292xd58068d6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_CAPTURE_PREPARING.ordinal()] = 9;
            } catch (NoSuchFieldError unused33) {
            }
            try {
                f292xd58068d6[CameraAccessor.CaptureAvailableState.UNAVAILABLE_CAPTURING.ordinal()] = 10;
            } catch (NoSuchFieldError unused34) {
            }
            int[] iArr7 = new int[Peaking.values().length];
            f293xdb74baf7 = iArr7;
            try {
                iArr7[Peaking.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused35) {
            }
            try {
                f293xdb74baf7[Peaking.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused36) {
            }
            int[] iArr8 = new int[Disp.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp = iArr8;
            try {
                iArr8[Disp.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused37) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp[Disp.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused38) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean notifyKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
        int i = C122318.f294x8860e312[translatedKeyCode.ordinal()];
        if (i == 1) {
            return consumeKeyGrab(keyEvent);
        }
        if (i == 2 || i == 3) {
            return consumeKeyMaualFocus(keyEvent);
        }
        return false;
    }

    private static class KeyEventListenerImpl implements KeyEventNotifier.KeyEventListener {
        private ControlFrameFragment mFragment;

        private KeyEventListenerImpl() {
        }

        void setFragment(ControlFrameFragment controlFrameFragment) {
            this.mFragment = controlFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.KeyEventNotifier.KeyEventListener
        public boolean onKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
            ControlFrameFragment controlFrameFragment = this.mFragment;
            if (controlFrameFragment == null || controlFrameFragment.isHidden() || !this.mFragment.mCameraAccessor.isPreviewStateReady() || this.mFragment.isCapturing()) {
                return false;
            }
            return this.mFragment.notifyKeyEvent(translatedKeyCode, keyEvent);
        }
    }
}
