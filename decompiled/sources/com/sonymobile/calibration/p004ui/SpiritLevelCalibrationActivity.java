package com.sonymobile.calibration.p004ui;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import android.view.KeyEvent;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import com.sonymobile.calibration.lib.C0962R;
import com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity;
import com.sonymobile.cinemapro.common.util.ActivityExtensionsKt;
import com.sonymobile.cinemapro.common.util.ViewExtensionsKt;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public class SpiritLevelCalibrationActivity extends AccessPermissionCheckActivity {
    private static final String ACTION_CAMERA_HEATED_OVER_CRITICAL = "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_CRITICAL";
    private static final Handler sUiThreadHandler = new Handler(Looper.getMainLooper());
    private final String[] REQUESTED_PERMISSIONS = getPermissionList();
    private AutoPowerOffTimer mAutoPowerOffTimer;
    private SpiritLevelCalibrationFragment mSpiritLevelCalibrationFragment;
    private ThermalAlertReceiver mThermalAlertReceiver;

    static boolean isIgnoreKey(int i) {
        return i == 27 || i == 80;
    }

    @Override // com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(C0962R.layout.activity_calibration_main);
        ViewExtensionsKt.reserveSystemBarMargin(ActivityExtensionsKt.getActivityRootView(this));
        if (bundle == null) {
            this.mSpiritLevelCalibrationFragment = SpiritLevelCalibrationFragment.newInstance();
            getSupportFragmentManager().beginTransaction().replace(C0962R.id.container, this.mSpiritLevelCalibrationFragment).commit();
        }
        this.mAutoPowerOffTimer = new AutoPowerOffTimer(this);
        registerThermalAlertReceiver();
        disablePreviewScreenshots();
    }

    @Override // android.app.Activity
    public void onUserInteraction() {
        super.onUserInteraction();
        AutoPowerOffTimer autoPowerOffTimer = this.mAutoPowerOffTimer;
        if (autoPowerOffTimer != null) {
            autoPowerOffTimer.restartAutoPowerOffTimer();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onResume() {
        if (arePermissionsGranted(this, this.REQUESTED_PERMISSIONS)) {
            WindowInsetsController windowInsetsController = getWindow().getDecorView().getWindowInsetsController();
            if (windowInsetsController != null) {
                windowInsetsController.hide(WindowInsets.Type.statusBars());
                windowInsetsController.setSystemBarsBehavior(2);
            }
            AutoPowerOffTimer autoPowerOffTimer = this.mAutoPowerOffTimer;
            if (autoPowerOffTimer != null) {
                autoPowerOffTimer.enableAutoPowerOffTimer();
            }
        } else {
            finish();
        }
        super.onResume();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public final void onPause() {
        AutoPowerOffTimer autoPowerOffTimer = this.mAutoPowerOffTimer;
        if (autoPowerOffTimer != null) {
            autoPowerOffTimer.disableAutoPowerOffTimer();
        }
        super.onPause();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        this.mAutoPowerOffTimer = null;
        unRegisterThermalAlertReceiver();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (isFinishing() || isIgnoreKey(i)) {
            return true;
        }
        return super.onKeyDown(i, keyEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (isFinishing() || isIgnoreKey(i)) {
            return true;
        }
        return super.onKeyUp(i, keyEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyLongPress(int i, KeyEvent keyEvent) {
        if (isFinishing() || isIgnoreKey(i)) {
            return true;
        }
        return super.onKeyLongPress(i, keyEvent);
    }

    private class ThermalAlertReceiver extends BroadcastReceiver {
        private ThermalAlertReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (SpiritLevelCalibrationActivity.ACTION_CAMERA_HEATED_OVER_CRITICAL.equals(intent.getAction())) {
                SpiritLevelCalibrationFragment.ErrorDialog.newInstance(SpiritLevelCalibrationActivity.this.getString(C0962R.string.cinema_rec_error_dialog_high_temp_shutting_down_txt), true).show(SpiritLevelCalibrationActivity.this.getSupportFragmentManager(), SpiritLevelCalibrationFragment.FRAGMENT_DIALOG);
            }
        }
    }

    private void registerThermalAlertReceiver() {
        if (this.mThermalAlertReceiver == null) {
            this.mThermalAlertReceiver = new ThermalAlertReceiver();
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction(ACTION_CAMERA_HEATED_OVER_CRITICAL);
            registerReceiver(this.mThermalAlertReceiver, intentFilter, 2);
        }
    }

    private void unRegisterThermalAlertReceiver() {
        ThermalAlertReceiver thermalAlertReceiver = this.mThermalAlertReceiver;
        if (thermalAlertReceiver != null) {
            unregisterReceiver(thermalAlertReceiver);
            this.mThermalAlertReceiver = null;
        }
    }

    private class AutoPowerOffTimer {
        private static final long AUTO_POWER_OFF_RESTART_INTERVAL_MILLIS = 1000;
        private static final int AUTO_POWER_OFF_TIME_OUT_DURATION_MILLIS = 180000;
        private Context mContext;
        private Timer mTimer;
        private long mStartTimeMillis = 0;
        private boolean mIsAutoPowerOffTimerEnabled = false;
        private final AutoPowerOffHandler mHandler = new AutoPowerOffHandler(Looper.getMainLooper());

        public AutoPowerOffTimer(Context context) {
            this.mContext = context;
        }

        public final void enableAutoPowerOffTimer() {
            this.mIsAutoPowerOffTimerEnabled = true;
            startAutoPowerOffTimer();
        }

        public final void disableAutoPowerOffTimer() {
            this.mHandler.removeAllMessages();
            stopAutoPowerOffTimer();
            this.mIsAutoPowerOffTimerEnabled = false;
        }

        public final synchronized void restartAutoPowerOffTimer() {
            if (SystemClock.uptimeMillis() - this.mStartTimeMillis < 1000) {
                return;
            }
            this.mHandler.removeAllMessages();
            stopAutoPowerOffTimer();
            startAutoPowerOffTimer();
        }

        private final synchronized void startAutoPowerOffTimer() {
            if (this.mIsAutoPowerOffTimerEnabled) {
                this.mStartTimeMillis = SystemClock.uptimeMillis();
                startAutoPowerOff(180000);
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final synchronized void stopAutoPowerOffTimer() {
            Timer timer = this.mTimer;
            if (timer != null) {
                timer.cancel();
                this.mTimer.purge();
                this.mTimer = null;
            }
        }

        private synchronized boolean startAutoPowerOff(int i) {
            if (this.mTimer != null) {
                return false;
            }
            Timer timer = new Timer(true);
            this.mTimer = timer;
            timer.schedule(new AutoPowerOffTask(), i);
            return true;
        }

        private class AutoPowerOffTask extends TimerTask {
            private AutoPowerOffTask() {
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                AutoPowerOffTimer.this.mHandler.sendAutoPowerOffMessage();
            }
        }

        private class AutoPowerOffHandler extends Handler {
            private static final int MSG_AUTO_POWER_OFF = 1;

            public AutoPowerOffHandler(Looper looper) {
                super(looper);
            }

            public void sendAutoPowerOffMessage() {
                sendEmptyMessage(1);
            }

            public void removeAllMessages() {
                removeMessages(1);
            }

            @Override // android.os.Handler
            public void handleMessage(Message message) {
                if (message.what != 1) {
                    return;
                }
                AutoPowerOffTimer.this.stopAutoPowerOffTimer();
                SpiritLevelCalibrationActivity.this.finishAffinity();
            }
        }
    }

    public static final Handler getUiThreadHandler() {
        return sUiThreadHandler;
    }

    public void disablePreviewScreenshots() {
        setRecentsScreenshotEnabled(false);
    }

    public static boolean arePermissionsGranted(Context context, String[] strArr) {
        for (String str : strArr) {
            if (context.checkSelfPermission(str) != 0) {
                return false;
            }
        }
        return true;
    }

    private String[] getPermissionList() {
        return new String[]{"android.permission.CAMERA", "android.permission.RECORD_AUDIO", "android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};
    }
}
