package com.sonymobile.cinemapro.view.settingdialog;

import android.view.View;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SwitchCameraPickerSettingDialog.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\b&\u0018\u0000 \u001d2\u00020\u0001:\u0002\u001d\u001eB\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0014\u001a\u00020\bH\u0014J\b\u0010\u0015\u001a\u00020\u0016H\u0014J\b\u0010\u0017\u001a\u00020\u0016H\u0014J\b\u0010\u0018\u001a\u00020\u0016H\u0016J\b\u0010\u0019\u001a\u00020\u0016H\u0016J\u0010\u0010\u001a\u001a\u00020\u00162\u0006\u0010\u001b\u001a\u00020\u001cH\u0004R\u0012\u0010\u0003\u001a\u00020\u0004X¤\u0004¢\u0006\u0006\u001a\u0004\b\u0005\u0010\u0006R\u001a\u0010\u0007\u001a\u00020\bX\u0084\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0007\u0010\t\"\u0004\b\n\u0010\u000bR \u0010\f\u001a\b\u0018\u00010\rR\u00020\u0000X\u0084\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001f"}, m89d2 = {"Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;", "Lcom/sonymobile/cinemapro/view/settingdialog/PickerSettingDialog;", "()V", "captureSessionListener", "Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;", "getCaptureSessionListener", "()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;", "isSwitchCameraRequested", "", "()Z", "setSwitchCameraRequested", "(Z)V", "requestSwitchCameraRunnable", "Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;", "getRequestSwitchCameraRunnable", "()Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;", "setRequestSwitchCameraRunnable", "(Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;)V", "switchCameraListener", "Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;", "onClickBack", "onClickOk", "", "onCloseDialog", "onStart", "onStop", "requestSwitchCamera", ProjectDataStore.ContentMetadata.LENS, "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;", "Companion", "RequestSwitchCameraRunnable", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public abstract class SwitchCameraPickerSettingDialog extends PickerSettingDialog {
    public static final long REQUEST_TIME_INTERVAL_MILLIS = 200;
    private boolean isSwitchCameraRequested;
    private RequestSwitchCameraRunnable requestSwitchCameraRunnable;
    private final CameraAccessor.SwitchCameraListener switchCameraListener = new CameraAccessor.SwitchCameraListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.SwitchCameraPickerSettingDialog$switchCameraListener$1
        @Override // com.sonymobile.cinemapro.CameraAccessor.SwitchCameraListener
        public void onFinished() {
        }

        @Override // com.sonymobile.cinemapro.CameraAccessor.SwitchCameraListener
        public void onStarted() {
            this.this$0.setSwitchCameraRequested(true);
        }
    };

    protected abstract CameraAccessor.CaptureSessionListener getCaptureSessionListener();

    protected final RequestSwitchCameraRunnable getRequestSwitchCameraRunnable() {
        return this.requestSwitchCameraRunnable;
    }

    protected final void setRequestSwitchCameraRunnable(RequestSwitchCameraRunnable requestSwitchCameraRunnable) {
        this.requestSwitchCameraRunnable = requestSwitchCameraRunnable;
    }

    /* JADX INFO: renamed from: isSwitchCameraRequested, reason: from getter */
    protected final boolean getIsSwitchCameraRequested() {
        return this.isSwitchCameraRequested;
    }

    protected final void setSwitchCameraRequested(boolean z) {
        this.isSwitchCameraRequested = z;
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.registerSwitchCameraListener(this.switchCameraListener);
            cameraAccessor.registerCaptureSessionListener(getCaptureSessionListener());
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        super.onStop();
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor != null) {
            cameraAccessor.unregisterSwitchCameraListener(this.switchCameraListener);
            cameraAccessor.unregisterCaptureSessionListener(getCaptureSessionListener());
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected boolean onClickBack() {
        if (this.mCameraAccessor.isPreviewStateReady()) {
            return super.onClickBack();
        }
        return true;
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void onClickOk() {
        View view = getView();
        if (view != null && view.findViewById(C1007R.id.top_button).isEnabled()) {
            super.onClickOk();
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.PickerSettingDialog, com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void onCloseDialog() {
        super.onCloseDialog();
        RequestSwitchCameraRunnable requestSwitchCameraRunnable = this.requestSwitchCameraRunnable;
        if (requestSwitchCameraRunnable != null) {
            CinemaProApplication.getUiThreadHandler().removeCallbacks(requestSwitchCameraRunnable);
        }
    }

    protected final void requestSwitchCamera(Lens lens) {
        Intrinsics.checkNotNullParameter(lens, "lens");
        UserSettingValue userSettingValue = this.mUserSettings.get(UserSettingKey.LENS);
        Intrinsics.checkNotNull(userSettingValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Lens");
        if (((Lens) userSettingValue) != lens) {
            RequestSwitchCameraRunnable requestSwitchCameraRunnable = new RequestSwitchCameraRunnable(this, lens);
            CinemaProApplication.getUiThreadHandler().postDelayed(requestSwitchCameraRunnable, 200L);
            this.requestSwitchCameraRunnable = requestSwitchCameraRunnable;
        }
    }

    /* JADX INFO: compiled from: SwitchCameraPickerSettingDialog.kt */
    @Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0000\b\u0084\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\b\u0010\u0007\u001a\u00020\bH\u0016R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\t"}, m89d2 = {"Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog$RequestSwitchCameraRunnable;", "Ljava/lang/Runnable;", ProjectDataStore.ContentMetadata.LENS, "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;", "(Lcom/sonymobile/cinemapro/view/settingdialog/SwitchCameraPickerSettingDialog;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V", "getLens", "()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;", "run", "", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    protected final class RequestSwitchCameraRunnable implements Runnable {
        private final Lens lens;
        final /* synthetic */ SwitchCameraPickerSettingDialog this$0;

        public RequestSwitchCameraRunnable(SwitchCameraPickerSettingDialog switchCameraPickerSettingDialog, Lens lens) {
            Intrinsics.checkNotNullParameter(lens, "lens");
            this.this$0 = switchCameraPickerSettingDialog;
            this.lens = lens;
        }

        public final Lens getLens() {
            return this.lens;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.this$0.mUserSettings.set(this.lens);
            this.this$0.changeEnabled(false);
            CameraAccessor cameraAccessor = this.this$0.mCameraAccessor;
            if (cameraAccessor != null) {
                cameraAccessor.requestSwitchCamera();
            }
        }
    }
}
