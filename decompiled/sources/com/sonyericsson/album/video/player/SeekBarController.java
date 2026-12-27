package com.sonyericsson.album.video.player;

import android.content.Context;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.SeekBar;
import android.widget.TextView;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.DeviceProperty;
import com.sonyericsson.album.video.common.Utils;
import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
final class SeekBarController {
    private static final int DEFAULT_SEEKBAR_KEY_PROGRESS_INCREMENT = 10000;
    private static final int INVALID_SEEK_POSITION = -1;
    private static final int SEEKBAR_KEY_PROGRESS_INCREMENT_ACCELERATOR = 5;
    private static final String SPACE = " ";
    private static final String split = ":|/";
    private final Context mContext;
    private final VideoPlayerControllerWrapper mController;
    private String mElapsedTime;
    private final SeekBar mSeekBar;
    private final SeekBarControllerListener mSeekBarControllerListener;
    private SeekMode mSeekMode;
    private boolean mSeeking;
    private final TextView mTimingInfo;
    private String mTotalTime;
    private int mPositionToBeSeeked = -1;
    private final SeekBar.OnSeekBarChangeListener mOnSeekBarChangeListener = new SeekBar.OnSeekBarChangeListener() { // from class: com.sonyericsson.album.video.player.SeekBarController.1
        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            SeekBarController.this.stopSeeking();
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            SeekBarController.this.startSeeking();
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
            if (z) {
                if (!SeekBarController.this.isInBufferingRange(i)) {
                    SeekBarController seekBarController = SeekBarController.this;
                    seekBar.setProgress(seekBarController.getBufferingProgress(seekBarController.mDuration, SeekBarController.this.mProgressPercent));
                    return;
                } else {
                    int i2 = C07685.f116xf2328779[SeekBarController.this.mSeekMode.ordinal()];
                    if (i2 == 1) {
                        SeekBarController.this.mController.seekTo(i);
                    } else if (i2 == 2) {
                        SeekBarController.this.mPositionToBeSeeked = i;
                    }
                }
            }
            SeekBarController.this.updateTime(i);
            SeekBarController.this.mSeekBarControllerListener.onEvent(SeekBarControllerListener.Event.PROGRESS_CHANGE, i, z);
        }
    };
    private final View.OnTouchListener mOnTouchListener = new View.OnTouchListener() { // from class: com.sonyericsson.album.video.player.SeekBarController.2
        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            if (view == SeekBarController.this.mSeekBar && motionEvent.getAction() == 0) {
                return SeekBarController.this.mSeekBar.onTouchEvent(motionEvent);
            }
            return false;
        }
    };
    private final View.OnFocusChangeListener mOnFocusChangeListener = new View.OnFocusChangeListener() { // from class: com.sonyericsson.album.video.player.SeekBarController.3
        @Override // android.view.View.OnFocusChangeListener
        public void onFocusChange(View view, boolean z) {
            if (SeekBarController.this.mSeeking) {
                SeekBarController.this.mSeekBar.setKeyProgressIncrement(10000);
                SeekBarController.this.stopSeeking();
            }
        }
    };
    private final View.OnKeyListener mOnKeyListener = new View.OnKeyListener() { // from class: com.sonyericsson.album.video.player.SeekBarController.4
        @Override // android.view.View.OnKeyListener
        public boolean onKey(View view, int i, KeyEvent keyEvent) {
            if (view != SeekBarController.this.mSeekBar) {
                return false;
            }
            if (i != 21 && i != 22) {
                return false;
            }
            int action = keyEvent.getAction();
            if (action == 0) {
                SeekBarController.this.mSeekBar.setKeyProgressIncrement(((keyEvent.getRepeatCount() / 5) + 1) * 10000);
                SeekBarController.this.startSeeking();
                return false;
            }
            if (action != 1 || !SeekBarController.this.mSeeking) {
                return false;
            }
            SeekBarController.this.mSeekBar.setKeyProgressIncrement(10000);
            SeekBarController.this.stopSeeking();
            return false;
        }
    };
    private int mDuration = -1;
    private int mProgressPercent = -1;

    interface SeekBarControllerListener {

        public enum Event {
            PROGRESS_CHANGE,
            START_SEEK,
            STOP_SEEK
        }

        void onEvent(Event event, int i, boolean z);
    }

    private enum SeekMode {
        ON_EVERY_DRAG,
        ON_STOP_SEEKING
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.video.player.SeekBarController$5 */
    static /* synthetic */ class C07685 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$player$SeekBarController$SeekMode */
        static final /* synthetic */ int[] f116xf2328779;

        static {
            int[] iArr = new int[SeekMode.values().length];
            f116xf2328779 = iArr;
            try {
                iArr[SeekMode.ON_EVERY_DRAG.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f116xf2328779[SeekMode.ON_STOP_SEEKING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    SeekBarController(Context context, VideoPlayerControllerWrapper videoPlayerControllerWrapper, Capability capability, SeekBar seekBar, TextView textView, SeekBarControllerListener seekBarControllerListener) {
        if (context == null || videoPlayerControllerWrapper == null || seekBar == null || seekBarControllerListener == null) {
            throw new IllegalArgumentException("no arguments can be null!");
        }
        this.mContext = context;
        this.mController = videoPlayerControllerWrapper;
        this.mSeekMode = SeekMode.ON_EVERY_DRAG;
        this.mSeekBarControllerListener = seekBarControllerListener;
        this.mSeekBar = seekBar;
        this.mTimingInfo = textView;
        if (textView != null) {
            textView.setInputType(1);
        }
        this.mElapsedTime = context.getString(C0686R.string.time_default);
        this.mTotalTime = context.getString(C0686R.string.time_default);
        if (seekBar == null) {
            throw new IllegalArgumentException("Required views are not existing in root view!");
        }
        seekBar.setEnabled(false);
        seekBar.setPadding(0, seekBar.getPaddingTop(), 0, seekBar.getPaddingBottom());
        setSplitTrack(false);
    }

    void enable() {
        this.mSeekBar.setOnSeekBarChangeListener(this.mOnSeekBarChangeListener);
        this.mSeekBar.setOnTouchListener(this.mOnTouchListener);
        this.mSeekBar.setOnFocusChangeListener(this.mOnFocusChangeListener);
        this.mSeekBar.setEnabled(true);
        this.mSeekBar.setOnKeyListener(this.mOnKeyListener);
    }

    void disable() {
        this.mSeekBar.setOnTouchListener(null);
        this.mSeekBar.setOnSeekBarChangeListener(null);
        this.mSeekBar.setOnFocusChangeListener(null);
        this.mSeekBar.setEnabled(false);
        this.mSeekBar.setOnKeyListener(null);
    }

    void onProgressUpdated(int i) {
        if (!this.mSeeking) {
            this.mSeekBar.setProgress(i);
        }
        updateTime(i);
    }

    void setDuration(int i) {
        this.mDuration = i;
        this.mTotalTime = this.mContext.getString(C0686R.string.total_time).replace("%1$d", Utils.formatDuration(i / 1000, true));
        this.mSeekBar.setMax(i);
        this.mSeekBar.setKeyProgressIncrement(10000);
        setTimingInfo(getTimingInfoString());
        updateSecondaryProgress();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startSeeking() {
        this.mSeeking = true;
        this.mController.startSeek();
        this.mSeekBarControllerListener.onEvent(SeekBarControllerListener.Event.START_SEEK, this.mSeekBar.getProgress(), false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopSeeking() {
        int i;
        if (SeekMode.ON_STOP_SEEKING.equals(this.mSeekMode) && (i = this.mPositionToBeSeeked) != -1) {
            this.mController.seekTo(i);
        }
        this.mPositionToBeSeeked = -1;
        this.mSeeking = false;
        this.mController.stopSeek();
        this.mSeekBarControllerListener.onEvent(SeekBarControllerListener.Event.STOP_SEEK, this.mSeekBar.getProgress(), false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTime(int i) {
        this.mElapsedTime = Utils.formatDuration(i / 1000, Utils.isLessThanOneHour(this.mDuration));
        setTimingInfo(getTimingInfoString());
    }

    private void updateSecondaryProgress() {
        int i;
        int i2 = this.mDuration;
        if (i2 == -1 || (i = this.mProgressPercent) == -1) {
            return;
        }
        this.mSeekBar.setSecondaryProgress(getBufferingProgress(i2, i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getBufferingProgress(int i, int i2) {
        return (int) ((((long) i) * ((long) i2)) / 100);
    }

    boolean isBuffering() {
        int i;
        return (this.mDuration == -1 || (i = this.mProgressPercent) == -1 || i >= 100) ? false : true;
    }

    boolean isInBufferingRange(int i) {
        int i2;
        int i3 = this.mDuration;
        return i3 == -1 || (i2 = this.mProgressPercent) == -1 || getBufferingProgress(i3, i2) >= i;
    }

    private String getTimingInfoString() {
        StringBuffer stringBuffer = new StringBuffer(this.mElapsedTime);
        stringBuffer.append(SPACE);
        stringBuffer.append(this.mContext.getString(C0686R.string.mv_track_position_duration_divider));
        stringBuffer.append(SPACE);
        stringBuffer.append(this.mTotalTime);
        return stringBuffer.toString();
    }

    boolean isSeeking() {
        return this.mSeeking;
    }

    int getCurrentProgress() {
        return this.mSeekBar.getProgress();
    }

    View getSeekBar() {
        return this.mSeekBar;
    }

    private void setTimingInfo(String str) {
        TextView textView = this.mTimingInfo;
        if (textView != null) {
            CharSequence text = textView.getText();
            this.mTimingInfo.setText(str);
            String[] strArrSplit = str.split(split);
            try {
                this.mTimingInfo.setContentDescription(this.mContext.getString(C0686R.string.cinema_arch_rec_accessibility_play_content_txt, Integer.valueOf(Integer.parseInt(strArrSplit[0].trim())), Integer.valueOf(Integer.parseInt(strArrSplit[1].trim())), Integer.valueOf(Integer.parseInt(strArrSplit[2].trim())), Integer.valueOf(Integer.parseInt(strArrSplit[3].trim()))));
            } catch (NumberFormatException e) {
                CamLog.m76d("ParseInt failed: ", e);
            }
            if (text == null || str == null || text.length() == str.length()) {
                return;
            }
            this.mTimingInfo.requestLayout();
        }
    }

    private void setSplitTrack(boolean z) {
        if (DeviceProperty.isLollipopOrLater()) {
            this.mSeekBar.setSplitTrack(z);
        }
    }
}
