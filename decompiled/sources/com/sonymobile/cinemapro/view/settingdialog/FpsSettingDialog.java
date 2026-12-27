package com.sonymobile.cinemapro.view.settingdialog;

import android.os.Bundle;
import android.view.View;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.Messageable;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import com.sonymobile.cinemapro.view.messagedialog.MessageDialogRequest;
import com.sonymobile.cinemapro.view.widget.DrumPicker;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class FpsSettingDialog extends SwitchCameraPickerSettingDialog {
    protected static final String STORAGE_TYPE = "StorageType";
    private final MessageDialogListenerImpl mMessageDialogListener = new MessageDialogListenerImpl();
    private Fps mFps = null;
    private CaptureFps mCaptureFps = null;
    private final CameraAccessor.CaptureSessionListener mCaptureSessionListener = new CameraAccessor.CaptureSessionListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FpsSettingDialog.1
        @Override // com.sonymobile.cinemapro.CameraAccessor.CaptureSessionListener
        public void onCaptureRequested() {
            if (!FpsSettingDialog.this.getIsSwitchCameraRequested()) {
                FpsSettingDialog.this.changeEnabled(true);
                return;
            }
            if (FpsSettingDialog.this.mFps != null) {
                if (FpsSettingDialog.this.mUserSettings.get(UserSettingKey.FPS) != FpsSettingDialog.this.mFps) {
                    FpsSettingDialog.this.mUserSettings.set(FpsSettingDialog.this.mFps);
                }
                FpsSettingDialog.this.mFps = null;
            }
            if (FpsSettingDialog.this.mCaptureFps != null) {
                if (FpsSettingDialog.this.mUserSettings.get(UserSettingKey.CAPTURE_FPS) != FpsSettingDialog.this.mCaptureFps) {
                    FpsSettingDialog.this.mUserSettings.set(FpsSettingDialog.this.mCaptureFps);
                }
                FpsSettingDialog.this.mCaptureFps = null;
            }
            FpsSettingDialog.this.setSwitchCameraRequested(false);
        }
    };

    public static FpsSettingDialog newInstance(UserSettingKey userSettingKey, StorageType storageType) {
        Bundle bundle = new Bundle();
        bundle.putSerializable(UserSettingKey.TAG, userSettingKey);
        bundle.putSerializable(STORAGE_TYPE, storageType);
        FpsSettingDialog fpsSettingDialog = new FpsSettingDialog();
        fpsSettingDialog.setArguments(bundle);
        return fpsSettingDialog;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        this.mMessageable.registerMessageDialogListener(this.mMessageDialogListener);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onPause() {
        this.mMessageable.unregisterMessageDialogListener(this.mMessageDialogListener);
        super.onPause();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    protected void onPickerValueChanged(int i) {
        CinemaProApplication.getUiThreadHandler().removeCallbacks(getRequestSwitchCameraRunnable());
        Fps fps = (Fps) this.mValues[i];
        if (getStorageType() == StorageType.EXTERNAL_CARD && RecordingProfile.isHighBitrateForSDcard((VideoSize) this.mUserSettings.get(UserSettingKey.VIDEO_SIZE), fps) && (fps == Fps.FPS_119_88 || fps == Fps.FPS_60)) {
            return;
        }
        Lens fpsSupportedLens = FpsUtil.INSTANCE.getFpsSupportedLens((Lens) this.mUserSettings.get(UserSettingKey.LENS), fps.getFpsIntValue());
        CaptureFps captureFpsSameAsFps = FpsUtil.getCaptureFpsSameAsFps(fps);
        changeEnabled(!isHighSpeedFpsSwitched(captureFpsSameAsFps));
        if (fpsSupportedLens != null) {
            this.mFps = fps;
            this.mCaptureFps = captureFpsSameAsFps;
            requestSwitchCamera(fpsSupportedLens);
        } else {
            this.mUserSettings.set(fps);
            this.mUserSettings.set(captureFpsSameAsFps);
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.SwitchCameraPickerSettingDialog
    protected CameraAccessor.CaptureSessionListener getCaptureSessionListener() {
        return this.mCaptureSessionListener;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getFpsSettingIndex(Fps fps) {
        int length = this.mValues.length;
        float[] fArr = new float[length];
        for (int i = 0; i < this.mValues.length; i++) {
            fArr[i] = ((Fps) this.mValues[i]).getFpsValue();
        }
        float fpsValue = fps.getFpsValue();
        int iBinarySearch = Arrays.binarySearch(fArr, fpsValue);
        if (iBinarySearch >= 0) {
            return iBinarySearch;
        }
        int i2 = -iBinarySearch;
        int i3 = i2 - 1;
        if (i3 == 0) {
            return 0;
        }
        if (i3 == length) {
            return length - 1;
        }
        int i4 = i2 - 2;
        return fpsValue - fArr[i4] <= fArr[i3] - fpsValue ? i4 : i3;
    }

    private class MessageDialogListenerImpl implements Messageable.MessageDialogListener {
        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onClick(MessageDialogRequest messageDialogRequest, int i) {
        }

        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onOpened(MessageDialogRequest messageDialogRequest) {
        }

        private MessageDialogListenerImpl() {
        }

        @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
        public void onDismiss(MessageDialogRequest messageDialogRequest) {
            int i = C13082.$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[messageDialogRequest.mDialogId.ordinal()];
            if ((i == 1 || i == 2) && FpsSettingDialog.this.isVisible()) {
                ((DrumPicker) FpsSettingDialog.this.getView().findViewById(C1007R.id.number_picker)).setPosition(FpsSettingDialog.this.getFpsSettingIndex((Fps) FpsSettingDialog.this.mUserSettings.get(FpsSettingDialog.this.getUserSettingKey())));
            }
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.settingdialog.FpsSettingDialog$2 */
    static /* synthetic */ class C13082 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId;

        static {
            int[] iArr = new int[DialogId.values().length];
            $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId = iArr;
            try {
                iArr[DialogId.UNABLE_TO_RECORDING_DUE_TO_HIGH_SPEED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_RECORDING_DUE_TO_4K_60FPS.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog
    public void onPickerScrollEnd() {
        View view;
        if (getStorageType() != StorageType.EXTERNAL_CARD || (view = getView()) == null) {
            return;
        }
        Fps fps = (Fps) this.mValues[((DrumPicker) view.findViewById(C1007R.id.number_picker)).getSelectedItemPosition()];
        if (RecordingProfile.isHighBitrateForSDcard((VideoSize) this.mUserSettings.get(UserSettingKey.VIDEO_SIZE), fps)) {
            if (fps == Fps.FPS_119_88) {
                this.mMessageable.requestShowDialog(DialogId.UNABLE_TO_RECORDING_DUE_TO_HIGH_SPEED);
            } else if (fps == Fps.FPS_60) {
                this.mMessageable.requestShowDialog(DialogId.UNABLE_TO_RECORDING_DUE_TO_4K_60FPS);
            }
        }
    }

    private boolean isHighSpeedFpsSwitched(CaptureFps captureFps) {
        return FpsUtil.INSTANCE.isHighSpeedFps(((CaptureFps) this.mUserSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue()) != FpsUtil.INSTANCE.isHighSpeedFps(captureFps.getCaptureFpsIntValue());
    }
}
