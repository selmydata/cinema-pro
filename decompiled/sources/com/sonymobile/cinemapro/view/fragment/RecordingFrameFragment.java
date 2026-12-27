package com.sonymobile.cinemapro.view.fragment;

import android.os.Bundle;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Checkable;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.ConstraintSet;
import androidx.core.view.KeyEventDispatcher;
import androidx.fragment.app.Fragment;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.KeyEventNotifier;
import com.sonymobile.cinemapro.Messageable;
import com.sonymobile.cinemapro.PreviewRequestable;
import com.sonymobile.cinemapro.RecordButtonEventNotifier;
import com.sonymobile.cinemapro.SystemEventNotifier;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.FocusMode;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.Peaking;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.controller.FocusMovingController;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import com.sonymobile.cinemapro.recorder.AudioDeviceManager;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.setting.parameters.Disp;
import com.sonymobile.cinemapro.setting.parameters.FocusSpeed;
import com.sonymobile.cinemapro.setting.parameters.Mic;
import com.sonymobile.cinemapro.setting.parameters.RecordButtonPosition;
import com.sonymobile.cinemapro.setting.parameters.RemainingMemoryFormat;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import com.sonymobile.cinemapro.view.messagedialog.MessageDialogRequest;
import com.sonymobile.cinemapro.view.toast.ToastView;
import com.sonymobile.cinemapro.view.widget.BatteryTextView;
import com.sonymobile.cinemapro.view.widget.CheckableImageButton;
import com.sonymobile.cinemapro.view.widget.FocusSliderView;
import com.sonymobile.cinemapro.view.widget.IsoSettingView;
import com.sonymobile.cinemapro.view.widget.MemoryView;
import com.sonymobile.cinemapro.view.widget.PressButton;
import com.sonymobile.cinemapro.view.widget.TimeCodeTextView;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class RecordingFrameFragment extends Fragment {
    private CameraAccessor mCameraAccessor;
    private FocusMovingController.FocusMovingControlListener mFocusMovingControlListener;
    private FocusMovingController mFocusMovingController;
    private LinearLayout mFocusPage;
    private FocusSliderView mFocusRange;
    private boolean mIsFocusingByVolumeKey;
    private LinearLayout mIsoPage;
    private IsoSettingView mIsoSetting;
    private KeyEventNotifier mKeyEventNotifier;
    private Messageable mMessageable;
    private PreviewRequestable mPreviewRequestable;
    private ProjectInfo mProjectInfo;
    private RecordButtonEventNotifier mRecordButtonEventNotifier;
    private SystemEventNotifier mSystemEventNotifier;
    private UpdateDisplayMonitor mUpdateDisplayMonitor;
    private UserSettings mUserSettings;
    private final RecordingEventListenerImpl mRecordingEventListener = new RecordingEventListenerImpl();
    private final SystemEventListenerImpl mSystemEventListener = new SystemEventListenerImpl();
    private final RecordButtonEventListenerImpl mRecordButtonEventListener = new RecordButtonEventListenerImpl();
    private final MessageDialogListenerImpl mMessageDialogListener = new MessageDialogListenerImpl();
    private final ProjectInfoListenerImpl mProjectInfoListener = new ProjectInfoListenerImpl();
    private final AudioResourceChangedListenerImpl mAudioResourceChangedListener = new AudioResourceChangedListenerImpl(AudioDeviceManager.getInstance().isExternalMicConnected());
    private final SeekBar.OnSeekBarChangeListener mFocusRangeSliderListener = new SeekBar.OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.1
        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
            if (z) {
                RecordingFrameFragment.this.handleFocusRangeChanged(i);
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            RecordingFrameFragment.this.mFocusMovingController.cancel();
            ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.CENTER);
        }
    };
    private final View.OnClickListener mPullFocusButton1stListener = new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.2
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            RecordingFrameFragment.this.mFocusMovingController.startMoveFocus(RecordingFrameFragment.this.mUserSettings.getInt(UserSettingKey.FOCUS_RANGE), RecordingFrameFragment.this.getFocusLabelPosition1st(), RecordingFrameFragment.this.getFocusSpeed(), ((CaptureFps) RecordingFrameFragment.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), RecordingFrameFragment.this.mFocusMovingControlListener);
            ResearchUtil.getInstance().recordPullFocusTimes();
            ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.POS_A);
        }
    };
    private final View.OnClickListener mPullFocusButton2ndListener = new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.3
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            RecordingFrameFragment.this.mFocusMovingController.startMoveFocus(RecordingFrameFragment.this.mUserSettings.getInt(UserSettingKey.FOCUS_RANGE), RecordingFrameFragment.this.getFocusLabelPosition2nd(), RecordingFrameFragment.this.getFocusSpeed(), ((CaptureFps) RecordingFrameFragment.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), RecordingFrameFragment.this.mFocusMovingControlListener);
            ResearchUtil.getInstance().recordPullFocusTimes();
            ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.POS_B);
        }
    };
    private final KeyEventListenerImpl mKeyEventListener = new KeyEventListenerImpl();
    private boolean mIsSensitivitySmoothingModeSupported = false;
    private Event.ChangeLocation mChangeLocation = Event.ChangeLocation.PREVIEW_TAB;

    /* JADX INFO: Access modifiers changed from: private */
    public void handleRecordButtonCanceled() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean handleRecordButtonPressed() {
        return true;
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(C1007R.layout.fragment_recording, (ViewGroup) null);
        updateLayout(viewInflate);
        KeyEventDispatcher.Component activity = getActivity();
        if (activity instanceof CameraAccessor) {
            this.mCameraAccessor = (CameraAccessor) activity;
            this.mRecordingEventListener.setFragment(this);
            this.mCameraAccessor.registerRecordingEventListener(this.mRecordingEventListener);
            this.mProjectInfoListener.setFragment(this);
            this.mCameraAccessor.registerProjectInfoListener(this.mProjectInfoListener);
            Storage storage = this.mCameraAccessor.getStorage();
            if (storage != null) {
                storage.addStorageStateListener((MemoryView) viewInflate.findViewById(C1007R.id.memory_value));
            }
            this.mIsSensitivitySmoothingModeSupported = PlatformCapability.isVideoSensitivitySmoothingModeSupported(CameraInfoUtil.getCameraId(((Lens) this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode()));
        }
        if (activity instanceof PreviewRequestable) {
            this.mPreviewRequestable = (PreviewRequestable) activity;
        }
        if (activity instanceof Messageable) {
            this.mMessageable = (Messageable) activity;
            this.mMessageDialogListener.setFragment(this);
            this.mMessageable.registerMessageDialogListener(this.mMessageDialogListener);
        }
        if (activity instanceof SystemEventNotifier) {
            SystemEventNotifier systemEventNotifier = (SystemEventNotifier) activity;
            this.mSystemEventNotifier = systemEventNotifier;
            systemEventNotifier.registerSystemEventListener((BatteryTextView) viewInflate.findViewById(C1007R.id.batt_value));
        }
        if (activity instanceof UpdateDisplayMonitor) {
            UpdateDisplayMonitor updateDisplayMonitor = (UpdateDisplayMonitor) activity;
            this.mUpdateDisplayMonitor = updateDisplayMonitor;
            updateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.state_record_time));
            this.mUpdateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.audio_level_widget));
            this.mUpdateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.spirit_level));
            this.mUpdateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.batt_value));
            this.mUpdateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) viewInflate.findViewById(C1007R.id.memory_value));
        }
        if (activity instanceof RecordButtonEventNotifier) {
            this.mRecordButtonEventNotifier = (RecordButtonEventNotifier) activity;
            this.mRecordButtonEventListener.setFragment(this);
            this.mRecordButtonEventNotifier.registerRecordButtonEventListener(this.mRecordButtonEventListener);
        }
        if (activity instanceof KeyEventNotifier) {
            this.mKeyEventNotifier = (KeyEventNotifier) activity;
            this.mKeyEventListener.setFragment(this);
            this.mKeyEventNotifier.registerKeyEventListener(this.mKeyEventListener);
        }
        AudioDeviceManager.getInstance().registerAudioRecordListener((AudioDeviceManager.AudioRecorderListener) viewInflate.findViewById(C1007R.id.audio_level_widget));
        AudioDeviceManager.getInstance().registerAudioResourceChangedListener(this.mAudioResourceChangedListener);
        FocusSliderView focusSliderView = (FocusSliderView) viewInflate.findViewById(C1007R.id.focus_range);
        this.mFocusRange = focusSliderView;
        focusSliderView.setOnSeekBarChangeListener(this.mFocusRangeSliderListener);
        this.mFocusRange.setOnPullFocus1stClickListener(this.mPullFocusButton1stListener);
        this.mFocusRange.setOnPullFocus2ndClickListener(this.mPullFocusButton2ndListener);
        this.mFocusRange.setOnFocusFarPressListener(new PressButton.OnPressButtonEventListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.4
            @Override // com.sonymobile.cinemapro.view.widget.PressButton.OnPressButtonEventListener
            public void onPress(View view, boolean z) {
                if (z) {
                    RecordingFrameFragment.this.mFocusMovingController.startMicroAdjustment(RecordingFrameFragment.this.mFocusRange.getFocusProgress(), RecordingFrameFragment.this.mFocusRange.getFocusMin(), ((CaptureFps) RecordingFrameFragment.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), RecordingFrameFragment.this.mFocusMovingControlListener);
                    if (RecordingFrameFragment.this.mIsFocusingByVolumeKey) {
                        ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.VOL_PLUS);
                        return;
                    } else {
                        ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.UP);
                        return;
                    }
                }
                RecordingFrameFragment.this.mFocusMovingController.cancel();
            }

            @Override // com.sonymobile.cinemapro.view.widget.PressButton.OnPressButtonEventListener
            public void onClick(View view) {
                RecordingFrameFragment.this.mFocusMovingController.requestMicroAdjustment(RecordingFrameFragment.this.mFocusRange.getFocusProgress(), RecordingFrameFragment.this.mFocusRange.getFocusMin(), ((CaptureFps) RecordingFrameFragment.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), RecordingFrameFragment.this.mFocusMovingControlListener);
            }
        });
        this.mFocusRange.setOnFocusNearPressListener(new PressButton.OnPressButtonEventListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.5
            @Override // com.sonymobile.cinemapro.view.widget.PressButton.OnPressButtonEventListener
            public void onPress(View view, boolean z) {
                if (z) {
                    RecordingFrameFragment.this.mFocusMovingController.startMicroAdjustment(RecordingFrameFragment.this.mFocusRange.getFocusProgress(), RecordingFrameFragment.this.mFocusRange.getFocusMax(), ((CaptureFps) RecordingFrameFragment.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), RecordingFrameFragment.this.mFocusMovingControlListener);
                    if (RecordingFrameFragment.this.mIsFocusingByVolumeKey) {
                        ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.VOL_MINUS);
                        return;
                    } else {
                        ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.DOWN);
                        return;
                    }
                }
                RecordingFrameFragment.this.mFocusMovingController.cancel();
            }

            @Override // com.sonymobile.cinemapro.view.widget.PressButton.OnPressButtonEventListener
            public void onClick(View view) {
                RecordingFrameFragment.this.mFocusMovingController.requestMicroAdjustment(RecordingFrameFragment.this.mFocusRange.getFocusProgress(), RecordingFrameFragment.this.mFocusRange.getFocusMax(), ((CaptureFps) RecordingFrameFragment.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), RecordingFrameFragment.this.mFocusMovingControlListener);
            }
        });
        setClipId(viewInflate);
        this.mFocusMovingController = new FocusMovingController();
        this.mFocusMovingControlListener = new FocusMovingController.FocusMovingControlListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.6
            @Override // com.sonymobile.cinemapro.controller.FocusMovingController.FocusMovingControlListener
            public void onFocusMoved(int i) {
                RecordingFrameFragment.this.mFocusRange.setFocusProgress(i);
                RecordingFrameFragment.this.handleFocusRangeChanged(i);
            }
        };
        ((CheckableImageButton) viewInflate.findViewById(C1007R.id.flag)).setOnCheckedChangedListener(new CheckableImageButton.OnCheckedChangedListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.7
            @Override // com.sonymobile.cinemapro.view.widget.CheckableImageButton.OnCheckedChangedListener
            public void onCheckedChanged(Checkable checkable, boolean z) {
                ((CheckableImageButton) checkable).setContentDescription(RecordingFrameFragment.this.getString(z ? C1007R.string.cinema_rec_1st_button_markin_delete_txt : C1007R.string.cinema_rec_1st_button_markin_add_txt));
                if (RecordingFrameFragment.this.mCameraAccessor != null) {
                    RecordingFrameFragment.this.mCameraAccessor.setMarkInFlag(z);
                    ResearchUtil.getInstance().updateMarkInFlag(z);
                }
            }
        });
        View viewFindViewById = viewInflate.findViewById(C1007R.id.disp);
        viewFindViewById.setSoundEffectsEnabled(false);
        viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_DISP, RecordingFrameFragment.this.getNextDisp((Disp) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_DISP)));
            }
        });
        LinearLayout linearLayout = (LinearLayout) viewInflate.findViewById(C1007R.id.title_area);
        this.mFocusPage = (LinearLayout) viewInflate.findViewById(C1007R.id.focus_page);
        this.mIsoPage = (LinearLayout) viewInflate.findViewById(C1007R.id.iso_page);
        final View viewFindViewById2 = viewInflate.findViewById(C1007R.id.iso_tab);
        View viewFindViewById3 = viewInflate.findViewById(C1007R.id.recording_iso);
        TextView textView = (TextView) viewFindViewById3.findViewById(C1007R.id.iso_value);
        if (this.mIsSensitivitySmoothingModeSupported) {
            this.mIsoSetting = (IsoSettingView) viewInflate.findViewById(C1007R.id.setting_iso);
            IsoSettingView.IsoSettingViewListener isoSettingViewListener = new IsoSettingView.IsoSettingViewListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.9
                @Override // com.sonymobile.cinemapro.view.widget.IsoSettingView.IsoSettingViewListener
                public void onIsoValueSelected(UserSettingValue userSettingValue, UserSettingValue userSettingValue2, boolean z) {
                    if (RecordingFrameFragment.this.mUserSettings != null) {
                        Event.ChangeLocation changeLocation = RecordingFrameFragment.this.mChangeLocation;
                        if (z) {
                            changeLocation = Event.ChangeLocation.AUTO_BUTTON;
                        }
                        RecordingFrameFragment.this.mUserSettings.set(userSettingValue2);
                        RecordingFrameFragment recordingFrameFragment = RecordingFrameFragment.this;
                        recordingFrameFragment.updateValueText(recordingFrameFragment.mUserSettings.get(UserSettingKey.ISO), C1007R.id.iso_value);
                        ResearchUtil.getInstance().setSettingsValue(userSettingValue, userSettingValue2, Event.ChangeSettingAction.SET, changeLocation);
                    }
                }

                @Override // com.sonymobile.cinemapro.view.widget.IsoSettingView.IsoSettingViewListener
                public void onRequestShowToast(ToastView.MessageType messageType) {
                    if (RecordingFrameFragment.this.mMessageable != null) {
                        RecordingFrameFragment.this.mMessageable.requestShowToast(messageType);
                    }
                }
            };
            this.mIsoSetting.init(this.mCameraAccessor);
            this.mIsoSetting.setIsoSettingViewListener(isoSettingViewListener);
            final View viewFindViewById4 = viewInflate.findViewById(C1007R.id.focus_tab);
            viewFindViewById4.setSelected(true);
            viewFindViewById4.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.10
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (RecordingFrameFragment.this.mFocusPage.getVisibility() == 8 && RecordingFrameFragment.this.mIsoPage.getVisibility() == 0) {
                        viewFindViewById2.setSelected(false);
                        RecordingFrameFragment.this.mIsoPage.setVisibility(8);
                        RecordingFrameFragment.this.mIsoSetting.setIsoView();
                        viewFindViewById4.setSelected(true);
                        RecordingFrameFragment.this.mFocusPage.setVisibility(0);
                    }
                }
            });
            viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.11
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (RecordingFrameFragment.this.mFocusPage.getVisibility() == 0 && RecordingFrameFragment.this.mIsoPage.getVisibility() == 8) {
                        viewFindViewById4.setSelected(false);
                        RecordingFrameFragment.this.mFocusPage.setVisibility(8);
                        viewFindViewById2.setSelected(true);
                        RecordingFrameFragment.this.mIsoPage.setVisibility(0);
                        RecordingFrameFragment.this.mChangeLocation = Event.ChangeLocation.PREVIEW_TAB;
                    }
                }
            });
            viewFindViewById3.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.12
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (RecordingFrameFragment.this.mFocusPage.getVisibility() == 0 && RecordingFrameFragment.this.mIsoPage.getVisibility() == 8) {
                        viewFindViewById4.setSelected(false);
                        RecordingFrameFragment.this.mFocusPage.setVisibility(8);
                        viewFindViewById2.setSelected(true);
                        RecordingFrameFragment.this.mIsoPage.setVisibility(0);
                        RecordingFrameFragment.this.mChangeLocation = Event.ChangeLocation.PREVIEW_FOOTER;
                    }
                }
            });
        } else {
            linearLayout.setVisibility(8);
            viewFindViewById2.setVisibility(8);
            viewFindViewById3.setClickable(false);
            textView.setTextColor(getResources().getColor(C1007R.color.frame_line_stroke_color));
        }
        if (PlatformCapability.isPeakingSupported(CameraInfoUtil.getCameraId((CapturingMode) this.mCameraAccessor.getUserSettings().get(UserSettingKey.CAPTURING_MODE)))) {
            View viewFindViewById5 = viewInflate.findViewById(C1007R.id.recording_peaking);
            final TextView textView2 = (TextView) viewInflate.findViewById(C1007R.id.peaking_value);
            viewFindViewById5.setVisibility(0);
            viewFindViewById5.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment.13
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    Peaking peaking = (Peaking) RecordingFrameFragment.this.mUserSettings.get(UserSettingKey.PEAKING);
                    Peaking nextPeaking = RecordingFrameFragment.this.getNextPeaking(peaking);
                    textView2.setText(UserSettingResource.getShortStringResId(nextPeaking));
                    RecordingFrameFragment.this.mUserSettings.set(nextPeaking);
                    ResearchUtil.getInstance().setSettingsValue(peaking, nextPeaking, Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
                }
            });
        }
        return viewInflate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Disp getNextDisp(Disp disp) {
        int i = C124414.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp[disp.ordinal()];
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
        int i = C124414.f299xdb74baf7[peaking.ordinal()];
        if (i == 1) {
            return Peaking.OFF;
        }
        if (i == 2) {
            return Peaking.ON;
        }
        return Peaking.OFF;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            this.mUserSettings = cameraAccessor.getUserSettings();
        }
        if (this.mSystemEventNotifier != null) {
            this.mSystemEventListener.setFragment(this);
            this.mSystemEventNotifier.registerSystemEventListener(this.mSystemEventListener);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        applySettingsValueToViews();
        applyProjectSettingsToView(getView());
        updateStorageInfo(getView());
        updateMic(getView());
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        this.mFocusMovingController.cancel();
    }

    @Override // androidx.fragment.app.Fragment
    public void onDestroyView() {
        Storage storage;
        super.onDestroyView();
        this.mUserSettings = null;
        this.mRecordingEventListener.setFragment(null);
        this.mSystemEventListener.setFragment(null);
        this.mRecordButtonEventListener.setFragment(null);
        this.mMessageDialogListener.setFragment(null);
        this.mKeyEventListener.setFragment(null);
        KeyEventNotifier keyEventNotifier = this.mKeyEventNotifier;
        if (keyEventNotifier != null) {
            keyEventNotifier.unregisterKeyEventListener(this.mKeyEventListener);
        }
        View view = getView();
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.unregisterRecordingEventListener(this.mRecordingEventListener);
            this.mCameraAccessor.unregisterProjectInfoListener(this.mProjectInfoListener);
            if (this.mIsSensitivitySmoothingModeSupported) {
                this.mIsoSetting.finish();
            }
            if (view != null && (storage = this.mCameraAccessor.getStorage()) != null) {
                storage.removeStorageStateListener((MemoryView) view.findViewById(C1007R.id.memory_value));
            }
            this.mCameraAccessor = null;
        }
        this.mPreviewRequestable = null;
        Messageable messageable = this.mMessageable;
        if (messageable != null) {
            messageable.unregisterMessageDialogListener(this.mMessageDialogListener);
            this.mMessageable = null;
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
                this.mUpdateDisplayMonitor.unregisterUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) view.findViewById(C1007R.id.state_record_time));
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
        if (view != null) {
            AudioDeviceManager.getInstance().unregisterAudioRecordListener((AudioDeviceManager.AudioRecorderListener) view.findViewById(C1007R.id.audio_level_widget));
            AudioDeviceManager.getInstance().unregisterAudioResourceChangedListener(this.mAudioResourceChangedListener);
        }
    }

    private void updateLayout(View view) {
        if (view == null) {
            return;
        }
        ConstraintLayout constraintLayout = (ConstraintLayout) view.findViewById(C1007R.id.entire_setting_dialog);
        ConstraintSet constraintSet = new ConstraintSet();
        int i = C124414.f301xb81fbeb2[((RecordButtonPosition) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION)).ordinal()];
        if (i == 1) {
            constraintSet.load(constraintLayout.getContext(), C1007R.layout.fragment_recording_lower);
        } else if (i == 2) {
            constraintSet.load(constraintLayout.getContext(), C1007R.layout.fragment_recording_upper);
        }
        constraintSet.applyTo(constraintLayout);
    }

    private boolean getFocusLabelEnabled() {
        return ((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getFocusLabelPosition1st() {
        return ((Integer) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_1ST)).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getFocusLabelPosition2nd() {
        return ((Integer) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_2ND)).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float getFocusSpeed() {
        return ((FocusSpeed) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED)).getFocusSpeedValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean handleRecordButtonReleased() {
        if (this.mCameraAccessor == null) {
            return true;
        }
        CamLog.m77d("requestStopRecording");
        if (this.mCameraAccessor.canStopRecording()) {
            this.mCameraAccessor.requestStopRecording();
            PreviewRequestable previewRequestable = this.mPreviewRequestable;
            if (previewRequestable != null) {
                previewRequestable.requestScaleDownAnimation();
            }
            disableFragment();
            return true;
        }
        handleRecordButtonCanceled();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleFocusRangeChanged(int i) {
        UserSettings userSettings = this.mUserSettings;
        if (userSettings != null) {
            userSettings.setInt(UserSettingKey.FOCUS_RANGE, i);
            this.mUserSettings.set(FocusRange.MF);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void disableFragment() {
        getFragmentManager().beginTransaction().hide(this).commitAllowingStateLoss();
    }

    private void applySettingsValueToViews() {
        if (this.mUserSettings == null || getView() == null) {
            return;
        }
        updateValueText(this.mUserSettings.get(UserSettingKey.SHUTTER_SPEED), C1007R.id.shutter_value);
        updateValueText(this.mUserSettings.get(UserSettingKey.ISO), C1007R.id.iso_value);
        updateValueText(this.mUserSettings.get(UserSettingKey.LOOK), C1007R.id.look_value);
        updateValueText(this.mUserSettings.get(UserSettingKey.LENS), C1007R.id.lens_value);
        updateValueText(this.mUserSettings.get(UserSettingKey.PEAKING), C1007R.id.peaking_value);
        FocusSliderView focusSliderView = (FocusSliderView) getView().findViewById(C1007R.id.focus_range);
        if (this.mUserSettings.get(UserSettingKey.FOCUS_MODE) != FocusMode.FIXED) {
            this.mFocusPage.setVisibility(0);
            focusSliderView.setFocusRange((FocusRange) this.mUserSettings.get(UserSettingKey.FOCUS_RANGE), this.mUserSettings.getInt(UserSettingKey.FOCUS_RANGE), getFocusLabelEnabled());
            focusSliderView.setFocusLabelPosition1st(getFocusLabelPosition1st());
            focusSliderView.setFocusLabelPosition2nd(getFocusLabelPosition2nd());
            return;
        }
        focusSliderView.changeFocusRangeDisplay(false, getFocusLabelEnabled());
        this.mFocusPage.setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateValueText(UserSettingValue userSettingValue, int i) {
        TextView textView;
        if (getView() == null || userSettingValue == null || (textView = (TextView) getView().findViewById(i)) == null) {
            return;
        }
        if (userSettingValue instanceof ShutterSpeed) {
            textView.setText(Float.toString(((ShutterSpeed) userSettingValue).getShutterSpeedValue()));
        } else if (userSettingValue instanceof Lens) {
            textView.setText(UserSettingResource.getShortStringResId(userSettingValue));
            textView.setContentDescription(((Lens) userSettingValue).getFocalLengthContentDescription(getContext()));
        } else {
            textView.setText(UserSettingResource.getShortStringResId(userSettingValue));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTimeCode(long j) {
        View view = getView();
        if (view == null) {
            return;
        }
        TimeCodeTextView timeCodeTextView = (TimeCodeTextView) view.findViewById(C1007R.id.state_record_time);
        Fps fps = (Fps) this.mUserSettings.get(UserSettingKey.FPS);
        timeCodeTextView.setTimeCode((long) (j * (((CaptureFps) this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue() / fps.getFpsIntValue())), fps.getFpsIntValue());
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

    private void applyProjectSettingsToView(View view) {
        if (view == null || this.mProjectInfo == null) {
            return;
        }
        MemoryView memoryView = (MemoryView) view.findViewById(C1007R.id.memory_value);
        Storage storage = this.mCameraAccessor.getStorage();
        if (memoryView == null || storage == null) {
            return;
        }
        memoryView.updateMemoryType(this.mProjectInfo.getStorageType(), storage.getRemainStorage(this.mProjectInfo.getStorageType()));
    }

    private boolean consumeKeyMaualFocus(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
        FocusSliderView focusSliderView;
        if (this.mUserSettings.get(UserSettingKey.FOCUS_RANGE) != FocusRange.AF && (focusSliderView = this.mFocusRange) != null && focusSliderView.getVisibility() == 0) {
            int i = C124414.f300x8860e312[translatedKeyCode.ordinal()];
            if (i != 1) {
                if (i == 2) {
                    if (keyEvent.getAction() == 0) {
                        if (keyEvent.getRepeatCount() == 0) {
                            this.mIsFocusingByVolumeKey = true;
                            this.mFocusRange.setFocusNearPressed(true);
                        }
                    } else {
                        this.mIsFocusingByVolumeKey = false;
                        this.mFocusRange.setFocusNearPressed(false);
                    }
                }
            } else if (keyEvent.getAction() == 0) {
                if (keyEvent.getRepeatCount() == 0) {
                    this.mIsFocusingByVolumeKey = true;
                    this.mFocusRange.setFocusFarPressed(true);
                }
            } else {
                this.mIsFocusingByVolumeKey = false;
                this.mFocusRange.setFocusFarPressed(false);
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean notifyKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
        int i = C124414.f300x8860e312[translatedKeyCode.ordinal()];
        if (i == 1 || i == 2) {
            return consumeKeyMaualFocus(translatedKeyCode, keyEvent);
        }
        return false;
    }

    private void setClipId(View view) {
        if (view == null || this.mProjectInfo == null) {
            return;
        }
        ((TextView) view.findViewById(C1007R.id.clip_value)).setText(String.format(Locale.US, "%03d", Integer.valueOf(this.mProjectInfo.getLastClipId())));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onProjectLoadCompleted(ProjectInfo projectInfo) {
        if (this.mProjectInfo == null) {
            this.mProjectInfo = new ProjectInfo();
        }
        this.mProjectInfo.copyFrom(projectInfo);
        setClipId(getView());
        applyProjectSettingsToView(getView());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onProjectUpdated(ProjectInfo projectInfo) {
        ProjectInfo projectInfo2 = this.mProjectInfo;
        if (projectInfo2 == null) {
            return;
        }
        projectInfo2.copyFrom(projectInfo);
        setClipId(getView());
    }

    private static class SystemEventListenerImpl implements SystemEventNotifier.SystemEventListener {
        private RecordingFrameFragment mFragment;

        @Override // com.sonymobile.cinemapro.SystemEventNotifier.SystemEventListener
        public void onBatteryStateChanged(SystemEventNotifier.BatteryState batteryState, int i) {
        }

        private SystemEventListenerImpl() {
        }

        void setFragment(RecordingFrameFragment recordingFrameFragment) {
            this.mFragment = recordingFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.SystemEventNotifier.SystemEventListener
        public void onThermalStateChanged(SystemEventNotifier.ThermalState thermalState) {
            RecordingFrameFragment recordingFrameFragment = this.mFragment;
            if (recordingFrameFragment != null) {
                recordingFrameFragment.updateThermalAlertVisibility(thermalState);
            }
        }
    }

    private static class RecordingEventListenerImpl implements CameraAccessor.RecordingEventListener {
        private RecordingFrameFragment mFragment;

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onStartRecording() {
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onStopRecording() {
        }

        private RecordingEventListenerImpl() {
        }

        void setFragment(RecordingFrameFragment recordingFrameFragment) {
            this.mFragment = recordingFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onRecordingProgressChanged(long j) {
            CamLog.m77d("onRecordingProgressChanged: progress=" + j);
            RecordingFrameFragment recordingFrameFragment = this.mFragment;
            if (recordingFrameFragment != null) {
                recordingFrameFragment.updateTimeCode(j);
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onRecordingFailed() {
            CamLog.m77d("onRecordingFailed");
            RecordingFrameFragment recordingFrameFragment = this.mFragment;
            if (recordingFrameFragment != null) {
                recordingFrameFragment.disableFragment();
                if (this.mFragment.mPreviewRequestable != null) {
                    this.mFragment.mPreviewRequestable.requestScaleDownAnimation();
                }
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onMaxDurationReached() {
            CamLog.m77d("onMaxDurationReached");
            RecordingFrameFragment recordingFrameFragment = this.mFragment;
            if (recordingFrameFragment != null) {
                recordingFrameFragment.disableFragment();
                if (this.mFragment.mPreviewRequestable != null) {
                    this.mFragment.mPreviewRequestable.requestScaleDownAnimation();
                }
            }
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.RecordingEventListener
        public void onMaxFileSizeReached() {
            CamLog.m77d("onMaxFileSizeReached");
            RecordingFrameFragment recordingFrameFragment = this.mFragment;
            if (recordingFrameFragment != null) {
                recordingFrameFragment.disableFragment();
                if (this.mFragment.mPreviewRequestable != null) {
                    this.mFragment.mPreviewRequestable.requestScaleDownAnimation();
                }
            }
        }
    }

    private static class RecordButtonEventListenerImpl implements RecordButtonEventNotifier.RecordButtonEventListener {
        private RecordingFrameFragment mFragment;

        private RecordButtonEventListenerImpl() {
        }

        void setFragment(RecordingFrameFragment recordingFrameFragment) {
            this.mFragment = recordingFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.RecordButtonEventNotifier.RecordButtonEventListener
        public void onRecordButtonEvent(RecordControlFrameFragment.RecordButtonState recordButtonState) {
            if (this.mFragment != null) {
                int i = C124414.f302x9dea6bd0[recordButtonState.ordinal()];
                if (i == 1) {
                    this.mFragment.handleRecordButtonPressed();
                } else if (i == 2) {
                    this.mFragment.handleRecordButtonReleased();
                } else {
                    if (i != 3) {
                        return;
                    }
                    this.mFragment.handleRecordButtonCanceled();
                }
            }
        }
    }

    private static class MessageDialogListenerImpl implements Messageable.MessageDialogListener {
        private RecordingFrameFragment mFragment;

        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onClick(MessageDialogRequest messageDialogRequest, int i) {
        }

        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onDismiss(MessageDialogRequest messageDialogRequest) {
        }

        private MessageDialogListenerImpl() {
        }

        void setFragment(RecordingFrameFragment recordingFrameFragment) {
            this.mFragment = recordingFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onOpened(MessageDialogRequest messageDialogRequest) {
            RecordingFrameFragment recordingFrameFragment;
            int i = C124414.$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[messageDialogRequest.mDialogId.ordinal()];
            if ((i != 1 && i != 2 && i != 3) || (recordingFrameFragment = this.mFragment) == null || recordingFrameFragment.mPreviewRequestable == null) {
                return;
            }
            this.mFragment.mPreviewRequestable.requestScaleDownAnimation();
            this.mFragment.disableFragment();
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.fragment.RecordingFrameFragment$14 */
    static /* synthetic */ class C124414 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$Peaking */
        static final /* synthetic */ int[] f299xdb74baf7;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode */
        static final /* synthetic */ int[] f300x8860e312;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$setting$parameters$RecordButtonPosition */
        static final /* synthetic */ int[] f301xb81fbeb2;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$view$fragment$RecordControlFrameFragment$RecordButtonState */
        static final /* synthetic */ int[] f302x9dea6bd0;
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId;

        static {
            int[] iArr = new int[DialogId.values().length];
            $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId = iArr;
            try {
                iArr[DialogId.MEMORY_FULL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MEMORY_FULL_SD.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MEMORY_UNAVAILABLE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            int[] iArr2 = new int[RecordControlFrameFragment.RecordButtonState.values().length];
            f302x9dea6bd0 = iArr2;
            try {
                iArr2[RecordControlFrameFragment.RecordButtonState.PRESSED.ordinal()] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f302x9dea6bd0[RecordControlFrameFragment.RecordButtonState.RELEASED.ordinal()] = 2;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f302x9dea6bd0[RecordControlFrameFragment.RecordButtonState.CANCELED.ordinal()] = 3;
            } catch (NoSuchFieldError unused6) {
            }
            int[] iArr3 = new int[KeyEventTranslator.TranslatedKeyCode.values().length];
            f300x8860e312 = iArr3;
            try {
                iArr3[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_UP.ordinal()] = 1;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f300x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_DOWN.ordinal()] = 2;
            } catch (NoSuchFieldError unused8) {
            }
            int[] iArr4 = new int[RecordButtonPosition.values().length];
            f301xb81fbeb2 = iArr4;
            try {
                iArr4[RecordButtonPosition.LOWER.ordinal()] = 1;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f301xb81fbeb2[RecordButtonPosition.UPPER.ordinal()] = 2;
            } catch (NoSuchFieldError unused10) {
            }
            int[] iArr5 = new int[Peaking.values().length];
            f299xdb74baf7 = iArr5;
            try {
                iArr5[Peaking.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f299xdb74baf7[Peaking.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused12) {
            }
            int[] iArr6 = new int[Disp.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp = iArr6;
            try {
                iArr6[Disp.ON.ordinal()] = 1;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Disp[Disp.OFF.ordinal()] = 2;
            } catch (NoSuchFieldError unused14) {
            }
        }
    }

    private static class ProjectInfoListenerImpl implements CameraAccessor.ProjectInfoListener {
        private RecordingFrameFragment mFragment;

        @Override // com.sonymobile.cinemapro.CameraAccessor.ProjectInfoListener
        public void onProjectLoadFailed() {
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.ProjectInfoListener
        public void onProjectLoadStarted() {
        }

        private ProjectInfoListenerImpl() {
        }

        void setFragment(RecordingFrameFragment recordingFrameFragment) {
            this.mFragment = recordingFrameFragment;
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
    }

    private void updateStorageInfo(View view) {
        if (view == null) {
            return;
        }
        MemoryView memoryView = (MemoryView) view.findViewById(C1007R.id.memory_value);
        memoryView.setRemainingMemoryFormatType((RemainingMemoryFormat) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT));
        memoryView.onRecordingFileSizeChanged(this.mCameraAccessor.getMinRecordingFileSize());
    }

    private static class KeyEventListenerImpl implements KeyEventNotifier.KeyEventListener {
        private RecordingFrameFragment mFragment;

        private KeyEventListenerImpl() {
        }

        void setFragment(RecordingFrameFragment recordingFrameFragment) {
            this.mFragment = recordingFrameFragment;
        }

        @Override // com.sonymobile.cinemapro.KeyEventNotifier.KeyEventListener
        public boolean onKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
            RecordingFrameFragment recordingFrameFragment = this.mFragment;
            if (recordingFrameFragment == null || recordingFrameFragment.isHidden() || !this.mFragment.mCameraAccessor.isPreviewStateReady()) {
                return false;
            }
            return this.mFragment.notifyKeyEvent(translatedKeyCode, keyEvent);
        }
    }

    private class AudioResourceChangedListenerImpl implements AudioDeviceManager.AudioResourceChangedListener {
        private boolean mIsExternalMic;

        AudioResourceChangedListenerImpl(boolean z) {
            this.mIsExternalMic = z;
        }

        @Override // com.sonymobile.cinemapro.recorder.AudioDeviceManager.AudioResourceChangedListener
        public void onAudioResourceChanged() {
            if (this.mIsExternalMic) {
                TextView textView = (TextView) RecordingFrameFragment.this.getView().findViewById(C1007R.id.mic_value);
                if (!AudioDeviceManager.getInstance().isExternalMicConnected()) {
                    textView.setText(C1007R.string.cinema_rec_1st_value_mic_lr_txt);
                } else {
                    textView.setText(C1007R.string.cinema_rec_1st_value_mic_external_mic_txt);
                }
            }
        }
    }

    private void updateMic(View view) {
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
}
