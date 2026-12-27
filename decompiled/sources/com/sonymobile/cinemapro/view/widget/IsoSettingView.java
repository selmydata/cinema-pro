package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.RecyclerView;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.Iso;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.toast.ToastView;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class IsoSettingView extends FrameLayout implements CameraAccessor.ProperExposureGapChangedListener {
    private static final int EXPOSURE_STEP_EXPONENT = 2;
    private static final int PICKER_ROW_COUNT = 3;
    private static final int WAIT_SCROLL_STATE_STABLED_TIME_MILLIS = 100;
    private CameraAccessor mCameraAccessor;
    private boolean mIsAutoPressed;
    IsoSettingViewListener mListener;
    private NotifyScrollStateChangedTask mNotifyScrollStateChangedTask;
    private DrumPicker mPicker;
    private volatile int mProperExposureGap;
    private Button mPullAutoButton;
    private int mScrollState;
    private UserSettings mUserSettings;
    protected UserSettingValue[] mValues;

    public interface IsoSettingViewListener {
        void onIsoValueSelected(UserSettingValue userSettingValue, UserSettingValue userSettingValue2, boolean z);

        void onRequestShowToast(ToastView.MessageType messageType);
    }

    protected void onPickerScrollEnd() {
    }

    protected void onPickerScrollStart() {
    }

    private class NotifyScrollStateChangedTask implements Runnable {
        private final int mState;

        public NotifyScrollStateChangedTask(int i) {
            this.mState = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.mState == 0) {
                IsoSettingView.this.onPickerScrollEnd();
            } else {
                IsoSettingView.this.onPickerScrollStart();
            }
        }
    }

    public IsoSettingView(Context context) {
        super(context);
        this.mCameraAccessor = null;
        this.mScrollState = 0;
        this.mIsAutoPressed = false;
    }

    public IsoSettingView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mCameraAccessor = null;
        this.mScrollState = 0;
        this.mIsAutoPressed = false;
    }

    public IsoSettingView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mCameraAccessor = null;
        this.mScrollState = 0;
        this.mIsAutoPressed = false;
    }

    public IsoSettingView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
        this.mCameraAccessor = null;
        this.mScrollState = 0;
        this.mIsAutoPressed = false;
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        inflate(getContext(), C1007R.layout.view_setting_iso, this);
        DrumPicker drumPicker = (DrumPicker) findViewById(C1007R.id.number_picker);
        this.mPicker = drumPicker;
        drumPicker.setRowCount(3);
        this.mPicker.setDescendantFocusability(262144);
        this.mPicker.setOnValueChangedListener(new DrumPicker.OnValueChangedListener() { // from class: com.sonymobile.cinemapro.view.widget.IsoSettingView.1
            @Override // com.sonymobile.cinemapro.view.widget.DrumPicker.OnValueChangedListener
            public void onValueChanged(DrumPicker drumPicker2, int i, int i2) {
                if (IsoSettingView.this.mListener != null) {
                    IsoSettingView.this.mListener.onIsoValueSelected(IsoSettingView.this.mValues[i], IsoSettingView.this.mValues[i2], IsoSettingView.this.mIsAutoPressed);
                    IsoSettingView.this.mIsAutoPressed = false;
                }
            }
        });
        this.mPicker.addOnScrollListener(new RecyclerView.OnScrollListener() { // from class: com.sonymobile.cinemapro.view.widget.IsoSettingView.2
            @Override // androidx.recyclerview.widget.RecyclerView.OnScrollListener
            public void onScrollStateChanged(RecyclerView recyclerView, int i) {
                super.onScrollStateChanged(recyclerView, i);
                IsoSettingView.this.mScrollState = i;
                IsoSettingView.this.updateTopButtonEnabled();
                if (IsoSettingView.this.mNotifyScrollStateChangedTask != null && IsoSettingView.this.mNotifyScrollStateChangedTask.mState == 0 && i == 2) {
                    CinemaProApplication.getUiThreadHandler().removeCallbacks(IsoSettingView.this.mNotifyScrollStateChangedTask);
                }
                if (i == 0 || i == 1) {
                    IsoSettingView.this.mNotifyScrollStateChangedTask = IsoSettingView.this.new NotifyScrollStateChangedTask(i);
                    CinemaProApplication.getUiThreadHandler().postDelayed(IsoSettingView.this.mNotifyScrollStateChangedTask, 100L);
                }
            }
        });
        Button button = (Button) findViewById(C1007R.id.top_button);
        this.mPullAutoButton = button;
        button.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.widget.IsoSettingView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(((Lens) IsoSettingView.this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode());
                if (IsoSettingView.this.mProperExposureGap < PlatformCapability.getMinExposureCompensation(cameraId)) {
                    if (IsoSettingView.this.mListener != null) {
                        IsoSettingView.this.mListener.onRequestShowToast(ToastView.MessageType.PROPER_EXPOSURE_GAP_TOO_DARK);
                    }
                } else if (IsoSettingView.this.mProperExposureGap > PlatformCapability.getMaxExposureCompensation(cameraId)) {
                    if (IsoSettingView.this.mListener != null) {
                        IsoSettingView.this.mListener.onRequestShowToast(ToastView.MessageType.PROPER_EXPOSURE_GAP_TOO_BRIGHT);
                    }
                } else {
                    IsoSettingView.this.mIsAutoPressed = true;
                    IsoSettingView isoSettingView = IsoSettingView.this;
                    int properIsoIndex = isoSettingView.getProperIsoIndex((Iso) isoSettingView.mUserSettings.get(UserSettingKey.ISO), IsoSettingView.this.mProperExposureGap);
                    IsoSettingView.this.mPicker.setPosition(properIsoIndex);
                    IsoSettingView.this.mPicker.requestItemFocus(properIsoIndex);
                }
            }
        });
    }

    public void init(CameraAccessor cameraAccessor) {
        this.mCameraAccessor = cameraAccessor;
        cameraAccessor.registerProperExposureGapChangedListener(this);
        this.mUserSettings = this.mCameraAccessor.getUserSettings();
        setIsoView();
    }

    public void setIsoSettingViewListener(IsoSettingViewListener isoSettingViewListener) {
        this.mListener = isoSettingViewListener;
    }

    public void finish() {
        this.mUserSettings = null;
        this.mCameraAccessor.unregisterProperExposureGapChangedListener(this);
        this.mCameraAccessor = null;
    }

    public void setIsoView() {
        List<String> displayValues = getDisplayValues();
        List<String> contentDescriptionValues = getContentDescriptionValues();
        int defaultIndex = getDefaultIndex(this.mUserSettings.get(UserSettingKey.ISO));
        this.mPicker.setItems(displayValues, contentDescriptionValues, getEnabledItemList(), defaultIndex);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.ProperExposureGapChangedListener
    public void onProperExposureGapChanged(CaptureResultNotifier.ProperExposureGapResult properExposureGapResult) {
        if (properExposureGapResult != null) {
            this.mProperExposureGap = properExposureGapResult.getProperExposureGap();
        }
        updateTopButtonEnabled();
    }

    private boolean isGapValueInCompensatedRange() {
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(((Lens) this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode());
        return this.mProperExposureGap >= PlatformCapability.getMinExposureCompensation(cameraId) && this.mProperExposureGap <= PlatformCapability.getMaxExposureCompensation(cameraId);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTopButtonEnabled() {
        boolean z = this.mScrollState == 0;
        setTextColorEnabled(isGapValueInCompensatedRange() && z);
        this.mPullAutoButton.setEnabled(z);
    }

    private void setTextColorEnabled(boolean z) {
        this.mPullAutoButton.setTextColor(getResources().getColorStateList(z ? C1007R.color.cinema_pro_color_state_accent_text : C1007R.color.cinema_pro_color_state_primary_text, getContext().getTheme()));
    }

    protected UserSettingValue[] getPickerIsoValues() {
        UserSettingValue[] options = this.mUserSettings.getOptions(UserSettingKey.ISO);
        for (UserSettingValue userSettingValue : options) {
            if (userSettingValue == Iso.ISO_AUTO) {
                return remove(options, userSettingValue);
            }
        }
        return options;
    }

    protected UserSettingValue[] remove(UserSettingValue[] userSettingValueArr, UserSettingValue userSettingValue) {
        ArrayList arrayList = new ArrayList(Arrays.asList(userSettingValueArr));
        arrayList.remove(userSettingValue);
        return (UserSettingValue[]) arrayList.toArray(new UserSettingValue[0]);
    }

    public int getProperIsoIndex(Iso iso, int i) {
        float[] fArr = new float[this.mValues.length];
        int i2 = 0;
        while (true) {
            UserSettingValue[] userSettingValueArr = this.mValues;
            if (i2 < userSettingValueArr.length) {
                fArr[i2] = ((Iso) userSettingValueArr[i2]).getIsoValue();
                i2++;
            } else {
                return getProperExposureSettingIndex(fArr, iso.getIsoValue(), i, CameraInfoUtil.getCameraId(((Lens) this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode()));
            }
        }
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

    private int getDefaultIndex(UserSettingValue userSettingValue) {
        int i = 0;
        while (true) {
            UserSettingValue[] userSettingValueArr = this.mValues;
            if (i >= userSettingValueArr.length) {
                return 0;
            }
            if (userSettingValue == userSettingValueArr[i]) {
                return i;
            }
            i++;
        }
    }

    private List<String> getDisplayValues() {
        UserSettingValue[] pickerIsoValues = getPickerIsoValues();
        this.mValues = pickerIsoValues;
        return getDisplayValuesInternal(pickerIsoValues);
    }

    private List<String> getContentDescriptionValues() {
        UserSettingValue[] pickerIsoValues = getPickerIsoValues();
        this.mValues = pickerIsoValues;
        return getContentDescriptionValuesInternal(pickerIsoValues);
    }

    private List<Boolean> getEnabledItemList() {
        UserSettingValue[] pickerIsoValues = getPickerIsoValues();
        this.mValues = pickerIsoValues;
        return getEnabledItemListInternal(pickerIsoValues);
    }

    private List<String> getContentDescriptionValuesInternal(UserSettingValue[] userSettingValueArr) {
        ArrayList arrayList = new ArrayList();
        for (UserSettingValue userSettingValue : userSettingValueArr) {
            int contentDescriptionResId = UserSettingResource.getContentDescriptionResId(userSettingValue);
            if (contentDescriptionResId != -1) {
                arrayList.add(getContext().getString(contentDescriptionResId));
            }
        }
        return arrayList;
    }

    private List<String> getDisplayValuesInternal(UserSettingValue[] userSettingValueArr) {
        ArrayList arrayList = new ArrayList();
        for (UserSettingValue userSettingValue : userSettingValueArr) {
            arrayList.add(getContext().getString(UserSettingResource.getMiddleStringResId(userSettingValue)));
        }
        return arrayList;
    }

    private List<Boolean> getEnabledItemListInternal(UserSettingValue[] userSettingValueArr) {
        ArrayList arrayList = new ArrayList();
        for (UserSettingValue userSettingValue : userSettingValueArr) {
            arrayList.add(true);
        }
        return arrayList;
    }
}
