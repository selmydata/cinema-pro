package com.sonymobile.cinemapro.view.toast;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.view.ViewStub;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.sonymobile.cinemapro.C1007R;

/* JADX INFO: loaded from: classes.dex */
public class ToastView extends LinearLayout {
    private static final int CUSTOM_WB_RESULT_TOAST_HIDE_DURATION_MILLIS = 4000;
    private final Handler mHandler;
    private final Runnable mHideToastTask;

    public enum MessageType {
        AUTO_POWER_OFF_TIMER(C1007R.string.cinema_rec_hint_apo_txt, false),
        CUSTOM_WB_SUCCESS(C1007R.string.cinema_rec_wb_custom_complete_txt, true),
        CUSTOM_WB_FAILED(C1007R.string.cinema_rec_wb_custom_fail_txt, true),
        PROPER_EXPOSURE_GAP_TOO_DARK(C1007R.string.cinema_rec_error_toast_metered_manual_dark_txt, true),
        PROPER_EXPOSURE_GAP_TOO_BRIGHT(C1007R.string.cinema_rec_error_toast_metered_manual_bright_txt, true);

        private final boolean mIsTimeout;
        private final int mTextId;

        MessageType(int i, boolean z) {
            this.mTextId = i;
            this.mIsTimeout = z;
        }

        public int getTextId() {
            return this.mTextId;
        }

        public boolean getIsTimeout() {
            return this.mIsTimeout;
        }
    }

    public static ToastView inflate(Activity activity) {
        return (ToastView) ((ViewStub) activity.findViewById(C1007R.id.toast)).inflate();
    }

    public ToastView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mHandler = new Handler(Looper.getMainLooper());
        this.mHideToastTask = new Runnable() { // from class: com.sonymobile.cinemapro.view.toast.ToastView.1
            @Override // java.lang.Runnable
            public void run() {
                ToastView.this.hide();
            }
        };
    }

    public void show(MessageType messageType) {
        this.mHandler.removeCallbacks(this.mHideToastTask);
        setMessageType(messageType);
        if (messageType.getIsTimeout()) {
            this.mHandler.postDelayed(this.mHideToastTask, 4000L);
        }
        setVisibility(0);
    }

    public void hide() {
        setVisibility(8);
        this.mHandler.removeCallbacks(this.mHideToastTask);
    }

    private void setMessageType(MessageType messageType) {
        ((TextView) findViewById(C1007R.id.toast_message)).setText(messageType.getTextId());
    }
}
