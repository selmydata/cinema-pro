package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.core.content.ContextCompat;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.SystemEventNotifier;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class BatteryTextView extends AppCompatTextView implements SystemEventNotifier.SystemEventListener, UpdateDisplayMonitor.UpdateDisplayListener {
    private static final long BLINK_MILLIS = 500;
    private String mBattery;
    private boolean mIsLowBattery;
    private int mNormalColor;
    private int mWarningColor;

    @Override // com.sonymobile.cinemapro.SystemEventNotifier.SystemEventListener
    public void onThermalStateChanged(SystemEventNotifier.ThermalState thermalState) {
    }

    public BatteryTextView(Context context) {
        this(context, null);
    }

    public BatteryTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public BatteryTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mBattery = getContext().getString(C1007R.string.cinema_rec_strings_no_value_setting_hyphen_txt);
        this.mNormalColor = ContextCompat.getColor(context, C1007R.color.cinema_pro_text_color_primary);
        this.mWarningColor = ContextCompat.getColor(context, C1007R.color.cinema_pro_text_color_red);
    }

    private void setBattery(SystemEventNotifier.BatteryState batteryState, int i) {
        this.mBattery = String.format(Locale.US, getContext().getString(C1007R.string.cinema_rec_1st_value_battery_txt), Integer.valueOf(i));
        this.mIsLowBattery = batteryState != SystemEventNotifier.BatteryState.NORMAL;
    }

    private void updateBattery() {
        String str = (!this.mIsLowBattery || SystemClock.uptimeMillis() % 1000 >= BLINK_MILLIS) ? this.mBattery : "";
        if (TextUtils.equals(str, getText())) {
            return;
        }
        setText(str);
        setTextColor(this.mIsLowBattery ? this.mWarningColor : this.mNormalColor);
    }

    @Override // com.sonymobile.cinemapro.SystemEventNotifier.SystemEventListener
    public void onBatteryStateChanged(SystemEventNotifier.BatteryState batteryState, int i) {
        if (batteryState == null) {
            return;
        }
        if (i < 0) {
            i = 0;
        }
        if (i > 100) {
            i = 100;
        }
        setBattery(batteryState, i);
    }

    @Override // com.sonymobile.cinemapro.UpdateDisplayMonitor.UpdateDisplayListener
    public void onUpdateDisplayRequested() {
        updateBattery();
    }
}
