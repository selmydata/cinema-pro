package com.sonymobile.cinemapro;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.debug.DebugParameterUtils;
import com.sonymobile.cinemapro.research.ResearchUtil;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public class AutoPowerOffTimer {
    private static final long AUTO_POWER_OFF_RESTART_INTERVAL_MILLIS = 1000;
    private static final int AUTO_POWER_OFF_TIME_OUT_DURATION_MILLIS = 600000;
    private static final int AUTO_POWER_OFF_TIME_OUT_OFFSET_MILLIS = 30000;
    private Context mContext;
    private AutoPowerOffListener mListener;
    private Timer mTimer;
    private long mStartTimeMillis = 0;
    private boolean mIsAutoPowerOffTimerEnabled = false;
    private final AutoPowerOffHandler mHandler = new AutoPowerOffHandler(Looper.getMainLooper());

    public interface AutoPowerOffListener {
        void onAutoPowerOff();

        void onAutoPowerOffTimerRestarted();

        void onAutoPowerOffWarning();
    }

    public AutoPowerOffTimer(Context context, AutoPowerOffListener autoPowerOffListener) {
        this.mContext = context;
        this.mListener = autoPowerOffListener;
    }

    public final void enableAutoPowerOffTimer() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("enableAutoPowerOffTimer()");
        }
        this.mIsAutoPowerOffTimerEnabled = true;
        startAutoPowerOffTimer();
    }

    public final void disableAutoPowerOffTimer() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("disableAutoPowerOffTimer()");
        }
        this.mHandler.removeAllMessages();
        stopAutoPowerOffTimer();
        this.mIsAutoPowerOffTimerEnabled = false;
    }

    public final synchronized void restartAutoPowerOffTimer() {
        if (SystemClock.uptimeMillis() - this.mStartTimeMillis < 1000) {
            return;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("restartAutoPowerOffTimer()");
        }
        this.mHandler.removeAllMessages();
        stopAutoPowerOffTimer();
        startAutoPowerOffTimer();
        this.mListener.onAutoPowerOffTimerRestarted();
    }

    private final synchronized void startAutoPowerOffTimer() {
        if (DebugParameterUtils.INSTANCE.isAutoPowerOffDisabled(this.mContext)) {
            return;
        }
        if (this.mIsAutoPowerOffTimerEnabled) {
            this.mStartTimeMillis = SystemClock.uptimeMillis();
            startAutoPowerOffWarning(570000);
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

    private synchronized boolean startAutoPowerOffWarning(int i) {
        if (this.mTimer != null) {
            return false;
        }
        Timer timer = new Timer(true);
        this.mTimer = timer;
        timer.schedule(new AutoPowerOffWarningTask(), i);
        return true;
    }

    private class AutoPowerOffWarningTask extends TimerTask {
        private AutoPowerOffWarningTask() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            AutoPowerOffTimer.this.mHandler.sendAutoPowerOffWarningMessage();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized boolean startAutoPowerOff(int i) {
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
        private static final int MSG_AUTO_POWER_OFF = 2;
        private static final int MSG_AUTO_POWER_OFF_WARNING = 1;

        public AutoPowerOffHandler(Looper looper) {
            super(looper);
        }

        public void sendAutoPowerOffWarningMessage() {
            sendEmptyMessage(1);
        }

        public void sendAutoPowerOffMessage() {
            sendEmptyMessage(2);
        }

        public void removeAllMessages() {
            removeMessages(1);
            removeMessages(2);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            int i = message.what;
            if (i == 1) {
                AutoPowerOffTimer.this.stopAutoPowerOffTimer();
                AutoPowerOffTimer.this.startAutoPowerOff(AutoPowerOffTimer.AUTO_POWER_OFF_TIME_OUT_OFFSET_MILLIS);
                AutoPowerOffTimer.this.mListener.onAutoPowerOffWarning();
                ResearchUtil.getInstance().setAutoPowerOffWarning(true);
                return;
            }
            if (i != 2) {
                return;
            }
            AutoPowerOffTimer.this.stopAutoPowerOffTimer();
            AutoPowerOffTimer.this.mListener.onAutoPowerOff();
            ResearchUtil.getInstance().setAutoPowerOffWarning(false);
        }
    }
}
