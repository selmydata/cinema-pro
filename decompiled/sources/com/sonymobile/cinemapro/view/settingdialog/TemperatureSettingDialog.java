package com.sonymobile.cinemapro.view.settingdialog;

import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.fragment.app.Fragment;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.WbExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.widget.DrumPicker;
import com.sonymobile.cinemapro.view.widget.SliderView;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class TemperatureSettingDialog extends PickerSettingDialog {
    private SliderView mAbRangeSlider;
    private SliderView mGmRangeSlider;
    private boolean mIsAbGmFloatSupported;
    private final int mTempTitleId;
    private final int mTitleContentDescription;
    private float[] mAbGmValues = {0.0f, 0.0f};
    List<Float> mTemperatureValues = new ArrayList();

    public TemperatureSettingDialog(UserSettingValue userSettingValue) {
        this.mTempTitleId = UserSettingResource.getMiddleStringResId(userSettingValue);
        this.mTitleContentDescription = UserSettingResource.getContentDescriptionResId(userSettingValue);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        View view = getView();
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
        adjustPickerSize(view);
        ((LinearLayout.LayoutParams) view.findViewById(C1007R.id.header).getLayoutParams()).bottomMargin = getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_vertical_padding);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewOnCreateView = super.onCreateView(layoutInflater, viewGroup, bundle);
        showTemperatureTitle(viewOnCreateView);
        return viewOnCreateView;
    }

    private void showTemperatureTitle(View view) {
        if (view != null) {
            ImageView imageView = (ImageView) view.findViewById(C1007R.id.top_back_button);
            imageView.setVisibility(0);
            imageView.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.TemperatureSettingDialog.1
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    TemperatureSettingDialog.this.closeTemperatureWbDialog(-1);
                    TemperatureSettingDialog.this.onClickOk();
                }
            });
            TextView textView = (TextView) view.findViewById(C1007R.id.top_title);
            textView.setPadding(getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_header_horizontal_padding), 0, 0, 0);
            textView.setText(getString(C1007R.string.cinema_rec_2nd_title_wb_txt) + " (" + getString(this.mTempTitleId) + ")");
            textView.setContentDescription(getString(C1007R.string.cinema_rec_accessibility_wb_txt) + getString(this.mTitleContentDescription));
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        setTemperature(Float.valueOf(((WbExtensionData) this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE)).getTemperature(this.mUserSettings.get(UserSettingKey.WHITE_BALANCE).getValue())));
        if (this.mAbRangeSlider != null && this.mGmRangeSlider != null) {
            setAbGmValuesToSlider();
            this.mAbRangeSlider.setOnSeekBarChangeListener(new OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.TemperatureSettingDialog.2
                @Override // com.sonymobile.cinemapro.view.settingdialog.TemperatureSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                    super.onProgressChanged(seekBar, i, z);
                    TemperatureSettingDialog.this.mAbGmValues[0] = WhiteBalance.convertProgressToAb(i, true);
                    TemperatureSettingDialog temperatureSettingDialog = TemperatureSettingDialog.this;
                    temperatureSettingDialog.setAbGmValues(temperatureSettingDialog.mAbGmValues);
                    TemperatureSettingDialog temperatureSettingDialog2 = TemperatureSettingDialog.this;
                    temperatureSettingDialog2.setAbValueText(temperatureSettingDialog2.mAbGmValues[0]);
                    ResearchUtil.getInstance().setChangeAbGm();
                }
            });
            this.mGmRangeSlider.setOnSeekBarChangeListener(new OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.TemperatureSettingDialog.3
                @Override // com.sonymobile.cinemapro.view.settingdialog.TemperatureSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
                public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                    super.onProgressChanged(seekBar, i, z);
                    TemperatureSettingDialog.this.mAbGmValues[1] = WhiteBalance.convertProgressToGm(i, true);
                    TemperatureSettingDialog temperatureSettingDialog = TemperatureSettingDialog.this;
                    temperatureSettingDialog.setAbGmValues(temperatureSettingDialog.mAbGmValues);
                    TemperatureSettingDialog temperatureSettingDialog2 = TemperatureSettingDialog.this;
                    temperatureSettingDialog2.setGmValueText(temperatureSettingDialog2.mAbGmValues[1]);
                    ResearchUtil.getInstance().setChangeAbGm();
                }
            });
        }
        View view = getView();
        if (view != null) {
            view.findViewById(C1007R.id.wb_abgm_button_reset).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.TemperatureSettingDialog.4
                @Override // android.view.View.OnClickListener
                public void onClick(View view2) {
                    float f = WhiteBalance.INITIAL_AB_GM_VALUE[0];
                    float f2 = WhiteBalance.INITIAL_AB_GM_VALUE[1];
                    TemperatureSettingDialog.this.mAbRangeSlider.setProgress((int) f);
                    TemperatureSettingDialog.this.mGmRangeSlider.setProgress((int) f2);
                    TemperatureSettingDialog.this.mAbGmValues[0] = f;
                    TemperatureSettingDialog.this.mAbGmValues[1] = f2;
                    TemperatureSettingDialog.this.setAbValueText(f);
                    TemperatureSettingDialog.this.setGmValueText(f2);
                    TemperatureSettingDialog temperatureSettingDialog = TemperatureSettingDialog.this;
                    temperatureSettingDialog.setAbGmValues(temperatureSettingDialog.mAbGmValues);
                    ResearchUtil.getInstance().sendResetAbGmEvent();
                }
            });
            setNextFocus(view);
        }
    }

    private void setNextFocus(View view) {
        if (this.mAbRangeSlider == null || this.mGmRangeSlider == null) {
            return;
        }
        View viewFindViewById = view.findViewById(C1007R.id.top_title);
        ImageView imageView = (ImageView) view.findViewById(C1007R.id.top_back_button);
        View viewFindViewById2 = view.findViewById(C1007R.id.number_picker);
        View viewFindViewById3 = view.findViewById(C1007R.id.wb_abgm_button_reset);
        if (viewFindViewById == null || imageView == null || viewFindViewById2 == null || viewFindViewById3 == null) {
            return;
        }
        viewFindViewById.setFocusable(false);
        imageView.setNextFocusUpId(imageView.getId());
        imageView.setNextFocusDownId(viewFindViewById2.getId());
        imageView.setNextFocusLeftId(imageView.getId());
        imageView.setNextFocusRightId(imageView.getId());
        viewFindViewById2.setNextFocusUpId(imageView.getId());
        viewFindViewById2.setNextFocusDownId(viewFindViewById3.getId());
        viewFindViewById2.setNextFocusLeftId(viewFindViewById2.getId());
        viewFindViewById2.setNextFocusRightId(viewFindViewById2.getId());
        viewFindViewById3.setNextFocusUpId(viewFindViewById2.getId());
        viewFindViewById3.setNextFocusDownId(this.mAbRangeSlider.getId());
        viewFindViewById3.setNextFocusLeftId(viewFindViewById3.getId());
        viewFindViewById3.setNextFocusRightId(viewFindViewById3.getId());
        this.mAbRangeSlider.setNextFocusUpId(viewFindViewById3.getId());
        this.mAbRangeSlider.setNextFocusDownId(this.mGmRangeSlider.getId());
        this.mGmRangeSlider.setNextFocusUpId(this.mAbRangeSlider.getId());
        SliderView sliderView = this.mGmRangeSlider;
        sliderView.setNextFocusDownId(sliderView.getId());
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        return layoutInflater.inflate(C1007R.layout.dialog_temperature_setting, viewGroup, false);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void onCloseDialog() {
        int markedPosition = getMarkedPosition();
        WbExtensionData wbExtensionData = (WbExtensionData) this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE);
        String str = String.format(Locale.US, "%1$.0fK", this.mTemperatureValues.get(markedPosition));
        String str2 = String.format(Locale.US, "%1$.0fK", Float.valueOf(wbExtensionData.getTemperature(this.mUserSettings.get(UserSettingKey.WHITE_BALANCE).getValue())));
        if (markedPosition != -1 && this.mTemperatureValues.size() >= 2) {
            ResearchUtil.getInstance().sendTemperatureChangeEvent(Event.Temperature.TEMPERATURE.toString(), str, str2, Event.ChangeLocation.MENU);
        }
        closeTemperatureWbDialog(-1);
        super.onCloseDialog();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected void onPickerValueChanged(int i) {
        View view = getView();
        if (view == null) {
            return;
        }
        setTemperature(Float.valueOf(this.mTemperatureValues.get(i).floatValue()));
        setAbGmValuesToSlider();
        setNextFocus(view);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<String> getDisplayValues() {
        ArrayList arrayList = new ArrayList();
        List<Float> list = this.mTemperatureValues;
        if (list != null) {
            list.clear();
            for (Float f : getOptions()) {
                this.mTemperatureValues.add(f);
                arrayList.add(String.format(getResources().getString(C1007R.string.cinema_rec_temperature_kelvin_txt), f));
            }
        }
        return arrayList;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<String> getContentDescriptionValues() {
        ArrayList arrayList = new ArrayList();
        List<Float> list = this.mTemperatureValues;
        if (list != null) {
            list.clear();
            for (Float f : getOptions()) {
                this.mTemperatureValues.add(f);
                arrayList.add(String.format(getResources().getString(C1007R.string.cinema_rec_accessibility_temperature_kelvin_txt), Integer.valueOf(f.intValue())));
            }
        }
        return arrayList;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<Boolean> getEnabledItemList() {
        ArrayList arrayList = new ArrayList();
        for (Float f : getOptions()) {
            arrayList.add(true);
        }
        return arrayList;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected int getDefaultIndex() {
        return getTemperatureDefaultIndex();
    }

    private void setTemperature(Float f) {
        WbExtensionData wbExtensionData = (WbExtensionData) this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE);
        wbExtensionData.setTemperature(this.mUserSettings.get(UserSettingKey.WHITE_BALANCE).getValue(), f.floatValue());
        this.mUserSettings.setExtensionValue(UserSettingKey.WHITE_BALANCE, wbExtensionData);
        this.mUserSettings.set(this.mUserSettings.get(UserSettingKey.WHITE_BALANCE));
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

    private void adjustPickerSize(View view) {
        if (view != null) {
            DrumPicker drumPicker = (DrumPicker) view.findViewById(C1007R.id.number_picker);
            ViewGroup.LayoutParams layoutParams = drumPicker.getLayoutParams();
            layoutParams.height = getContext().getResources().getDimensionPixelSize(C1007R.dimen.cinema_pro_dialog_wb_selector_short_height);
            drumPicker.setLayoutParams(layoutParams);
            drumPicker.setRowCount(getContext().getResources().getInteger(C1007R.integer.white_balance_picker_row));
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

    private int getTemperatureDefaultIndex() {
        float temperature = ((WbExtensionData) this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE)).getTemperature(this.mUserSettings.get(UserSettingKey.WHITE_BALANCE).getValue());
        for (int i = 0; i < this.mTemperatureValues.size(); i++) {
            if (temperature == this.mTemperatureValues.get(i).floatValue()) {
                return i;
            }
        }
        return 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeTemperatureWbDialog(int i) {
        Fragment targetFragment = getTargetFragment();
        if (targetFragment == null) {
            return;
        }
        targetFragment.onActivityResult(getTargetRequestCode(), i, new Intent());
    }

    private List<Float> getOptions() {
        ArrayList arrayList = new ArrayList();
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(((Lens) this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode());
        float fFloatValue = ((Float) PlatformCapability.getSupportedWbTemperatureRange(cameraId).getUpper()).floatValue();
        if (PlatformCapability.isPrepared()) {
            for (float fFloatValue2 = ((Float) PlatformCapability.getSupportedWbTemperatureRange(cameraId).getLower()).floatValue(); fFloatValue2 <= fFloatValue; fFloatValue2 += 100.0f) {
                arrayList.add(Float.valueOf(fFloatValue2));
            }
        }
        return arrayList;
    }
}
