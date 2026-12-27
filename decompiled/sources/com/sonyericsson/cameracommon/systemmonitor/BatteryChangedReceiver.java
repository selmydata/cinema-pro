package com.sonyericsson.cameracommon.systemmonitor;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.BatteryManager;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import androidx.core.app.NotificationCompat;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;

/* JADX INFO: loaded from: classes.dex */
public class BatteryChangedReceiver extends BroadcastReceiver {
    private static final boolean BATTERY_CHECK_ENABLED = true;
    private static final String TAG = "BatteryChangedReceiver";
    private static final int THRESHOLD_BATTERY_LEVEL = 6;
    public static final int THRESHOLD_LOW_BATTERY_LEVEL = 15;
    private final Context mContext;
    private final Handler mHandler;
    private final BatteryChangedReceiverListener mListener;
    private boolean mIsAlreadyBcl = false;
    private boolean mIsActive = true;
    private int mBatteryLevel = 100;
    private int mBatteryStatus = 1;
    private int mPlugType = 0;
    private int mBatteryTemperature = 0;
    private int mHealth = 1;

    public interface BatteryChangedReceiverListener {
        void onBatteryLevelChanged(int i);

        void onReachBatteryLimit(boolean z);

        void onReachLowBattery();
    }

    public static boolean isCheckEnabled() {
        return true;
    }

    public BatteryChangedReceiver(Context context, BatteryChangedReceiverListener batteryChangedReceiverListener) {
        this.mContext = context;
        this.mListener = batteryChangedReceiverListener;
        this.mHandler = new Handler(context.getMainLooper());
    }

    public void onCreate() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onCreate");
        }
        IntentFilter intentFilter = new IntentFilter("android.intent.action.BATTERY_CHANGED");
        intentFilter.setPriority(999);
        this.mContext.registerReceiver(this, intentFilter);
    }

    public void onDestroy() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onDestroy");
        }
        this.mContext.unregisterReceiver(this);
    }

    public void onResume() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onResume");
        }
        this.mIsAlreadyBcl = false;
        this.mIsActive = false;
    }

    public void onPause() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onPause");
        }
        this.mIsAlreadyBcl = false;
        this.mIsActive = true;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        int i;
        if (this.mIsActive) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("Activity is onPause, ignore bcl intent.");
                return;
            }
            return;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("Receive action: " + intent.getAction());
        }
        if (intent.getAction().equals("android.intent.action.BATTERY_CHANGED")) {
            int i2 = this.mBatteryLevel;
            this.mBatteryLevel = intent.getIntExtra("level", 100);
            int i3 = this.mBatteryStatus;
            this.mBatteryStatus = intent.getIntExtra(NotificationCompat.CATEGORY_STATUS, 1);
            int i4 = this.mPlugType;
            this.mPlugType = intent.getIntExtra("plugged", 0);
            int i5 = this.mBatteryTemperature;
            this.mBatteryTemperature = intent.getIntExtra(ProjectDataStore.ContentMetadata.TEMPERATURE, 0);
            int i6 = this.mHealth;
            this.mHealth = intent.getIntExtra("health", 1);
            boolean z = this.mPlugType != 0;
            boolean z2 = i4 != 0;
            if (CamLog.VERBOSE) {
                Log.d(TAG, "level          " + i2 + " --> " + this.mBatteryLevel);
                Log.d(TAG, "status         " + i3 + " --> " + this.mBatteryStatus);
                Log.d(TAG, "plugType       " + i4 + " --> " + this.mPlugType);
                Log.d(TAG, "plugged        " + z2 + " --> " + z);
                Log.d(TAG, "temperature    " + i5 + " --> " + this.mBatteryTemperature);
                Log.d(TAG, "health         " + i6 + " --> " + this.mHealth);
            }
            if (checkBcl(this.mBatteryLevel, false)) {
                return;
            }
            if (isCheckEnabled() && (i = this.mBatteryLevel) <= 15 && i2 > 15 && i2 != i) {
                notifyLowBattery();
            }
            notifyBatteryLevel(this.mBatteryLevel);
        }
    }

    public void checkStartupStatus() {
        this.mIsAlreadyBcl = false;
        int intProperty = ((BatteryManager) this.mContext.getSystemService("batterymanager")).getIntProperty(4);
        if (CamLog.VERBOSE) {
            CamLog.m77d("checkStartupStatus() : Battery Capacity = " + intProperty);
        }
        this.mBatteryLevel = intProperty;
        if (checkBcl(intProperty, true)) {
            return;
        }
        if (isCheckEnabled() && this.mBatteryLevel <= 15) {
            notifyLowBattery();
        }
        notifyBatteryLevel(this.mBatteryLevel);
    }

    private boolean checkBcl(int i, final boolean z) {
        if (this.mIsAlreadyBcl || !isCheckEnabled() || i > 6) {
            return false;
        }
        this.mIsAlreadyBcl = true;
        if (Thread.currentThread().equals(Looper.getMainLooper().getThread())) {
            this.mListener.onReachBatteryLimit(z);
        } else {
            this.mHandler.post(new Runnable() { // from class: com.sonyericsson.cameracommon.systemmonitor.BatteryChangedReceiver.1
                @Override // java.lang.Runnable
                public void run() {
                    BatteryChangedReceiver.this.mListener.onReachBatteryLimit(z);
                }
            });
        }
        return true;
    }

    public boolean isAlreadyBcl() {
        return this.mIsAlreadyBcl;
    }

    public boolean isLowBattery() {
        return !this.mIsAlreadyBcl && this.mBatteryLevel <= 15;
    }

    private void notifyLowBattery() {
        this.mListener.onReachLowBattery();
    }

    private void notifyBatteryLevel(int i) {
        this.mListener.onBatteryLevelChanged(i);
    }

    public int getBatteryLevel() {
        return this.mBatteryLevel;
    }
}
