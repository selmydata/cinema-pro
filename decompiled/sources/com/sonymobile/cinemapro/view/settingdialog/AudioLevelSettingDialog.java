package com.sonymobile.cinemapro.view.settingdialog;

import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.view.KeyEventDispatcher;
import androidx.fragment.app.FragmentActivity;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.SettingInfoActivity;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import com.sonymobile.cinemapro.controller.launcher.ApplicationLauncher;
import com.sonymobile.cinemapro.recorder.AudioDeviceManager;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.parameters.AudioLevel;
import com.sonymobile.cinemapro.setting.parameters.CinemaSettingResource;
import com.sonymobile.cinemapro.setting.parameters.Mic;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import com.sonymobile.cinemapro.view.tutorial.TutorialType;
import com.sonymobile.cinemapro.view.widget.DrumPicker;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class AudioLevelSettingDialog extends PickerSettingDialog {
    private static final int PICKER_ROW_COUNT = 3;
    private final AudioResourceChangedListenerImpl mAudioResourceChangedListener = new AudioResourceChangedListenerImpl();
    private UpdateDisplayMonitor mUpdateDisplayMonitor;
    private AudioLevel[] mValues;

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected int getTitleId() {
        return C1007R.string.cinema_rec_2nd_title_audio_txt;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewOnCreateView = super.onCreateView(layoutInflater, viewGroup, bundle);
        if (viewOnCreateView != null) {
            ((DrumPicker) viewOnCreateView.findViewById(C1007R.id.number_picker)).setRowCount(3);
            setAudioLevelMeter(viewOnCreateView);
            AudioDeviceManager.getInstance().registerAudioResourceChangedListener(this.mAudioResourceChangedListener);
        }
        return viewOnCreateView;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        View view = getView();
        if (view != null) {
            UpdateDisplayMonitor updateDisplayMonitor = this.mUpdateDisplayMonitor;
            if (updateDisplayMonitor != null) {
                updateDisplayMonitor.unregisterUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) view.findViewById(C1007R.id.audio_level_widget));
            }
            AudioDeviceManager.getInstance().unregisterAudioRecordListener((AudioDeviceManager.AudioRecorderListener) view.findViewById(C1007R.id.audio_level_widget));
            AudioDeviceManager.getInstance().unregisterAudioResourceChangedListener(this.mAudioResourceChangedListener);
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        View view = getView();
        if (view == null) {
            return;
        }
        DrumPicker drumPicker = (DrumPicker) view.findViewById(C1007R.id.number_picker);
        View viewFindViewById = getView().findViewById(C1007R.id.mic_setting);
        View viewFindViewById2 = getView().findViewById(C1007R.id.info_button);
        final TextView textView = (TextView) getView().findViewById(C1007R.id.mic_value);
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) drumPicker.getLayoutParams();
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) view.findViewById(C1007R.id.button_layout).getLayoutParams();
        LinearLayout.LayoutParams layoutParams3 = (LinearLayout.LayoutParams) view.findViewById(C1007R.id.mic_setting).getLayoutParams();
        LinearLayout.LayoutParams layoutParams4 = (LinearLayout.LayoutParams) view.findViewById(C1007R.id.wind_noise_reduction).getLayoutParams();
        LinearLayout.LayoutParams layoutParams5 = (LinearLayout.LayoutParams) view.findViewById(C1007R.id.audio_level).getLayoutParams();
        LinearLayout.LayoutParams layoutParams6 = (LinearLayout.LayoutParams) view.findViewById(C1007R.id.top_title).getLayoutParams();
        if (getContext() != null && getContext().getResources().getDisplayMetrics().densityDpi > 420) {
            layoutParams.height = getResources().getDimensionPixelSize(C1007R.dimen.f197x356b5e1d);
            layoutParams2.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_larger_than_420);
            layoutParams3.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_larger_than_420);
            layoutParams4.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_larger_than_420);
            layoutParams5.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_larger_than_420);
            layoutParams6.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_larger_than_420);
        } else {
            layoutParams.height = getResources().getDimensionPixelSize(C1007R.dimen.f198x69f28cbd);
            layoutParams2.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_no_larger_than_420);
            layoutParams3.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_no_larger_than_420);
            layoutParams4.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_no_larger_than_420);
            layoutParams5.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_no_larger_than_420);
            layoutParams6.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_audio_item_height_density_no_larger_than_420);
        }
        View viewFindViewById3 = getView().findViewById(C1007R.id.wind_noise_reduction);
        if (viewFindViewById3 != null) {
            if (PlatformCapability.isWindNoiseReductionSupported()) {
                viewFindViewById3.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.AudioLevelSettingDialog.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view2) {
                        ApplicationLauncher.launchAudioSettings(AudioLevelSettingDialog.this.getActivity());
                        ResearchUtil.getInstance().sendChangeWindNoiseEvent();
                    }
                });
            } else {
                viewFindViewById3.setVisibility(8);
            }
        }
        if (PlatformCapability.isRearMicSupported()) {
            viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.AudioLevelSettingDialog.2
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    if (AudioDeviceManager.getInstance().isExternalMicConnected()) {
                        AudioLevelSettingDialog.this.mMessageable.requestShowDialog(DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_EXTERNAL_MIC);
                        return;
                    }
                    Mic mic = (Mic) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_MIC);
                    Mic nextMic = AudioLevelSettingDialog.this.getNextMic(mic);
                    CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_MIC, nextMic);
                    textView.setText(CinemaSettingResource.getShortStringResId(nextMic));
                    AudioDeviceManager.getInstance().onMicSettingChanged();
                    ResearchUtil.getInstance().sendMicChangeEvent(Event.Mic.MIC.toString(), mic.toString(), nextMic.toString(), Event.ChangeLocation.MENU);
                }
            });
            viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.AudioLevelSettingDialog.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    FragmentActivity activity = AudioLevelSettingDialog.this.getActivity();
                    if (activity != null) {
                        Intent intent = new Intent(AudioLevelSettingDialog.this.getActivity(), (Class<?>) SettingInfoActivity.class);
                        intent.putExtra(SettingInfoActivity.KEY_TUTORIAL_TYPE, TutorialType.MIC_SETTING_WIZARD);
                        activity.startActivity(intent);
                    }
                }
            });
            viewFindViewById2.setVisibility(0);
            textView.setEnabled(true);
            viewFindViewById.setEnabled(true);
            drumPicker.setNextFocusUpId(viewFindViewById3.getId());
            viewFindViewById.setNextFocusUpId(viewFindViewById.getId());
            viewFindViewById.setNextFocusDownId(viewFindViewById3.getId());
            viewFindViewById.setNextFocusLeftId(viewFindViewById.getId());
            viewFindViewById.setNextFocusRightId(viewFindViewById2.getId());
            viewFindViewById2.setNextFocusUpId(viewFindViewById2.getId());
            viewFindViewById2.setNextFocusDownId(viewFindViewById3.getId());
            viewFindViewById2.setNextFocusLeftId(viewFindViewById.getId());
            viewFindViewById2.setNextFocusRightId(viewFindViewById2.getId());
            viewFindViewById3.setNextFocusUpId(viewFindViewById.getId());
            viewFindViewById3.setNextFocusDownId(drumPicker.getId());
            viewFindViewById3.setNextFocusLeftId(viewFindViewById3.getId());
            viewFindViewById3.setNextFocusRightId(viewFindViewById3.getId());
            return;
        }
        textView.setText(CinemaSettingResource.getShortStringResId((Mic) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_MIC)));
        textView.setEnabled(false);
        viewFindViewById.setEnabled(false);
        viewFindViewById.setOnClickListener(null);
        viewFindViewById2.setVisibility(8);
        drumPicker.setNextFocusUpId(viewFindViewById3.getId());
        viewFindViewById3.setNextFocusUpId(viewFindViewById3.getId());
        viewFindViewById3.setNextFocusDownId(drumPicker.getId());
        viewFindViewById3.setNextFocusLeftId(viewFindViewById3.getId());
        viewFindViewById3.setNextFocusRightId(viewFindViewById3.getId());
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        UpdateMicSetting();
        super.onResume();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void UpdateMicSetting() {
        if (getView() != null) {
            TextView textView = (TextView) getView().findViewById(C1007R.id.mic_value);
            if (AudioDeviceManager.getInstance().isExternalMicConnected()) {
                textView.setText(C1007R.string.cinema_rec_audio_mic_value_external_mic_txt);
                textView.setEnabled(false);
            } else {
                textView.setText(CinemaSettingResource.getShortStringResId((Mic) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_MIC)));
                if (PlatformCapability.isRearMicSupported()) {
                    textView.setEnabled(true);
                }
            }
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        return layoutInflater.inflate(C1007R.layout.dialog_audio_setting, viewGroup, false);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<String> getDisplayValues() {
        ArrayList arrayList = new ArrayList();
        for (AudioLevel audioLevel : getValues()) {
            arrayList.add(getString(CinemaSettingResource.getShortStringResId(audioLevel)));
        }
        return arrayList;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<Boolean> getEnabledItemList() {
        ArrayList arrayList = new ArrayList();
        for (AudioLevel audioLevel : getValues()) {
            arrayList.add(true);
        }
        return arrayList;
    }

    private AudioLevel[] getValues() {
        if (this.mValues == null) {
            this.mValues = (AudioLevel[]) CinemaSettings.getInstance().getOptions(CinemaSettingKeys.KEY_AUDIO_LEVEL);
        }
        return this.mValues;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected int getDefaultIndex() {
        AudioLevel audioLevel = AudioDeviceManager.getInstance().getAudioLevel();
        for (int i = 0; i < getValues().length; i++) {
            if (audioLevel == getValues()[i]) {
                return i;
            }
        }
        return 0;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected void onPickerValueChanged(int i) {
        AudioDeviceManager.getInstance().setAudioLevel(getValues()[i]);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void onCloseDialog() {
        int markedPosition = getMarkedPosition();
        if (markedPosition != -1) {
            ResearchUtil.getInstance().setAudioLevelChange(getValues()[markedPosition], AudioDeviceManager.getInstance().getAudioLevel(), Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
        }
        super.onCloseDialog();
    }

    private void setAudioLevelMeter(View view) {
        view.findViewById(C1007R.id.audio_level_widget).setVisibility(0);
        KeyEventDispatcher.Component activity = getActivity();
        if (activity instanceof UpdateDisplayMonitor) {
            UpdateDisplayMonitor updateDisplayMonitor = (UpdateDisplayMonitor) activity;
            this.mUpdateDisplayMonitor = updateDisplayMonitor;
            updateDisplayMonitor.registerUpdateDisplayListener((UpdateDisplayMonitor.UpdateDisplayListener) view.findViewById(C1007R.id.audio_level_widget));
        }
        AudioDeviceManager.getInstance().registerAudioRecordListener((AudioDeviceManager.AudioRecorderListener) view.findViewById(C1007R.id.audio_level_widget));
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.settingdialog.AudioLevelSettingDialog$4 */
    static /* synthetic */ class C12654 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic;

        static {
            int[] iArr = new int[Mic.values().length];
            $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic = iArr;
            try {
                iArr[Mic.REAR.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic[Mic.LR.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Mic getNextMic(Mic mic) {
        int i = C12654.$SwitchMap$com$sonymobile$cinemapro$setting$parameters$Mic[mic.ordinal()];
        if (i == 1) {
            return Mic.LR;
        }
        if (i == 2) {
            return Mic.REAR;
        }
        return Mic.LR;
    }

    private class AudioResourceChangedListenerImpl implements AudioDeviceManager.AudioResourceChangedListener {
        private AudioResourceChangedListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.recorder.AudioDeviceManager.AudioResourceChangedListener
        public void onAudioResourceChanged() {
            AudioLevelSettingDialog.this.UpdateMicSetting();
        }
    }
}
