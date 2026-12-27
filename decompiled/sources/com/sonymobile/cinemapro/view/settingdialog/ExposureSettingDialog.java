package com.sonymobile.cinemapro.view.settingdialog;

import android.os.Bundle;
import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.Iso;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.toast.ToastView;
import com.sonymobile.cinemapro.view.widget.DrumPicker;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ExposureSettingDialog extends PickerSettingDialog implements CameraAccessor.ProperExposureGapChangedListener {
    private static final int EXPOSURE_STEP_EXPONENT = 2;
    private volatile int mProperExposureGap;
    private int mScrollState = 0;
    private final View.OnClickListener mRightHeaderClickListener = new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.ExposureSettingDialog.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            View view2;
            CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(((Lens) ExposureSettingDialog.this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode());
            if (ExposureSettingDialog.this.mProperExposureGap < PlatformCapability.getMinExposureCompensation(cameraId)) {
                ExposureSettingDialog.this.mMessageable.requestShowToast(ToastView.MessageType.PROPER_EXPOSURE_GAP_TOO_DARK);
                return;
            }
            if (ExposureSettingDialog.this.mProperExposureGap > PlatformCapability.getMaxExposureCompensation(cameraId)) {
                ExposureSettingDialog.this.mMessageable.requestShowToast(ToastView.MessageType.PROPER_EXPOSURE_GAP_TOO_BRIGHT);
                return;
            }
            if (ExposureSettingDialog.this.getUserSettingKey() == UserSettingKey.SHUTTER_SPEED) {
                View view3 = ExposureSettingDialog.this.getView();
                if (view3 != null) {
                    DrumPicker drumPicker = (DrumPicker) view3.findViewById(C1007R.id.number_picker);
                    ExposureSettingDialog exposureSettingDialog = ExposureSettingDialog.this;
                    int properShutterIndex = exposureSettingDialog.getProperShutterIndex((ShutterSpeed) exposureSettingDialog.mUserSettings.get(ExposureSettingDialog.this.getUserSettingKey()), ExposureSettingDialog.this.mProperExposureGap);
                    drumPicker.setPosition(properShutterIndex);
                    drumPicker.requestItemFocus(properShutterIndex);
                    ResearchUtil.getInstance().setAutoShutterSpeed();
                    return;
                }
                return;
            }
            if (ExposureSettingDialog.this.getUserSettingKey() != UserSettingKey.ISO || (view2 = ExposureSettingDialog.this.getView()) == null) {
                return;
            }
            DrumPicker drumPicker2 = (DrumPicker) view2.findViewById(C1007R.id.number_picker);
            ExposureSettingDialog exposureSettingDialog2 = ExposureSettingDialog.this;
            int properIsoIndex = exposureSettingDialog2.getProperIsoIndex((Iso) exposureSettingDialog2.mUserSettings.get(ExposureSettingDialog.this.getUserSettingKey()), ExposureSettingDialog.this.mProperExposureGap);
            drumPicker2.setPosition(properIsoIndex);
            drumPicker2.requestItemFocus(properIsoIndex);
        }
    };

    public static ExposureSettingDialog newInstance(UserSettingKey userSettingKey) {
        Bundle bundle = new Bundle();
        bundle.putSerializable(UserSettingKey.TAG, userSettingKey);
        ExposureSettingDialog exposureSettingDialog = new ExposureSettingDialog();
        exposureSettingDialog.setArguments(bundle);
        return exposureSettingDialog;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    public void setPicker() {
        super.setPicker();
        View view = getView();
        if (view == null) {
            return;
        }
        ((DrumPicker) view.findViewById(C1007R.id.number_picker)).addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.ExposureSettingDialog.2
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i) {
                super.onScrollStateChanged(recyclerView, i);
                ExposureSettingDialog.this.mScrollState = i;
                ExposureSettingDialog.this.updateTopButtonEnabled();
            }
        });
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        setRightHeader(PlatformCapability.isMeteredManualSupported(CameraInfoUtil.getCameraId(((Lens) this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode())), -1, C1007R.string.cinema_rec_push_auto_txt, this.mRightHeaderClickListener);
        this.mCameraAccessor.registerProperExposureGapChangedListener(this);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onPause() {
        this.mCameraAccessor.unregisterProperExposureGapChangedListener(this);
        super.onPause();
        if (getUserSettingKey() == UserSettingKey.SHUTTER_SPEED) {
            ResearchUtil.getInstance().clearAutoShutterSpeed();
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.settingdialog.ExposureSettingDialog$3 */
    static /* synthetic */ class C12833 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey;

        static {
            int[] iArr = new int[UserSettingKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey = iArr;
            try {
                iArr[UserSettingKey.SHUTTER_SPEED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.ISO.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected UserSettingValue[] getPickerValues(UserSettingKey userSettingKey) {
        UserSettingValue[] userSettingValueArrRemove;
        UserSettingValue[] options = this.mUserSettings.getOptions(userSettingKey);
        int i = C12833.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()];
        int i2 = 0;
        if (i == 1) {
            int length = options.length;
            while (i2 < length) {
                UserSettingValue userSettingValue = options[i2];
                if (userSettingValue == ShutterSpeed.AUTO) {
                    userSettingValueArrRemove = remove(options, userSettingValue);
                } else {
                    i2++;
                }
            }
            return options;
        }
        if (i != 2) {
            return options;
        }
        int length2 = options.length;
        while (i2 < length2) {
            UserSettingValue userSettingValue2 = options[i2];
            if (userSettingValue2 == Iso.ISO_AUTO) {
                userSettingValueArrRemove = remove(options, userSettingValue2);
            } else {
                i2++;
            }
        }
        return options;
        return userSettingValueArrRemove;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<String> getDisplayValuesInternal(UserSettingValue[] userSettingValueArr, UserSettingKey userSettingKey) {
        ArrayList arrayList = new ArrayList();
        for (UserSettingValue userSettingValue : userSettingValueArr) {
            if (C12833.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()] == 1) {
                float fpsValue = ((CaptureFps) this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getFpsValue();
                float shutterSpeedValue = ((ShutterSpeed) userSettingValue).getShutterSpeedValue();
                arrayList.add(getString(C1007R.string.cinema_rec_strings_shutter_speed_format_txt, Float.toString(shutterSpeedValue), BigDecimal.ONE.divide(new BigDecimal((shutterSpeedValue / 360.0f) / fpsValue), 1, RoundingMode.HALF_UP).setScale(0, RoundingMode.HALF_UP).toString()));
            } else {
                arrayList.add(getString(UserSettingResource.getMiddleStringResId(userSettingValue)));
            }
        }
        return arrayList;
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.ProperExposureGapChangedListener
    public void onProperExposureGapChanged(CaptureResultNotifier.ProperExposureGapResult properExposureGapResult) {
        if (properExposureGapResult != null) {
            this.mProperExposureGap = properExposureGapResult.getProperExposureGap();
        }
        updateTopButtonEnabled();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getProperShutterIndex(ShutterSpeed shutterSpeed, int i) {
        int length = this.mValues.length;
        float[] fArr = new float[length];
        for (int i2 = 0; i2 < this.mValues.length; i2++) {
            fArr[i2] = ((ShutterSpeed) this.mValues[(length - i2) - 1]).getShutterSpeedValue();
        }
        return (length - 1) - getProperExposureSettingIndex(fArr, shutterSpeed.getShutterSpeedValue(), i, CameraInfoUtil.getCameraId(((Lens) this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getProperIsoIndex(Iso iso, int i) {
        float[] fArr = new float[this.mValues.length];
        for (int i2 = 0; i2 < this.mValues.length; i2++) {
            fArr[i2] = ((Iso) this.mValues[i2]).getIsoValue();
        }
        return getProperExposureSettingIndex(fArr, iso.getIsoValue(), i, CameraInfoUtil.getCameraId(((Lens) this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode()));
    }

    private int getProperExposureSettingIndex(float[] fArr, float f, int i, CameraInfo.CameraId cameraId) {
        float f2;
        float exposureCompensationStep = 1.0f / PlatformCapability.getExposureCompensationStep(cameraId);
        if (i >= 0) {
            float f3 = i;
            float fPow = f / ((int) Math.pow(2.0d, Math.floor(f3 / exposureCompensationStep)));
            f2 = fPow - (((fPow / 2.0f) * (f3 % exposureCompensationStep)) / exposureCompensationStep);
        } else {
            float fAbs = Math.abs(i);
            float fPow2 = f * ((int) Math.pow(2.0d, Math.floor(fAbs / exposureCompensationStep)));
            f2 = fPow2 + (((fAbs % exposureCompensationStep) * fPow2) / exposureCompensationStep);
        }
        int iBinarySearch = Arrays.binarySearch(fArr, f2);
        if (iBinarySearch >= 0) {
            return iBinarySearch;
        }
        int i2 = -iBinarySearch;
        int i3 = i2 - 1;
        if (i3 == 0) {
            return 0;
        }
        if (i3 == fArr.length) {
            return fArr.length - 1;
        }
        int i4 = i2 - 2;
        return f2 - fArr[i4] <= fArr[i3] - f2 ? i4 : i3;
    }

    private boolean isGapValueInCompensatedRange() {
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(((Lens) this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode());
        return this.mProperExposureGap >= PlatformCapability.getMinExposureCompensation(cameraId) && this.mProperExposureGap <= PlatformCapability.getMaxExposureCompensation(cameraId);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTopButtonEnabled() {
        View view = getView();
        if (view == null) {
            return;
        }
        boolean z = this.mScrollState == 0;
        setTextColorEnabled(isGapValueInCompensatedRange() && z);
        view.findViewById(C1007R.id.top_button).setEnabled(z);
    }

    private void setTextColorEnabled(boolean z) {
        ((TextView) getView().findViewById(C1007R.id.top_button_value)).setTextColor(getResources().getColorStateList(z ? C1007R.color.cinema_pro_color_state_accent_text : C1007R.color.cinema_pro_color_state_primary_text, getContext().getTheme()));
    }
}
