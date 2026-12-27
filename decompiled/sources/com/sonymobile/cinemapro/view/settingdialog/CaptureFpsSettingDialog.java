package com.sonymobile.cinemapro.view.settingdialog;

import android.os.Bundle;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingResource;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CaptureFpsSettingDialog extends SwitchCameraPickerSettingDialog {
    private CaptureFps mCaptureFps = null;
    private final CameraAccessor.CaptureSessionListener mCaptureSessionListener = new CameraAccessor.CaptureSessionListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.CaptureFpsSettingDialog.1
        @Override // com.sonymobile.cinemapro.CameraAccessor.CaptureSessionListener
        public void onCaptureRequested() {
            if (!CaptureFpsSettingDialog.this.getIsSwitchCameraRequested()) {
                CaptureFpsSettingDialog.this.changeEnabled(true);
                return;
            }
            if (CaptureFpsSettingDialog.this.mCaptureFps != null) {
                if (CaptureFpsSettingDialog.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS) != CaptureFpsSettingDialog.this.mCaptureFps) {
                    CaptureFpsSettingDialog.this.mUserSettings.set(CaptureFpsSettingDialog.this.mCaptureFps);
                }
                CaptureFpsSettingDialog.this.mCaptureFps = null;
            }
            CaptureFpsSettingDialog.this.setSwitchCameraRequested(false);
        }
    };

    public static CaptureFpsSettingDialog newInstance(UserSettingKey userSettingKey) {
        Bundle bundle = new Bundle();
        bundle.putSerializable(UserSettingKey.TAG, userSettingKey);
        CaptureFpsSettingDialog captureFpsSettingDialog = new CaptureFpsSettingDialog();
        captureFpsSettingDialog.setArguments(bundle);
        return captureFpsSettingDialog;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected void onPickerValueChanged(int i) {
        CinemaProApplication.getUiThreadHandler().removeCallbacks(getRequestSwitchCameraRunnable());
        CaptureFps captureFps = (CaptureFps) this.mValues[i];
        changeEnabled(!isHighSpeedFpsSwitched(captureFps));
        Lens fpsSupportedLens = FpsUtil.INSTANCE.getFpsSupportedLens((Lens) this.mUserSettings.get(UserSettingKey.LENS), captureFps.getCaptureFpsIntValue());
        if (fpsSupportedLens != null) {
            this.mCaptureFps = captureFps;
            requestSwitchCamera(fpsSupportedLens);
        } else {
            this.mUserSettings.set(captureFps);
        }
        if (((Fps) this.mUserSettings.get(UserSettingKey.FPS)).getFpsIntValue() == captureFps.getCaptureFpsIntValue() || this.mMessageable == null) {
            return;
        }
        this.mMessageable.requestShowDialog(DialogId.SLOW_VIDEO_RESTRICTION);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected List<String> getDisplayValuesInternal(UserSettingValue[] userSettingValueArr, UserSettingKey userSettingKey) {
        ArrayList arrayList = new ArrayList();
        for (CaptureFps captureFps : (CaptureFps[]) userSettingValueArr) {
            arrayList.add(createDisplayValue(captureFps));
        }
        return arrayList;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.SwitchCameraPickerSettingDialog
    protected CameraAccessor.CaptureSessionListener getCaptureSessionListener() {
        return this.mCaptureSessionListener;
    }

    private String createDisplayValue(CaptureFps captureFps) {
        return getString(UserSettingResource.getMiddleStringResId(captureFps));
    }

    private boolean isHighSpeedFpsSwitched(CaptureFps captureFps) {
        return FpsUtil.INSTANCE.isHighSpeedFps(((CaptureFps) this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue()) != FpsUtil.INSTANCE.isHighSpeedFps(captureFps.getCaptureFpsIntValue());
    }
}
