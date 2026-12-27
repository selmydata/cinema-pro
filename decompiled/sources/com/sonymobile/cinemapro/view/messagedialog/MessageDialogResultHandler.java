package com.sonymobile.cinemapro.view.messagedialog;

import android.os.Process;
import com.sonymobile.cinemapro.CinemaProActivity;
import com.sonymobile.cinemapro.Messageable;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.controller.StateMachine;
import com.sonymobile.cinemapro.research.idd.IddUtil;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;

/* JADX INFO: loaded from: classes.dex */
public class MessageDialogResultHandler implements Messageable.MessageDialogListener {
    private final CinemaProActivity mActivity;
    private final StateMachine mStateMachine;

    @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
    public void onOpened(MessageDialogRequest messageDialogRequest) {
    }

    public MessageDialogResultHandler(CinemaProActivity cinemaProActivity, StateMachine stateMachine) {
        this.mActivity = cinemaProActivity;
        this.mStateMachine = stateMachine;
    }

    @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
    public void onClick(MessageDialogRequest messageDialogRequest, int i) {
        CinemaProActivity cinemaProActivity;
        CamLog.m77d("message dialog click: " + messageDialogRequest);
        if (messageDialogRequest == null) {
            return;
        }
        int i2 = C12611.$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[messageDialogRequest.mDialogId.ordinal()];
        if (i2 != 1 && i2 != 2) {
            if (i2 == 3 && (cinemaProActivity = this.mActivity) != null) {
                if (i == -1 || i == -3) {
                    cinemaProActivity.requestShowDialog(DialogId.ACCEPT_PRIVACY_POLICY);
                    return;
                }
                return;
            }
            return;
        }
        if (i == -1) {
            IddUtil.setIddEnabled(true);
            CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_ACCEPT_CTA_PRIVACY_POLICY, true);
            CinemaSettings.getInstance().apply();
        } else if (i == -2) {
            IddUtil.setIddEnabled(false);
            CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_ACCEPT_CTA_PRIVACY_POLICY, false);
            CinemaSettings.getInstance().apply();
        }
    }

    @Override // com.sonymobile.cinemapro.Messageable.MessageDialogListener
    public void onDismiss(MessageDialogRequest messageDialogRequest) {
        CamLog.m77d("message dialog dismiss: " + messageDialogRequest);
        if (messageDialogRequest == null) {
        }
        switch (messageDialogRequest.mDialogId) {
            case ERROR_RECORDING_EXTERNAL_APP:
            case ERROR_IN_USE_BY_ANOTHER_APPLICATION:
            case ERROR_UNKNOWN:
            case ERROR_IN_USE_BY_SD_CARD:
                PlatformCapability.setDeviceError(true);
                exitByError();
                break;
            case ERROR_USE_OF_CAMERA_RESTRICTED:
                exitByError();
                break;
            case MEMORY_UNAVAILABLE_FATAL:
            case THERMAL_CRITICAL:
            case LOW_BATTERY_CRITICAL_ON_RECORDING:
            case LOW_BATTERY_CRITICAL_ON_IDLE:
            case PROJECT_LOAD_FAILED:
                this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_DIALOG_CLOSED, UiComponentKind.FATAL_ALERT_DIALOG);
                break;
            case MEMORY_FULL:
            case MEMORY_FULL_SD:
            case MEMORY_UNAVAILABLE:
            case UNMOUNTED_SD:
            case MAX_FILESIZE_REACHED:
            case MAX_DURATION_REACHED:
                this.mStateMachine.sendEvent(StateMachine.TransitterEvent.EVENT_DIALOG_CLOSED, UiComponentKind.NOTICE_DIALOG);
                break;
        }
    }

    private void exitByError() {
        if (PlatformCapability.hasDeviceError()) {
            CinemaProActivity cinemaProActivity = this.mActivity;
            if (cinemaProActivity != null) {
                cinemaProActivity.finishAndKillProcess();
                return;
            } else {
                Process.killProcess(Process.myPid());
                return;
            }
        }
        CinemaProActivity cinemaProActivity2 = this.mActivity;
        if (cinemaProActivity2 != null) {
            cinemaProActivity2.finish();
        }
    }
}
