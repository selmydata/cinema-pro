package com.sonymobile.cinemapro.view.settingdialog;

import android.os.Bundle;
import android.view.View;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.widget.DrumPicker;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LensSettingDialog extends SwitchCameraPickerSettingDialog {
    private final CameraAccessor.CaptureSessionListener mCaptureSessionListener = new CameraAccessor.CaptureSessionListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.LensSettingDialog.1
        @Override // com.sonymobile.cinemapro.CameraAccessor.CaptureSessionListener
        public void onCaptureRequested() {
            LensSettingDialog.this.changeEnabled(true);
            LensSettingDialog.this.setSwitchCameraRequested(false);
        }
    };

    public static LensSettingDialog newInstance(UserSettingKey userSettingKey) {
        Bundle bundle = new Bundle();
        bundle.putSerializable(UserSettingKey.TAG, userSettingKey);
        LensSettingDialog lensSettingDialog = new LensSettingDialog();
        lensSettingDialog.setArguments(bundle);
        return lensSettingDialog;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<Boolean> getEnabledItemListInternal(UserSettingValue[] userSettingValueArr, UserSettingKey userSettingKey) {
        List listAsList = Arrays.asList(Lens.getFpsSupportedOptions(((CaptureFps) this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), VideoSize.getOptions(((Lens) this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode())));
        ArrayList arrayList = new ArrayList();
        if (listAsList != null) {
            for (UserSettingValue userSettingValue : getPickerValues(userSettingKey)) {
                arrayList.add(Boolean.valueOf(listAsList.contains((Lens) userSettingValue)));
            }
        }
        return arrayList;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected void onPickerValueChanged(int i) {
        if (isEnabledItem(i)) {
            CinemaProApplication.getUiThreadHandler().removeCallbacks(getRequestSwitchCameraRunnable());
            requestSwitchCamera((Lens) this.mValues[i]);
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected void onPickerScrollEnd() {
        View view = getView();
        if (view == null) {
            return;
        }
        DrumPicker drumPicker = (DrumPicker) view.findViewById(C1007R.id.number_picker);
        if (isEnabledItem(drumPicker.getSelectedItemPosition())) {
            return;
        }
        Lens lens = (Lens) this.mUserSettings.get(UserSettingKey.LENS);
        for (int i = 0; i < getPickerValues(UserSettingKey.LENS).length; i++) {
            if (getPickerValues(UserSettingKey.LENS)[i] == lens) {
                drumPicker.setPosition(i);
            }
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<String> getContentDescriptionValues() {
        String string;
        ArrayList arrayList = new ArrayList();
        for (Lens lens : (Lens[]) this.mUserSettings.getOptions(UserSettingKey.LENS)) {
            CapturingMode capturingMode = lens.getCapturingMode();
            if (PlatformCapability.isOpticalZoomSupported(CameraInfoUtil.getCameraId(capturingMode))) {
                String focalLengthContentDescription = lens.getFocalLengthContentDescription(getContext());
                List<Float> apertures = CameraInfoUtil.getApertures(capturingMode);
                if (apertures != null && !apertures.isEmpty()) {
                    string = getContext().getString(C1007R.string.cinema_rec_accessibility_f_value_txt, ((Float) Collections.min(apertures)).toString(), ((Float) Collections.max(apertures)).toString());
                } else {
                    string = "";
                }
                if (Lens.isApertureSettingSupported()) {
                    arrayList.add(focalLengthContentDescription);
                } else {
                    arrayList.add(focalLengthContentDescription + ", " + string);
                }
            } else {
                arrayList.add(getContext().getString(lens.getTextId()));
            }
        }
        return arrayList;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.SwitchCameraPickerSettingDialog
    protected CameraAccessor.CaptureSessionListener getCaptureSessionListener() {
        return this.mCaptureSessionListener;
    }
}
