package com.sonymobile.cinemapro.view.settingdialog;

import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.WbExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WbMode;
import com.sonymobile.cinemapro.configuration.parameters.WbModeExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.widget.DrumPicker;
import com.sonymobile.cinemapro.view.widget.SliderView;

/* JADX INFO: loaded from: classes.dex */
public class WhiteBalanceSettingDialog extends PickerSettingDialog {
    private SliderView mAbRangeSlider;
    private SliderView mGmRangeSlider;
    private boolean mIsAbGmFloatSupported;
    private float[] mAbGmValues = {0.0f, 0.0f};
    private final View.OnClickListener mRightHeaderClickListener = new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.WhiteBalanceSettingDialog.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            WhiteBalanceSettingDialog.this.handleOnClickRightHeader(view);
        }
    };
    private FragmentManager.FragmentLifecycleCallbacks mFragmentLifecycleCallbacks = new FragmentManager.FragmentLifecycleCallbacks() { // from class: com.sonymobile.cinemapro.view.settingdialog.WhiteBalanceSettingDialog.2
        @Override // androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks
        public void onFragmentDetached(FragmentManager fragmentManager, Fragment fragment) {
            View view;
            super.onFragmentDetached(fragmentManager, fragment);
            if (!(fragment instanceof CustomWhiteBalanceSettingDialog) || (view = WhiteBalanceSettingDialog.this.getView()) == null) {
                return;
            }
            view.findViewById(C1007R.id.top_button).requestFocus();
        }
    };

    public static WhiteBalanceSettingDialog newInstance(UserSettingKey userSettingKey) {
        Bundle bundle = new Bundle();
        bundle.putSerializable(UserSettingKey.TAG, userSettingKey);
        WhiteBalanceSettingDialog whiteBalanceSettingDialog = new WhiteBalanceSettingDialog();
        whiteBalanceSettingDialog.setArguments(bundle);
        return whiteBalanceSettingDialog;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        View view = getView();
        if (view != null) {
            view.findViewById(C1007R.id.top_title).setContentDescription(getString(C1007R.string.cinema_rec_accessibility_wb_txt));
        }
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(((Lens) this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode());
        boolean zIsAwbAbGmCompensationFloatSupported = PlatformCapability.isAwbAbGmCompensationFloatSupported(cameraId);
        this.mIsAbGmFloatSupported = zIsAwbAbGmCompensationFloatSupported;
        if (zIsAwbAbGmCompensationFloatSupported) {
            showAbGmSlider(view, new float[]{((Float) PlatformCapability.getAwbColorCompensationAbFloat(cameraId).getLower()).floatValue(), ((Float) PlatformCapability.getAwbColorCompensationAbFloat(cameraId).getUpper()).floatValue()}, new float[]{((Float) PlatformCapability.getAwbColorCompensationGmFloat(cameraId).getLower()).floatValue() / 2.0f, ((Float) PlatformCapability.getAwbColorCompensationGmFloat(cameraId).getUpper()).floatValue() / 2.0f}, true);
        } else {
            int[] supportedAbRange = PlatformCapability.getSupportedAbRange(cameraId);
            int[] supportedGmRange = PlatformCapability.getSupportedGmRange(cameraId);
            showAbGmSlider(view, new float[]{supportedAbRange[0], supportedAbRange[1]}, new float[]{supportedGmRange[0], supportedGmRange[1]}, false);
        }
        adjustLayout(view);
        ((LinearLayout.LayoutParams) view.findViewById(C1007R.id.header).getLayoutParams()).bottomMargin = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_vertical_padding);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        if (getFragmentManager() != null) {
            getFragmentManager().registerFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks, false);
        }
        return super.onCreateView(layoutInflater, viewGroup, bundle);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (getFragmentManager() != null && i == 101 && i2 == -1 && intent != null) {
            setPicker();
            showTemperature();
            setAbGmValuesToSlider();
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        int i = this.mCameraAccessor.isAwbLocked() ? C1007R.string.cinema_rec_common_value_on_txt : C1007R.string.cinema_rec_common_value_off_txt;
        WhiteBalance whiteBalance = (WhiteBalance) this.mUserSettings.get(getUserSettingKey());
        if (whiteBalance.isWhiteBalanceCustom()) {
            setRightHeader(true, -1, C1007R.string.cinema_rec_2nd_button_set_txt, this.mRightHeaderClickListener);
        } else if (whiteBalance.isWhiteBalanceTemperature()) {
            setRightHeader(true, -1, C1007R.string.cinema_rec_button_adjust_txt, this.mRightHeaderClickListener);
        } else if (whiteBalance == WhiteBalance.AUTO) {
            setRightHeader(true, C1007R.string.cinema_rec_2nd_title_wb_lock_txt, i, this.mRightHeaderClickListener);
        }
        showTemperature();
        if (this.mAbRangeSlider != null && this.mGmRangeSlider != null) {
            setAbGmValuesToSlider();
            this.mAbRangeSlider.setOnSeekBarChangeListener(new OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.WhiteBalanceSettingDialog.3
                @Override // com.sonymobile.cinemapro.view.settingdialog.WhiteBalanceSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
                    super.onProgressChanged(seekBar, i2, z);
                    WhiteBalanceSettingDialog.this.mAbGmValues[0] = WhiteBalance.convertProgressToAb(i2, WhiteBalanceSettingDialog.this.mIsAbGmFloatSupported);
                    WhiteBalanceSettingDialog whiteBalanceSettingDialog = WhiteBalanceSettingDialog.this;
                    whiteBalanceSettingDialog.setAbGmValues(whiteBalanceSettingDialog.mAbGmValues);
                    WhiteBalanceSettingDialog whiteBalanceSettingDialog2 = WhiteBalanceSettingDialog.this;
                    whiteBalanceSettingDialog2.setAbValueText(whiteBalanceSettingDialog2.mAbGmValues[0]);
                    ResearchUtil.getInstance().setChangeAbGm();
                }
            });
            this.mGmRangeSlider.setOnSeekBarChangeListener(new OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.WhiteBalanceSettingDialog.4
                @Override // com.sonymobile.cinemapro.view.settingdialog.WhiteBalanceSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
                    super.onProgressChanged(seekBar, i2, z);
                    WhiteBalanceSettingDialog.this.mAbGmValues[1] = WhiteBalance.convertProgressToGm(i2, WhiteBalanceSettingDialog.this.mIsAbGmFloatSupported);
                    WhiteBalanceSettingDialog whiteBalanceSettingDialog = WhiteBalanceSettingDialog.this;
                    whiteBalanceSettingDialog.setAbGmValues(whiteBalanceSettingDialog.mAbGmValues);
                    WhiteBalanceSettingDialog whiteBalanceSettingDialog2 = WhiteBalanceSettingDialog.this;
                    whiteBalanceSettingDialog2.setGmValueText(whiteBalanceSettingDialog2.mAbGmValues[1]);
                    ResearchUtil.getInstance().setChangeAbGm();
                }
            });
        }
        getView().findViewById(C1007R.id.wb_abgm_button_reset).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.WhiteBalanceSettingDialog.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                float f = WhiteBalance.INITIAL_AB_GM_VALUE[0];
                float customGm = WhiteBalance.INITIAL_AB_GM_VALUE[1];
                WhiteBalance whiteBalance2 = (WhiteBalance) WhiteBalanceSettingDialog.this.mUserSettings.get(UserSettingKey.WHITE_BALANCE);
                if (whiteBalance2.isWhiteBalanceCustom()) {
                    customGm = ((WbExtensionData) WhiteBalanceSettingDialog.this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE)).getCustomGm(whiteBalance2.getValue());
                }
                WhiteBalanceSettingDialog.this.mAbRangeSlider.setProgress(WhiteBalance.convertAbToProgress(f, WhiteBalanceSettingDialog.this.mIsAbGmFloatSupported));
                WhiteBalanceSettingDialog.this.mGmRangeSlider.setProgress(WhiteBalance.convertGmToProgress(customGm, WhiteBalanceSettingDialog.this.mIsAbGmFloatSupported));
                WhiteBalanceSettingDialog.this.mAbGmValues[0] = f;
                WhiteBalanceSettingDialog.this.mAbGmValues[1] = customGm;
                WhiteBalanceSettingDialog.this.setAbValueText(f);
                WhiteBalanceSettingDialog.this.setGmValueText(customGm);
                WhiteBalanceSettingDialog whiteBalanceSettingDialog = WhiteBalanceSettingDialog.this;
                whiteBalanceSettingDialog.setAbGmValues(whiteBalanceSettingDialog.mAbGmValues);
                ResearchUtil.getInstance().sendResetAbGmEvent();
            }
        });
        setNextFocus();
    }

    private void setNextFocus() {
        View view = getView();
        if (view == null || this.mAbRangeSlider == null || this.mGmRangeSlider == null) {
            return;
        }
        View viewFindViewById = view.findViewById(C1007R.id.number_picker);
        View viewFindViewById2 = view.findViewById(C1007R.id.wb_abgm_button_reset);
        if (viewFindViewById == null || viewFindViewById2 == null) {
            return;
        }
        viewFindViewById.setNextFocusDownId(viewFindViewById2.getId());
        viewFindViewById2.setNextFocusUpId(viewFindViewById.getId());
        viewFindViewById2.setNextFocusDownId(this.mAbRangeSlider.getId());
        viewFindViewById2.setNextFocusLeftId(viewFindViewById2.getId());
        viewFindViewById2.setNextFocusRightId(viewFindViewById2.getId());
        this.mAbRangeSlider.setNextFocusUpId(viewFindViewById2.getId());
        this.mAbRangeSlider.setNextFocusDownId(this.mGmRangeSlider.getId());
        this.mGmRangeSlider.setNextFocusUpId(this.mAbRangeSlider.getId());
        SliderView sliderView = this.mGmRangeSlider;
        sliderView.setNextFocusDownId(sliderView.getId());
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        return layoutInflater.inflate(C1007R.layout.dialog_white_balance_setting, viewGroup, false);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onDestroyView() {
        if (getFragmentManager() != null) {
            getFragmentManager().unregisterFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks);
        }
        super.onDestroyView();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void onCloseDialog() {
        if (ResearchUtil.getInstance().isAbGmChanged()) {
            float[] fArr = this.mAbGmValues;
            ResearchUtil.getInstance().sendChangeAbGmEvent(new float[]{fArr[0], fArr[1]}, this.mUserSettings.get(getUserSettingKey()));
        }
        super.onCloseDialog();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected void onPickerValueChanged(int i) {
        super.onPickerValueChanged(i);
        View view = getView();
        if (view == null) {
            return;
        }
        updateRightHeaderVisibility(view, this.mUserSettings.get(UserSettingKey.WB_MODE) == WbMode.TEMPERATURE);
        WhiteBalance whiteBalance = (WhiteBalance) this.mUserSettings.get(getUserSettingKey());
        if (whiteBalance.isWhiteBalanceCustom()) {
            setRightHeader(true, -1, C1007R.string.cinema_rec_2nd_button_set_txt, this.mRightHeaderClickListener);
        } else if (whiteBalance.isWhiteBalanceTemperature()) {
            setRightHeader(true, -1, C1007R.string.cinema_rec_button_adjust_txt, this.mRightHeaderClickListener);
        } else if (whiteBalance == WhiteBalance.AUTO) {
            setRightHeader(true, C1007R.string.cinema_rec_2nd_title_wb_lock_txt, this.mCameraAccessor.isAwbLocked() ? C1007R.string.cinema_rec_common_value_on_txt : C1007R.string.cinema_rec_common_value_off_txt, this.mRightHeaderClickListener);
        }
        showTemperature();
        saveWbModeWhiteBalance(whiteBalance);
        setAbGmValuesToSlider();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleOnClickRightHeader(View view) {
        WhiteBalance whiteBalance = (WhiteBalance) this.mUserSettings.get(UserSettingKey.WHITE_BALANCE);
        if (whiteBalance.isWhiteBalanceCustom()) {
            showDialog(new CustomWhiteBalanceSettingDialog(), BaseDialog.TAG_SETTING_DIALOG, 101);
            return;
        }
        if (whiteBalance.isWhiteBalanceTemperature()) {
            showDialog(new TemperatureSettingDialog(whiteBalance), BaseDialog.TAG_SETTING_DIALOG, 101);
        } else if (!this.mCameraAccessor.isAwbLocked()) {
            updateRightHeaderValue(view, C1007R.string.cinema_rec_common_value_on_txt);
            this.mCameraAccessor.requestSwitchAwbLock(true);
        } else {
            updateRightHeaderValue(view, C1007R.string.cinema_rec_common_value_off_txt);
            this.mCameraAccessor.requestSwitchAwbLock(false);
        }
    }

    private void showTemperature() {
        String temperatureDisplayText;
        String temperatureContentDescriptionText;
        View view = getView();
        if (view == null) {
            return;
        }
        WhiteBalance whiteBalance = (WhiteBalance) this.mUserSettings.get(getUserSettingKey());
        if (this.mUserSettings.get(UserSettingKey.WB_MODE) == WbMode.TEMPERATURE) {
            view.findViewById(C1007R.id.wb_temperature_txt).setVisibility(0);
            CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(((Lens) this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode());
            float temperature = ((WbExtensionData) this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE)).getTemperature(whiteBalance.getValue());
            if (whiteBalance == WhiteBalance.AUTO) {
                temperatureDisplayText = getString(C1007R.string.cinema_rec_1st_value_wb_auto_txt);
                temperatureContentDescriptionText = temperatureDisplayText;
            } else {
                temperatureDisplayText = WhiteBalance.getTemperatureDisplayText(getContext(), cameraId, temperature, C1007R.string.cinema_rec_temperature_kelvin_txt);
                temperatureContentDescriptionText = WhiteBalance.getTemperatureContentDescriptionText(getContext(), cameraId, temperature, C1007R.string.cinema_rec_accessibility_temperature_kelvin_txt);
            }
            TextView textView = (TextView) view.findViewById(C1007R.id.wb_temperature_title_txt);
            TextView textView2 = (TextView) view.findViewById(C1007R.id.wb_temperature_value);
            textView2.setText(temperatureDisplayText);
            textView.setContentDescription(getString(C1007R.string.cinema_rec_accessibility_temperature_txt));
            textView2.setContentDescription(temperatureContentDescriptionText);
        }
    }

    private void showAbGmSlider(View view, float[] fArr, float[] fArr2, boolean z) {
        ConstraintLayout.LayoutParams layoutParams = (ConstraintLayout.LayoutParams) view.findViewById(C1007R.id.right).getLayoutParams();
        layoutParams.bottomToBottom = C1007R.id.bottom;
        view.findViewById(C1007R.id.right).setLayoutParams(layoutParams);
        view.findViewById(C1007R.id.wb_abgm_setting).setVisibility(0);
        SliderView sliderView = (SliderView) view.findViewById(C1007R.id.wb_ab_seek_bar);
        this.mAbRangeSlider = sliderView;
        if (sliderView != null) {
            sliderView.setMin(WhiteBalance.convertAbToProgress(fArr[0], z));
            this.mAbRangeSlider.setMax(WhiteBalance.convertAbToProgress(fArr[1], z));
        }
        SliderView sliderView2 = (SliderView) view.findViewById(C1007R.id.wb_gm_seek_bar);
        this.mGmRangeSlider = sliderView2;
        if (sliderView2 != null) {
            sliderView2.setMin(WhiteBalance.convertGmToProgress(fArr2[0], z));
            this.mGmRangeSlider.setMax(WhiteBalance.convertGmToProgress(fArr2[1], z));
        }
        ((FrameLayout) view.findViewById(C1007R.id.wb_ab_slider_layout)).setVisibility(0);
        ((FrameLayout) view.findViewById(C1007R.id.wb_gm_slider_layout)).setVisibility(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setAbGmValues(float[] fArr) {
        WbExtensionData wbExtensionData = (WbExtensionData) this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE);
        wbExtensionData.setAbGmValue(this.mUserSettings.get(UserSettingKey.WHITE_BALANCE).getValue(), fArr);
        this.mUserSettings.setExtensionValue(UserSettingKey.WHITE_BALANCE, wbExtensionData);
        this.mUserSettings.set(this.mUserSettings.get(UserSettingKey.WHITE_BALANCE));
    }

    private void saveWbModeWhiteBalance(WhiteBalance whiteBalance) {
        WbModeExtensionData wbModeExtensionData = (WbModeExtensionData) this.mUserSettings.getExtensionValue(UserSettingKey.WB_MODE);
        wbModeExtensionData.setWhiteBalance((WbMode) this.mUserSettings.get(UserSettingKey.WB_MODE), whiteBalance);
        this.mUserSettings.setExtensionValue(UserSettingKey.WB_MODE, wbModeExtensionData);
    }

    private void setAbGmValuesToSlider() {
        if (this.mAbRangeSlider == null || this.mGmRangeSlider == null) {
            return;
        }
        float[] abGmValue = ((WbExtensionData) this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE)).getAbGmValue(this.mUserSettings.get(UserSettingKey.WHITE_BALANCE).getValue());
        this.mAbGmValues = abGmValue;
        float f = abGmValue[0];
        float f2 = abGmValue[1];
        this.mAbRangeSlider.setProgress(WhiteBalance.convertAbToProgress(f, this.mIsAbGmFloatSupported));
        this.mGmRangeSlider.setProgress(WhiteBalance.convertGmToProgress(f2, this.mIsAbGmFloatSupported));
        setAbValueText(f);
        setGmValueText(f2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setAbValueText(float f) {
        String string;
        if (f > 0.0f) {
            string = getResources().getString(C1007R.string.cinema_rec_white_balance_ab_gm_a_text);
        } else {
            string = getResources().getString(C1007R.string.cinema_rec_white_balance_ab_gm_b_text);
        }
        StringBuffer stringBuffer = new StringBuffer();
        if (f != 0.0f) {
            stringBuffer.append(string);
        }
        stringBuffer.append(String.valueOf(Math.abs(f)).replaceAll("0+?$", "").replaceAll("[.]$", ""));
        ((TextView) getView().findViewById(C1007R.id.wb_ab_slider_text)).setText(stringBuffer);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setGmValueText(float f) {
        String string;
        if (f > 0.0f) {
            string = getResources().getString(C1007R.string.cinema_rec_white_balance_ab_gm_m_text);
        } else {
            string = getResources().getString(C1007R.string.cinema_rec_white_balance_ab_gm_g_text);
        }
        StringBuffer stringBuffer = new StringBuffer();
        if (f != 0.0f) {
            stringBuffer.append(string);
        }
        stringBuffer.append(String.valueOf(Math.abs(f)).replaceAll("0+?$", "").replaceAll("[.]$", ""));
        ((TextView) getView().findViewById(C1007R.id.wb_gm_slider_text)).setText(stringBuffer);
    }

    private void adjustLayout(View view) {
        if (view != null) {
            DrumPicker drumPicker = (DrumPicker) view.findViewById(C1007R.id.number_picker);
            ViewGroup.LayoutParams layoutParams = drumPicker.getLayoutParams();
            if (this.mUserSettings.get(UserSettingKey.WB_MODE) == WbMode.TEMPERATURE) {
                view.findViewById(C1007R.id.wb_temperature_txt).setVisibility(0);
                View viewFindViewById = view.findViewById(C1007R.id.wb_middle_space);
                viewFindViewById.setVisibility(0);
                layoutParams.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_wb_mode_temp_selector_height);
                drumPicker.setRowCount(getResources().getInteger(C1007R.integer.white_balance_wb_mode_temp_picker_row));
                viewFindViewById.getLayoutParams().height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_wb_mode_temp_middle_space_height);
                view.findViewById(C1007R.id.wb_abgm_setting).getLayoutParams().height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_wb_mode_temp_ab_gm_setting_height);
            } else {
                layoutParams.height = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_wb_selector_short_height);
                drumPicker.setLayoutParams(layoutParams);
                drumPicker.setRowCount(getResources().getInteger(C1007R.integer.white_balance_picker_row));
            }
            if (getContext() != null && getContext().getResources().getDisplayMetrics().densityDpi > 420) {
                view.findViewById(C1007R.id.wb_ab_slider_layout).getLayoutParams().height = getResources().getDimensionPixelSize(C1007R.dimen.f195x63267b0b);
                view.findViewById(C1007R.id.wb_gm_slider_layout).getLayoutParams().height = getResources().getDimensionPixelSize(C1007R.dimen.f195x63267b0b);
                FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) view.findViewById(C1007R.id.wb_ab_point).getLayoutParams();
                FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) view.findViewById(C1007R.id.wb_gm_point).getLayoutParams();
                layoutParams2.topMargin = getResources().getDimensionPixelSize(C1007R.dimen.f193xf9b165a3);
                layoutParams3.topMargin = getResources().getDimensionPixelSize(C1007R.dimen.f193xf9b165a3);
                return;
            }
            view.findViewById(C1007R.id.wb_ab_slider_layout).getLayoutParams().height = getResources().getDimensionPixelSize(C1007R.dimen.f196x2b7e210f);
            view.findViewById(C1007R.id.wb_gm_slider_layout).getLayoutParams().height = getResources().getDimensionPixelSize(C1007R.dimen.f196x2b7e210f);
            FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) view.findViewById(C1007R.id.wb_ab_point).getLayoutParams();
            FrameLayout.LayoutParams layoutParams5 = (FrameLayout.LayoutParams) view.findViewById(C1007R.id.wb_gm_point).getLayoutParams();
            layoutParams4.topMargin = getResources().getDimensionPixelSize(C1007R.dimen.f194xfb580f77);
            layoutParams5.topMargin = getResources().getDimensionPixelSize(C1007R.dimen.f194xfb580f77);
        }
    }

    private static class OnSeekBarChangeListener implements SeekBar.OnSeekBarChangeListener {
        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
        }

        private OnSeekBarChangeListener() {
        }
    }
}
