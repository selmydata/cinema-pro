package com.sonymobile.cinemapro.view.settingdialog;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.WbExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.view.toast.ToastView;

/* JADX INFO: loaded from: classes.dex */
public class CustomWhiteBalanceSettingDialog extends BaseDialog {
    protected UserSettings mUserSettings;
    private final CameraAccessor.WbCustomStateChangedListener mWbCustomStateChangedListener = new CameraAccessor.WbCustomStateChangedListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.CustomWhiteBalanceSettingDialog.1
        @Override // com.sonymobile.cinemapro.CameraAccessor.WbCustomStateChangedListener
        public void onWbCustomStateChanged(CaptureResultNotifier.WbCustomStatusResult wbCustomStatusResult) {
            if (CustomWhiteBalanceSettingDialog.this.getView() == null) {
                return;
            }
            int i = C12754.f304xe8c62077[wbCustomStatusResult.mStatus.ordinal()];
            if (i != 1) {
                if (i != 2) {
                    return;
                }
                CustomWhiteBalanceSettingDialog.this.mMessageable.requestShowToast(ToastView.MessageType.CUSTOM_WB_FAILED);
                CustomWhiteBalanceSettingDialog.this.closeCustomWbDialog(0);
                return;
            }
            WhiteBalance whiteBalance = (WhiteBalance) CustomWhiteBalanceSettingDialog.this.mUserSettings.get(UserSettingKey.WHITE_BALANCE);
            WbExtensionData wbExtensionData = (WbExtensionData) CustomWhiteBalanceSettingDialog.this.mUserSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE);
            float fConstrainCustomGmFloatValue = WhiteBalance.constrainCustomGmFloatValue(CameraInfoUtil.getCameraId(((Lens) CustomWhiteBalanceSettingDialog.this.mUserSettings.get(UserSettingKey.LENS)).getCapturingMode()), wbCustomStatusResult.mCustomGm);
            float[] fArr = (float[]) WhiteBalance.INITIAL_AB_GM_VALUE.clone();
            fArr[1] = fConstrainCustomGmFloatValue;
            wbExtensionData.setCustomRatio(whiteBalance.getValue(), wbCustomStatusResult.mCustomRatio);
            wbExtensionData.setAbGmValue(whiteBalance.getValue(), fArr);
            wbExtensionData.setTemperature(whiteBalance.getValue(), wbCustomStatusResult.mCustomTemperature);
            wbExtensionData.setCustomGm(whiteBalance.getValue(), fConstrainCustomGmFloatValue);
            CustomWhiteBalanceSettingDialog.this.mUserSettings.setExtensionValue(UserSettingKey.WHITE_BALANCE, wbExtensionData);
            CustomWhiteBalanceSettingDialog.this.mUserSettings.set(whiteBalance);
            CustomWhiteBalanceSettingDialog.this.mMessageable.requestShowToast(ToastView.MessageType.CUSTOM_WB_SUCCESS);
            CustomWhiteBalanceSettingDialog.this.closeCustomWbDialog(-1);
        }
    };

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected int getTitleId() {
        return C1007R.string.cinema_rec_title_wb_custom_txt;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    public boolean isRecordingEnabled() {
        return false;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.settingdialog.CustomWhiteBalanceSettingDialog$4 */
    static /* synthetic */ class C12754 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$device$CaptureResultNotifier$WbCustomStatus */
        static final /* synthetic */ int[] f304xe8c62077;

        static {
            int[] iArr = new int[CaptureResultNotifier.WbCustomStatus.values().length];
            f304xe8c62077 = iArr;
            try {
                iArr[CaptureResultNotifier.WbCustomStatus.CONVERGED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f304xe8c62077[CaptureResultNotifier.WbCustomStatus.FAILED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f304xe8c62077[CaptureResultNotifier.WbCustomStatus.INACTIVE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f304xe8c62077[CaptureResultNotifier.WbCustomStatus.SEARCHING.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewOnCreateView = super.onCreateView(layoutInflater, viewGroup, bundle);
        getActivity();
        TextView textView = (TextView) viewOnCreateView.findViewById(C1007R.id.ok_button);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.CustomWhiteBalanceSettingDialog.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CustomWhiteBalanceSettingDialog.this.mCameraAccessor.requestStartWbCustom();
                ResearchUtil.getInstance().sendSetCwbEvent();
            }
        });
        TextView textView2 = (TextView) viewOnCreateView.findViewById(C1007R.id.alt_button);
        textView2.setVisibility(0);
        textView2.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.CustomWhiteBalanceSettingDialog.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                CustomWhiteBalanceSettingDialog.this.closeCustomWbDialog(0);
            }
        });
        textView.setNextFocusUpId(textView.getId());
        textView.setNextFocusDownId(textView.getId());
        textView.setNextFocusLeftId(textView2.getId());
        textView.setNextFocusRightId(textView.getId());
        textView2.setNextFocusUpId(textView2.getId());
        textView2.setNextFocusDownId(textView2.getId());
        textView2.setNextFocusLeftId(textView2.getId());
        textView2.setNextFocusRightId(textView.getId());
        return viewOnCreateView;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        if (this.mCameraAccessor != null) {
            this.mUserSettings = this.mCameraAccessor.getUserSettings();
        }
        View view = getView();
        if (view != null) {
            ImageView imageView = (ImageView) view.findViewById(C1007R.id.wb_custom_capture_area);
            ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
            FrameLayout frameLayout = (FrameLayout) view.getRootView().findViewById(C1007R.id.view_finder_area);
            layoutParams.width = calculateCustomWbFrameSize(getContext(), frameLayout.getWidth());
            layoutParams.height = calculateCustomWbFrameSize(getContext(), frameLayout.getHeight());
            imageView.setLayoutParams(layoutParams);
            imageView.setVisibility(0);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        if (this.mCameraAccessor != null) {
            this.mCameraAccessor.registerWbCustomStateChangedListener(this.mWbCustomStateChangedListener);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        if (this.mCameraAccessor != null) {
            this.mCameraAccessor.unregisterWbCustomStateChangedListener(this.mWbCustomStateChangedListener);
        }
        ((ImageView) getView().findViewById(C1007R.id.wb_custom_capture_area)).setVisibility(4);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        this.mCameraAccessor.requestPrepareWbCustom();
        getView().findViewById(C1007R.id.ok_button).requestFocus();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        this.mCameraAccessor.requestStopWbCustom();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        return layoutInflater.inflate(C1007R.layout.dialog_custom_white_balance, viewGroup, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void closeCustomWbDialog(int i) {
        Fragment targetFragment = getTargetFragment();
        if (targetFragment == null) {
            return;
        }
        targetFragment.onActivityResult(getTargetRequestCode(), i, new Intent());
        onClickOk();
    }

    private static int calculateCustomWbFrameSize(Context context, int i) {
        return (i / context.getResources().getInteger(C1007R.integer.custom_wb_center_frame_denominator)) * 2;
    }
}
