package com.sonymobile.cinemapro.view.settingdialog;

import android.os.Bundle;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.util.FpsUtil;

/* JADX INFO: loaded from: classes.dex */
public class ResolutionSettingDialog extends PickerSettingDialog {
    private final CameraAccessor.CaptureSessionListener mCaptureSessionListener = new CameraAccessor.CaptureSessionListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.ResolutionSettingDialog.1
        @Override // com.sonymobile.cinemapro.CameraAccessor.CaptureSessionListener
        public void onCaptureRequested() {
            ResolutionSettingDialog.this.changeEnabled(true);
        }
    };

    public static ResolutionSettingDialog newInstance(UserSettingKey userSettingKey, StorageType storageType) {
        Bundle bundle = new Bundle();
        bundle.putSerializable(UserSettingKey.TAG, userSettingKey);
        bundle.putSerializable("StorageType", storageType);
        ResolutionSettingDialog resolutionSettingDialog = new ResolutionSettingDialog();
        resolutionSettingDialog.setArguments(bundle);
        return resolutionSettingDialog;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected void onPickerValueChanged(int i) {
        changeEnabled(false);
        super.onPickerValueChanged(i);
        if (getStorageType() == StorageType.EXTERNAL_CARD && RecordingProfile.isHighBitrateForSDcard((VideoSize) this.mValues[i], (Fps) this.mUserSettings.get(UserSettingKey.FPS))) {
            this.mUserSettings.set(Fps.getDefaultValue());
            this.mUserSettings.set(FpsUtil.getCaptureFpsSameAsFps(Fps.getDefaultValue()));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        if (this.mCameraAccessor != null) {
            this.mCameraAccessor.registerCaptureSessionListener(this.mCaptureSessionListener);
        }
        super.onStart();
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        if (this.mCameraAccessor != null) {
            this.mCameraAccessor.unregisterCaptureSessionListener(this.mCaptureSessionListener);
        }
        super.onStop();
    }
}
