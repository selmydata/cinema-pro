package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import com.sonymobile.cinemapro.recorder.AudioDeviceManager;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class AudioLevelWidget extends FrameLayout implements AudioDeviceManager.AudioRecorderListener, UpdateDisplayMonitor.UpdateDisplayListener, AudioDeviceManager.AudioEnableStateChangedListener {
    public static final int AUDIO_LEVEL_MAX_DBFS = 0;
    public static final int AUDIO_LEVEL_METER_NUMBER = 2;
    public static final int AUDIO_LEVEL_MIN_DBFS = -96;
    private static final long AUDIO_LEVEL_PEAK_ATTENUATION_PERIOD_MILLIS = 100;
    private static final long AUDIO_LEVEL_PEAK_HOLD_DURATION_MILLIS = 500;
    public static final int AUDIO_LEVEL_RANGE_DBFS = 96;
    private static final int[] AUDIO_LEVEL_THRESHOLD = {-96, -63, -45, -38, -34, -30, -27, -24, -21, -18, -15, -12, -9, -6, -3, -1};
    public static final String TAG = "AudioLevelWidget";
    private int[] mAudioLevel;
    private final DisplayType mDisplayType;
    private boolean mIsUpdated;
    private ArrayList<View> mLevelGaugeList1;
    private ArrayList<View> mLevelGaugeList2;
    private long[] mPeakDisplayEndTime;
    private int[] mPeakNum;

    private enum DisplayType {
        TYPE_BUTTON,
        TYPE_DISPLAY
    }

    @Override // com.sonymobile.cinemapro.recorder.AudioDeviceManager.AudioRecorderListener
    public void onError() {
    }

    public AudioLevelWidget(Context context) {
        this(context, null);
    }

    public AudioLevelWidget(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mPeakNum = new int[]{0, 0};
        this.mPeakDisplayEndTime = new long[]{0, 0};
        this.mLevelGaugeList1 = new ArrayList<>();
        this.mLevelGaugeList2 = new ArrayList<>();
        this.mAudioLevel = new int[]{-96, -96};
        this.mIsUpdated = false;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, C1007R.styleable.AudioLevelWidget);
        this.mDisplayType = typedArrayObtainStyledAttributes.getBoolean(0, false) ? DisplayType.TYPE_BUTTON : DisplayType.TYPE_DISPLAY;
        typedArrayObtainStyledAttributes.recycle();
        LayoutInflater.from(context).inflate(C1007R.layout.widget_audio_level, this);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge1));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge2));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge3));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge4));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge5));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge6));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge7));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge8));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge9));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge10));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge11));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge12));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge13));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge14));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge15));
        this.mLevelGaugeList1.add(findViewById(C1007R.id.audio_level_gauge16));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge1));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge2));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge3));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge4));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge5));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge6));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge7));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge8));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge9));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge10));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge11));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge12));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge13));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge14));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge15));
        this.mLevelGaugeList2.add(findViewById(C1007R.id.audio_level_2_gauge16));
        AudioDeviceManager.getInstance().registerAudioEnableStateChangedListener(this);
        updateDisplayStyle(this.mDisplayType, isEnabled());
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        AudioDeviceManager.getInstance().unregisterAudioEnableStateChangedListener(this);
    }

    private void updateAudioLevelGauge() {
        ArrayList arrayList = new ArrayList();
        arrayList.add(this.mLevelGaugeList1);
        arrayList.add(this.mLevelGaugeList2);
        for (int i = 0; i < 2; i++) {
            ArrayList<View> arrayList2 = (ArrayList) arrayList.get(i);
            int iCalcAudioGaugeLevel = calcAudioGaugeLevel(this.mAudioLevel[i]);
            long jUptimeMillis = SystemClock.uptimeMillis();
            int[] iArr = this.mPeakNum;
            int i2 = iArr[i];
            if (iCalcAudioGaugeLevel >= i2) {
                iArr[i] = iCalcAudioGaugeLevel;
                this.mPeakDisplayEndTime[i] = jUptimeMillis + AUDIO_LEVEL_PEAK_HOLD_DURATION_MILLIS;
            } else {
                long[] jArr = this.mPeakDisplayEndTime;
                if (jUptimeMillis > jArr[i]) {
                    iArr[i] = i2 - 1;
                    jArr[i] = jUptimeMillis + AUDIO_LEVEL_PEAK_ATTENUATION_PERIOD_MILLIS;
                }
            }
            int i3 = 1;
            for (View view : arrayList2) {
                if (i3 <= iCalcAudioGaugeLevel || i3 == this.mPeakNum[i]) {
                    view.setActivated(true);
                } else {
                    view.setActivated(false);
                }
                i3++;
            }
        }
        this.mIsUpdated = true;
    }

    @Override // android.view.View
    public boolean isEnabled() {
        return AudioDeviceManager.getInstance().isEnabled();
    }

    private int calcAudioGaugeLevel(int i) {
        if (i <= -96) {
            return 0;
        }
        for (int length = AUDIO_LEVEL_THRESHOLD.length - 1; length >= 0; length--) {
            if (i >= AUDIO_LEVEL_THRESHOLD[length]) {
                return length + 1;
            }
        }
        return 0;
    }

    @Override // com.sonymobile.cinemapro.recorder.AudioDeviceManager.AudioRecorderListener
    public void onReportAudioLevel(int[] iArr) {
        if (isEnabled()) {
            if (this.mIsUpdated) {
                resetAudioLevel();
            }
            for (int i = 0; i < iArr.length && i < 2; i++) {
                int i2 = iArr[i];
                int[] iArr2 = this.mAudioLevel;
                if (i2 > iArr2[i]) {
                    iArr2[i] = i2;
                }
            }
            if (iArr.length < 2) {
                int[] iArr3 = this.mAudioLevel;
                iArr3[1] = iArr3[0];
            }
        }
    }

    @Override // com.sonymobile.cinemapro.UpdateDisplayMonitor.UpdateDisplayListener
    public void onUpdateDisplayRequested() {
        updateAudioLevelGauge();
    }

    @Override // com.sonymobile.cinemapro.recorder.AudioDeviceManager.AudioEnableStateChangedListener
    public void onEnableStateChanged(boolean z) {
        updateDisplayStyle(this.mDisplayType, z);
        if (z) {
            return;
        }
        resetAudioLevel();
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.widget.AudioLevelWidget$1 */
    static /* synthetic */ class C13561 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$view$widget$AudioLevelWidget$DisplayType */
        static final /* synthetic */ int[] f313x8ce8e94b;

        static {
            int[] iArr = new int[DisplayType.values().length];
            f313x8ce8e94b = iArr;
            try {
                iArr[DisplayType.TYPE_BUTTON.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f313x8ce8e94b[DisplayType.TYPE_DISPLAY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    private void updateDisplayStyle(DisplayType displayType, boolean z) {
        setTextStyle(z);
        int i = C13561.f313x8ce8e94b[displayType.ordinal()];
        if (i == 1) {
            findViewById(C1007R.id.audio_level_view).setBackgroundResource(C1007R.drawable.button_background_color);
            setGaugeStyle(this.mLevelGaugeList1);
            setGaugeStyle(this.mLevelGaugeList2);
        } else {
            if (i != 2) {
                return;
            }
            setMaxGaugeStyle(C1007R.id.audio_level_gauge16, C1007R.id.audio_level_2_gauge16);
            setLargeGaugeStyle(C1007R.id.audio_level_gauge12, C1007R.id.audio_level_gauge13, C1007R.id.audio_level_gauge14, C1007R.id.audio_level_gauge15, C1007R.id.audio_level_2_gauge12, C1007R.id.audio_level_2_gauge13, C1007R.id.audio_level_2_gauge14, C1007R.id.audio_level_2_gauge15);
        }
    }

    private void setTextStyle(boolean z) {
        int i;
        if (z) {
            int i2 = C13561.f313x8ce8e94b[this.mDisplayType.ordinal()];
            if (i2 != 1) {
                i = i2 != 2 ? -1 : C1007R.color.cinema_pro_text_color_primary;
            } else {
                i = C1007R.color.cinema_pro_color_state_primary_text;
            }
        } else {
            i = C1007R.color.audio_level_gauge_normal_off_color;
        }
        ((TextView) findViewById(C1007R.id.audio_level_text_1st)).setTextColor(getContext().getColorStateList(i));
        ((TextView) findViewById(C1007R.id.audio_level_text_2nd)).setTextColor(getContext().getColorStateList(i));
    }

    private void setGaugeStyle(ArrayList<View> arrayList) {
        for (View view : arrayList) {
            View viewFindViewById = view.findViewById(C1007R.id.gauge);
            if (view.getId() == C1007R.id.audio_level_gauge16 || view.getId() == C1007R.id.audio_level_2_gauge16) {
                viewFindViewById.setBackgroundResource(C1007R.drawable.audio_level_button_gauge_max);
            } else if (view.getId() == C1007R.id.audio_level_gauge12 || view.getId() == C1007R.id.audio_level_gauge13 || view.getId() == C1007R.id.audio_level_gauge14 || view.getId() == C1007R.id.audio_level_gauge15 || view.getId() == C1007R.id.audio_level_2_gauge12 || view.getId() == C1007R.id.audio_level_2_gauge13 || view.getId() == C1007R.id.audio_level_2_gauge14 || view.getId() == C1007R.id.audio_level_2_gauge15) {
                viewFindViewById.setBackgroundResource(C1007R.drawable.audio_level_button_gauge_large);
            } else {
                viewFindViewById.setBackgroundResource(C1007R.drawable.audio_level_button_gauge_normal);
            }
        }
    }

    private void setMaxGaugeStyle(int... iArr) {
        for (int i : iArr) {
            findViewById(i).findViewById(C1007R.id.gauge).setBackgroundResource(C1007R.drawable.audio_level_gauge_max);
        }
    }

    private void setLargeGaugeStyle(int... iArr) {
        for (int i : iArr) {
            findViewById(i).findViewById(C1007R.id.gauge).setBackgroundResource(C1007R.drawable.audio_level_gauge_large);
        }
    }

    private void resetAudioLevel() {
        int[] iArr = this.mAudioLevel;
        iArr[0] = -96;
        iArr[1] = -96;
        this.mIsUpdated = false;
    }
}
