package com.sonymobile.cinemapro.view.settingdialog;

import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.Button;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.controller.FocusMovingController;
import com.sonymobile.cinemapro.keytranslator.KeyEventTranslator;
import com.sonymobile.cinemapro.research.ResearchUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.setting.parameters.FocusSpeed;
import com.sonymobile.cinemapro.view.widget.PressButton;
import com.sonymobile.cinemapro.view.widget.SliderView;
import com.sonymobile.cinemapro.view.widget.TouchAutoFocusView;

/* JADX INFO: loaded from: classes.dex */
public class FocusSettingDialog extends BaseDialog {
    private PressButton mFocusButtonFar;
    private PressButton mFocusButtonNear;
    private TextView mFocusModeButton;
    private FocusMovingController.FocusMovingControlListener mFocusMovingControlListener;
    private FocusMovingController mFocusMovingController;
    private SliderView mFocusSeekBar;
    private UserSettingValue mInitialFocusRange;
    private int mInitialFocusRangeValue;
    private boolean mIsFocusingByVolumeKey;
    private SeekBar mLabelPointerSeekBar1st;
    private SeekBar mLabelPointerSeekBar2nd;
    private SliderView mLabelSeekBar1st;
    private SliderView mLabelSeekBar2nd;
    private TextView mOkButton;
    private Button mPullFocusButton1st;
    private Button mPullFocusButton2nd;
    private View mSettingButton;
    private UserSettings mSettings;
    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private CameraAccessor.FocusInfoCallback mFocusInfoCallback = new CameraAccessor.FocusInfoCallback() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.1
        @Override // com.sonymobile.cinemapro.CameraAccessor.FocusInfoCallback
        public void onFocusRangeChanged(int i, boolean z) {
            if (FocusSettingDialog.this.mSettings.get(UserSettingKey.FOCUS_RANGE) == FocusRange.MF) {
                if (z && FocusRange.isInRange(i)) {
                    FocusSettingDialog.this.mSettings.setInt(UserSettingKey.FOCUS_RANGE, i);
                    FocusSettingDialog.this.mFocusSeekBar.setProgress(i);
                }
                FocusSettingDialog.this.mSettings.set(FocusRange.MF);
                setLockFocusImage(z);
                if (CamLog.DEBUG) {
                    CamLog.m77d("finish touch focus");
                }
            }
        }

        private void setLockFocusImage(boolean z) {
            View view = FocusSettingDialog.this.getView();
            if (view == null) {
                return;
            }
            ((TouchAutoFocusView) view.findViewById(C1007R.id.touch_focus_area)).setLockFocusImage(z);
        }
    };
    private FragmentManager.FragmentLifecycleCallbacks mFragmentLifecycleCallbacks = new FragmentManager.FragmentLifecycleCallbacks() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.2
        @Override // androidx.fragment.app.FragmentManager.FragmentLifecycleCallbacks
        public void onFragmentDetached(FragmentManager fragmentManager, Fragment fragment) {
            View view;
            super.onFragmentDetached(fragmentManager, fragment);
            if (!(fragment instanceof FocusDetailSettingDialog) || (view = FocusSettingDialog.this.getView()) == null) {
                return;
            }
            if (view.isInTouchMode()) {
                if (FocusSettingDialog.this.mFocusSeekBar != null) {
                    FocusSettingDialog.this.mFocusSeekBar.requestFocus();
                }
            } else if (FocusSettingDialog.this.mSettingButton != null) {
                FocusSettingDialog.this.mSettingButton.requestFocus();
            }
        }
    };
    private CameraAccessor.SettingValueChangedListener mSettingListener = new CameraAccessor.SettingValueChangedListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.20
        @Override // com.sonymobile.cinemapro.CameraAccessor.SettingValueChangedListener
        public void onSettingChanged(UserSettingValue userSettingValue) {
            if (userSettingValue.getKey() == UserSettingKey.FOCUS_RANGE) {
                FocusSettingDialog.this.setTouchFocus(userSettingValue);
                FocusSettingDialog.this.changeDisplay(userSettingValue);
            }
        }
    };
    private CinemaSettings.CinemaSettingChangedListener mCinemaSettingChangedListener = new CinemaSettings.CinemaSettingChangedListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.21
        @Override // com.sonymobile.cinemapro.setting.CinemaSettings.CinemaSettingChangedListener
        public <T> void onSettingChanged(CinemaSettingKeys.Key<T> key, T t) {
            if (key != CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED || FocusSettingDialog.this.mSettings == null) {
                return;
            }
            FocusSettingDialog focusSettingDialog = FocusSettingDialog.this;
            focusSettingDialog.changeDisplay(focusSettingDialog.mSettings.get(UserSettingKey.FOCUS_RANGE));
        }
    };

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected int getPositiveButtonId() {
        return C1007R.string.cinema_rec_dialog_button_ok_txt;
    }

    public static FocusSettingDialog newInstance() {
        return new FocusSettingDialog();
    }

    @Override // androidx.fragment.app.Fragment
    public void onAttach(Context context) {
        super.onAttach(context);
        this.mCameraAccessor = (CameraAccessor) getActivity();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewOnCreateView = super.onCreateView(layoutInflater, viewGroup, bundle);
        if (viewOnCreateView != null) {
            viewOnCreateView.findViewById(C1007R.id.header).setVisibility(8);
            viewOnCreateView.setClickable(false);
            getActivity();
            TextView textView = (TextView) viewOnCreateView.findViewById(C1007R.id.alt_button);
            this.mFocusModeButton = textView;
            textView.setVisibility(0);
            this.mOkButton = (TextView) viewOnCreateView.findViewById(C1007R.id.ok_button);
            View viewFindViewById = viewOnCreateView.findViewById(C1007R.id.setting_button);
            this.mSettingButton = viewFindViewById;
            viewFindViewById.setVisibility(0);
            this.mLabelSeekBar1st = (SliderView) viewOnCreateView.findViewById(C1007R.id.seekbar_focus_label_1st);
            this.mLabelSeekBar2nd = (SliderView) viewOnCreateView.findViewById(C1007R.id.seekbar_focus_label_2nd);
            this.mFocusSeekBar = (SliderView) viewOnCreateView.findViewById(C1007R.id.seekbar_focus);
            SeekBar seekBar = (SeekBar) viewOnCreateView.findViewById(C1007R.id.seekbar_focus_label_pointer_1st);
            this.mLabelPointerSeekBar1st = seekBar;
            seekBar.setEnabled(false);
            SeekBar seekBar2 = (SeekBar) viewOnCreateView.findViewById(C1007R.id.seekbar_focus_label_pointer_2nd);
            this.mLabelPointerSeekBar2nd = seekBar2;
            seekBar2.setEnabled(false);
            Button button = (Button) viewOnCreateView.findViewById(C1007R.id.focus_speed_button_1st);
            this.mPullFocusButton1st = button;
            button.setContentDescription(getResources().getString(C1007R.string.cinema_rec_accessibility_marker_button_txt, getResources().getString(C1007R.string.cinema_rec_focus_marker_indicator_1st_txt)));
            Button button2 = (Button) viewOnCreateView.findViewById(C1007R.id.focus_speed_button_2nd);
            this.mPullFocusButton2nd = button2;
            button2.setContentDescription(getResources().getString(C1007R.string.cinema_rec_accessibility_marker_button_txt, getResources().getString(C1007R.string.cinema_rec_focus_marker_indicator_2nd_txt)));
            this.mFocusButtonFar = (PressButton) viewOnCreateView.findViewById(C1007R.id.button_focus_far);
            this.mFocusButtonNear = (PressButton) viewOnCreateView.findViewById(C1007R.id.button_focus_near);
            ((TouchAutoFocusView) viewOnCreateView.findViewById(C1007R.id.touch_focus_area)).setVisibility(0);
            setOnKeyListener();
            setNextFocus();
            viewOnCreateView.findViewById(C1007R.id.center).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.3
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    FocusSettingDialog.this.onClickOk();
                }
            });
            viewOnCreateView.findViewById(C1007R.id.bottom).setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.4
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    FocusSettingDialog.this.onClickOk();
                }
            });
            viewOnCreateView.findViewById(C1007R.id.entire_setting_dialog).setOnTouchListener(null);
            final TextView textView2 = (TextView) viewOnCreateView.findViewById(C1007R.id.near_text);
            textView2.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.5
                @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
                public void onGlobalLayout() {
                    textView2.getViewTreeObserver().removeGlobalOnLayoutListener(this);
                    ConstraintLayout.LayoutParams layoutParams = (ConstraintLayout.LayoutParams) textView2.getLayoutParams();
                    if (textView2.getHeight() > textView2.getWidth()) {
                        layoutParams.width = 0;
                        layoutParams.dimensionRatio = "h,1:1";
                    } else {
                        layoutParams.height = 0;
                        layoutParams.dimensionRatio = "w,1:1";
                    }
                    textView2.setLayoutParams(layoutParams);
                }
            });
        }
        if (getFragmentManager() != null) {
            getFragmentManager().registerFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks, false);
        }
        this.mFocusMovingController = new FocusMovingController();
        this.mFocusMovingControlListener = new FocusMovingController.FocusMovingControlListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.6
            @Override // com.sonymobile.cinemapro.controller.FocusMovingController.FocusMovingControlListener
            public void onFocusMoved(int i) {
                if (FocusSettingDialog.this.mFocusSeekBar == null || FocusSettingDialog.this.mSettings == null) {
                    return;
                }
                FocusSettingDialog.this.mFocusSeekBar.setProgress(i);
                FocusSettingDialog.this.mSettings.setInt(UserSettingKey.FOCUS_RANGE, i);
                FocusSettingDialog.this.mSettings.set(FocusRange.MF);
            }
        };
        return viewOnCreateView;
    }

    private void setOnKeyListener() {
        this.mFocusSeekBar.setOnKeyListener(new View.OnKeyListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.7
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i, KeyEvent keyEvent) {
                switch (i) {
                    case 19:
                        if (keyEvent.getAction() == 0) {
                            FocusSettingDialog.this.cancelTouchFocus();
                            if (keyEvent.isLongPress()) {
                                FocusSettingDialog.this.mFocusMovingController.startMicroAdjustment(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.mFocusSeekBar.getMin(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusSeekBar.getKeyProgressIncrement(), FocusSettingDialog.this.mFocusMovingControlListener);
                            } else {
                                FocusSettingDialog.this.mFocusMovingController.requestMicroAdjustment(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.mFocusSeekBar.getMin(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusSeekBar.getKeyProgressIncrement(), FocusSettingDialog.this.mFocusMovingControlListener);
                            }
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mFocusMovingController.cancel();
                        return true;
                    case 20:
                        if (keyEvent.getAction() == 0) {
                            FocusSettingDialog.this.cancelTouchFocus();
                            if (keyEvent.isLongPress()) {
                                FocusSettingDialog.this.mFocusMovingController.startMicroAdjustment(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.mFocusSeekBar.getMax(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusSeekBar.getKeyProgressIncrement(), FocusSettingDialog.this.mFocusMovingControlListener);
                            } else {
                                FocusSettingDialog.this.mFocusMovingController.requestMicroAdjustment(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.mFocusSeekBar.getMax(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusSeekBar.getKeyProgressIncrement(), FocusSettingDialog.this.mFocusMovingControlListener);
                            }
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mFocusMovingController.cancel();
                        return true;
                    case 21:
                        return keyEvent.getAction() == 1 || keyEvent.getAction() == 0;
                    case 22:
                        if (keyEvent.getAction() == 0) {
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        if (FocusSettingDialog.this.mLabelSeekBar1st.getVisibility() == 0) {
                            FocusSettingDialog.this.mLabelSeekBar1st.requestFocus();
                        } else {
                            FocusSettingDialog.this.mFocusButtonFar.requestFocus();
                        }
                        return true;
                    default:
                        return false;
                }
            }
        });
        this.mLabelSeekBar1st.setOnKeyListener(new View.OnKeyListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.8
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i, KeyEvent keyEvent) {
                FocusMovingController.FocusMovingControlListener focusMovingControlListener = new FocusMovingController.FocusMovingControlListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.8.1
                    @Override // com.sonymobile.cinemapro.controller.FocusMovingController.FocusMovingControlListener
                    public void onFocusMoved(int i2) {
                        if (FocusSettingDialog.this.mLabelSeekBar1st == null || FocusSettingDialog.this.mLabelPointerSeekBar1st == null || FocusSettingDialog.this.mSettings == null) {
                            return;
                        }
                        FocusSettingDialog.this.mLabelSeekBar1st.setProgress(i2);
                        FocusSettingDialog.this.mLabelPointerSeekBar1st.setProgress(i2);
                        FocusSettingDialog.this.setFocusLabelPosition1st(i2);
                    }
                };
                switch (i) {
                    case 19:
                        if (keyEvent.getAction() == 0) {
                            FocusSettingDialog.this.cancelTouchFocus();
                            FocusSettingDialog.this.mFocusMovingController.cancel();
                            FocusSettingDialog.this.mLabelSeekBar1st.setSnapProgress(FocusSettingDialog.this.mFocusSeekBar.getProgress());
                            if (keyEvent.isLongPress()) {
                                FocusSettingDialog.this.mFocusMovingController.startMicroAdjustment(FocusSettingDialog.this.mLabelSeekBar1st.getProgress(), FocusSettingDialog.this.mLabelSeekBar1st.getMin(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mLabelSeekBar1st.getKeyProgressIncrement(), focusMovingControlListener);
                            } else {
                                FocusSettingDialog.this.mFocusMovingController.requestMicroAdjustment(FocusSettingDialog.this.mLabelSeekBar1st.getProgress(), FocusSettingDialog.this.mLabelSeekBar1st.getMin(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mLabelSeekBar1st.getKeyProgressIncrement(), focusMovingControlListener);
                            }
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mFocusMovingController.cancel();
                        return true;
                    case 20:
                        if (keyEvent.getAction() == 0) {
                            FocusSettingDialog.this.cancelTouchFocus();
                            FocusSettingDialog.this.mFocusMovingController.cancel();
                            FocusSettingDialog.this.mLabelSeekBar1st.setSnapProgress(FocusSettingDialog.this.mFocusSeekBar.getProgress());
                            if (keyEvent.isLongPress()) {
                                FocusSettingDialog.this.mFocusMovingController.startMicroAdjustment(FocusSettingDialog.this.mLabelSeekBar1st.getProgress(), FocusSettingDialog.this.mLabelSeekBar1st.getMax(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mLabelSeekBar1st.getKeyProgressIncrement(), focusMovingControlListener);
                            } else {
                                FocusSettingDialog.this.mFocusMovingController.requestMicroAdjustment(FocusSettingDialog.this.mLabelSeekBar1st.getProgress(), FocusSettingDialog.this.mLabelSeekBar1st.getMax(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mLabelSeekBar1st.getKeyProgressIncrement(), focusMovingControlListener);
                            }
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mFocusMovingController.cancel();
                        return true;
                    case 21:
                        if (keyEvent.getAction() == 0) {
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mFocusSeekBar.requestFocus();
                        return true;
                    case 22:
                        if (keyEvent.getAction() == 0) {
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mLabelSeekBar2nd.requestFocus();
                        return true;
                    default:
                        return false;
                }
            }
        });
        this.mLabelSeekBar2nd.setOnKeyListener(new View.OnKeyListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.9
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i, KeyEvent keyEvent) {
                FocusMovingController.FocusMovingControlListener focusMovingControlListener = new FocusMovingController.FocusMovingControlListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.9.1
                    @Override // com.sonymobile.cinemapro.controller.FocusMovingController.FocusMovingControlListener
                    public void onFocusMoved(int i2) {
                        if (FocusSettingDialog.this.mLabelSeekBar2nd == null || FocusSettingDialog.this.mLabelPointerSeekBar2nd == null || FocusSettingDialog.this.mSettings == null) {
                            return;
                        }
                        FocusSettingDialog.this.mLabelSeekBar2nd.setProgress(i2);
                        FocusSettingDialog.this.mLabelPointerSeekBar2nd.setProgress(i2);
                        FocusSettingDialog.this.setFocusLabelPosition2nd(i2);
                    }
                };
                switch (i) {
                    case 19:
                        if (keyEvent.getAction() == 0) {
                            FocusSettingDialog.this.cancelTouchFocus();
                            FocusSettingDialog.this.mFocusMovingController.cancel();
                            FocusSettingDialog.this.mLabelSeekBar2nd.setSnapProgress(FocusSettingDialog.this.mFocusSeekBar.getProgress());
                            if (keyEvent.isLongPress()) {
                                FocusSettingDialog.this.mFocusMovingController.startMicroAdjustment(FocusSettingDialog.this.mLabelSeekBar2nd.getProgress(), FocusSettingDialog.this.mLabelSeekBar2nd.getMin(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mLabelSeekBar2nd.getKeyProgressIncrement(), focusMovingControlListener);
                            } else {
                                FocusSettingDialog.this.mFocusMovingController.requestMicroAdjustment(FocusSettingDialog.this.mLabelSeekBar2nd.getProgress(), FocusSettingDialog.this.mLabelSeekBar2nd.getMin(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mLabelSeekBar2nd.getKeyProgressIncrement(), focusMovingControlListener);
                            }
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mFocusMovingController.cancel();
                        return true;
                    case 20:
                        if (keyEvent.getAction() == 0) {
                            FocusSettingDialog.this.cancelTouchFocus();
                            FocusSettingDialog.this.mFocusMovingController.cancel();
                            FocusSettingDialog.this.mLabelSeekBar2nd.setSnapProgress(FocusSettingDialog.this.mFocusSeekBar.getProgress());
                            if (keyEvent.isLongPress()) {
                                FocusSettingDialog.this.mFocusMovingController.startMicroAdjustment(FocusSettingDialog.this.mLabelSeekBar2nd.getProgress(), FocusSettingDialog.this.mLabelSeekBar2nd.getMax(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mLabelSeekBar2nd.getKeyProgressIncrement(), focusMovingControlListener);
                            } else {
                                FocusSettingDialog.this.mFocusMovingController.requestMicroAdjustment(FocusSettingDialog.this.mLabelSeekBar2nd.getProgress(), FocusSettingDialog.this.mLabelSeekBar2nd.getMax(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mLabelSeekBar2nd.getKeyProgressIncrement(), focusMovingControlListener);
                            }
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mFocusMovingController.cancel();
                        return true;
                    case 21:
                        if (keyEvent.getAction() == 0) {
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mLabelSeekBar1st.requestFocus();
                        return true;
                    case 22:
                        if (keyEvent.getAction() == 0) {
                            return true;
                        }
                        if (keyEvent.getAction() != 1) {
                            return false;
                        }
                        FocusSettingDialog.this.mPullFocusButton1st.requestFocus();
                        return true;
                    default:
                        return false;
                }
            }
        });
    }

    private void setNextFocus() {
        Button button = this.mPullFocusButton1st;
        button.setNextFocusUpId(button.getId());
        this.mPullFocusButton1st.setNextFocusDownId(this.mPullFocusButton2nd.getId());
        this.mPullFocusButton1st.setNextFocusLeftId(this.mLabelSeekBar2nd.getId());
        Button button2 = this.mPullFocusButton1st;
        button2.setNextFocusRightId(button2.getId());
        this.mPullFocusButton2nd.setNextFocusUpId(this.mPullFocusButton1st.getId());
        this.mPullFocusButton2nd.setNextFocusDownId(this.mFocusButtonFar.getId());
        this.mPullFocusButton2nd.setNextFocusLeftId(this.mLabelSeekBar2nd.getId());
        Button button3 = this.mPullFocusButton2nd;
        button3.setNextFocusRightId(button3.getId());
        this.mFocusButtonFar.setNextFocusDownId(this.mFocusButtonNear.getId());
        PressButton pressButton = this.mFocusButtonFar;
        pressButton.setNextFocusRightId(pressButton.getId());
        if (this.mPullFocusButton2nd.getVisibility() == 0) {
            this.mFocusButtonFar.setNextFocusUpId(this.mPullFocusButton2nd.getId());
        } else {
            PressButton pressButton2 = this.mFocusButtonFar;
            pressButton2.setNextFocusUpId(pressButton2.getId());
        }
        if (this.mLabelSeekBar2nd.getVisibility() == 0) {
            this.mFocusButtonFar.setNextFocusLeftId(this.mLabelSeekBar2nd.getId());
        } else {
            this.mFocusButtonFar.setNextFocusLeftId(this.mFocusSeekBar.getId());
        }
        this.mFocusButtonNear.setNextFocusUpId(this.mFocusButtonFar.getId());
        this.mFocusButtonNear.setNextFocusDownId(this.mSettingButton.getId());
        PressButton pressButton3 = this.mFocusButtonNear;
        pressButton3.setNextFocusRightId(pressButton3.getId());
        if (this.mLabelSeekBar2nd.getVisibility() == 0) {
            this.mFocusButtonNear.setNextFocusLeftId(this.mLabelSeekBar2nd.getId());
        } else {
            this.mFocusButtonNear.setNextFocusLeftId(this.mFocusSeekBar.getId());
        }
        this.mSettingButton.setNextFocusUpId(this.mFocusButtonNear.getId());
        View view = this.mSettingButton;
        view.setNextFocusDownId(view.getId());
        this.mSettingButton.setNextFocusRightId(this.mFocusModeButton.getId());
        View view2 = this.mSettingButton;
        view2.setNextFocusLeftId(view2.getId());
        TextView textView = this.mFocusModeButton;
        textView.setNextFocusDownId(textView.getId());
        this.mFocusModeButton.setNextFocusRightId(this.mOkButton.getId());
        if (this.mFocusButtonNear.getVisibility() == 0) {
            this.mFocusModeButton.setNextFocusUpId(this.mFocusButtonNear.getId());
        } else {
            TextView textView2 = this.mFocusModeButton;
            textView2.setNextFocusUpId(textView2.getId());
        }
        if (this.mSettingButton.getVisibility() == 0) {
            this.mFocusModeButton.setNextFocusLeftId(this.mSettingButton.getId());
        } else {
            TextView textView3 = this.mFocusModeButton;
            textView3.setNextFocusLeftId(textView3.getId());
        }
        TextView textView4 = this.mOkButton;
        textView4.setNextFocusDownId(textView4.getId());
        this.mOkButton.setNextFocusLeftId(this.mFocusModeButton.getId());
        TextView textView5 = this.mOkButton;
        textView5.setNextFocusRightId(textView5.getId());
        if (this.mFocusButtonNear.getVisibility() == 0) {
            this.mOkButton.setNextFocusUpId(this.mFocusButtonNear.getId());
        } else {
            TextView textView6 = this.mOkButton;
            textView6.setNextFocusUpId(textView6.getId());
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        this.mSettings = this.mCameraAccessor.getUserSettings();
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
        this.mCameraAccessor.registerSettingValueChangedListener(this.mSettingListener);
        this.mCameraAccessor.registerFocusInfoCallback(this.mFocusInfoCallback);
        CinemaSettings.getInstance().registerCinemaSettingChangedListener(this.mCinemaSettingChangedListener, this.mHandler);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        loadSettings();
        bindListeners();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onPause() {
        this.mFocusMovingController.cancel();
        this.mSettings.commit();
        if (this.mSettings.get(UserSettingKey.FOCUS_RANGE) == FocusRange.MF) {
            cancelTouchFocus();
            this.mSettings.set(FocusRange.MF);
        }
        super.onPause();
    }

    @Override // androidx.fragment.app.Fragment
    public void onStop() {
        this.mCameraAccessor.unregisterSettingValueChangedListener(this.mSettingListener);
        this.mCameraAccessor.unregisterFocusInfoCallback(this.mFocusInfoCallback);
        CinemaSettings.getInstance().unregisterCinemaSettingChangedListener(this.mCinemaSettingChangedListener);
        super.onStop();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog, androidx.fragment.app.Fragment
    public void onDestroyView() {
        this.mSettings = null;
        if (getFragmentManager() != null) {
            getFragmentManager().unregisterFragmentLifecycleCallbacks(this.mFragmentLifecycleCallbacks);
        }
        super.onDestroyView();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getCustomView(LayoutInflater layoutInflater, ViewGroup viewGroup) {
        return layoutInflater.inflate(C1007R.layout.dialog_focus_setting, viewGroup, false);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void onCloseDialog() {
        ResearchUtil.getInstance().setFocusRange(this.mInitialFocusRange, this.mSettings.get(UserSettingKey.FOCUS_RANGE), this.mInitialFocusRangeValue, this.mSettings.getInt(UserSettingKey.FOCUS_RANGE), Event.ChangeSettingAction.SET, Event.ChangeLocation.MENU);
        super.onCloseDialog();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected boolean onClickBack() {
        return super.onClickBack();
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected void requestFocus() {
        if (this.mSettings.get(UserSettingKey.FOCUS_RANGE) == FocusRange.MF) {
            this.mFocusSeekBar.setFocusableInTouchMode(true);
            this.mFocusSeekBar.requestFocus();
        } else {
            this.mFocusModeButton.setFocusableInTouchMode(true);
            this.mFocusModeButton.requestFocus();
        }
    }

    private void bindListeners() {
        this.mSettingButton.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FocusSettingDialog.this.mFocusMovingController.cancel();
                FocusSettingDialog.this.showDialog(new FocusDetailSettingDialog(), BaseDialog.TAG_SETTING_DIALOG, 101);
            }
        });
        this.mFocusModeButton.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FocusSettingDialog.this.mFocusMovingController.cancel();
                if (FocusSettingDialog.this.mSettings.get(UserSettingKey.FOCUS_RANGE) == FocusRange.AF) {
                    FocusSettingDialog.this.mSettings.set(FocusRange.MF);
                    FocusSettingDialog.this.mFocusModeButton.setText(C1007R.string.cinema_rec_auto_focus_txt);
                } else {
                    FocusSettingDialog.this.mSettings.set(FocusRange.AF);
                    FocusSettingDialog.this.mFocusModeButton.setText(C1007R.string.cinema_rec_manual_focus_txt);
                }
            }
        });
        this.mLabelSeekBar1st.setOnSeekBarChangeListener(new OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.12
            @Override // com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
                FocusSettingDialog.this.mFocusMovingController.cancel();
                FocusSettingDialog.this.mLabelSeekBar1st.setSnapProgress(FocusSettingDialog.this.mFocusSeekBar.getProgress());
            }

            @Override // com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                super.onProgressChanged(seekBar, i, z);
                FocusSettingDialog.this.mLabelPointerSeekBar1st.setProgress(i);
            }

            @Override // com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                FocusSettingDialog.this.mLabelPointerSeekBar1st.setProgress(seekBar.getProgress());
                FocusSettingDialog.this.setFocusLabelPosition1st(seekBar.getProgress());
            }
        });
        this.mLabelSeekBar2nd.setOnSeekBarChangeListener(new OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.13
            @Override // com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
                FocusSettingDialog.this.mFocusMovingController.cancel();
                FocusSettingDialog.this.mLabelSeekBar2nd.setSnapProgress(FocusSettingDialog.this.mFocusSeekBar.getProgress());
            }

            @Override // com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                super.onProgressChanged(seekBar, i, z);
                FocusSettingDialog.this.mLabelPointerSeekBar2nd.setProgress(i);
            }

            @Override // com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                FocusSettingDialog.this.mLabelPointerSeekBar2nd.setProgress(seekBar.getProgress());
                FocusSettingDialog.this.setFocusLabelPosition2nd(seekBar.getProgress());
            }
        });
        this.mPullFocusButton1st.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.14
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FocusSettingDialog.this.cancelTouchFocus();
                FocusSettingDialog.this.mFocusMovingController.startMoveFocus(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.getFocusLabelPosition1st(), FocusSettingDialog.this.getFocusSpeed(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusMovingControlListener);
                ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.POS_A);
            }
        });
        this.mPullFocusButton2nd.setOnClickListener(new View.OnClickListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.15
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                FocusSettingDialog.this.cancelTouchFocus();
                FocusSettingDialog.this.mFocusMovingController.startMoveFocus(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.getFocusLabelPosition2nd(), FocusSettingDialog.this.getFocusSpeed(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusMovingControlListener);
                ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.POS_B);
            }
        });
        this.mFocusButtonFar.setOnPressButtonEventListener(new PressButton.OnPressButtonEventListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.16
            @Override // com.sonymobile.cinemapro.view.widget.PressButton.OnPressButtonEventListener
            public void onPress(View view, boolean z) {
                FocusSettingDialog.this.cancelTouchFocus();
                if (z) {
                    FocusSettingDialog.this.mFocusMovingController.startMicroAdjustment(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.mFocusSeekBar.getMin(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusMovingControlListener);
                    if (FocusSettingDialog.this.mIsFocusingByVolumeKey) {
                        ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.VOL_PLUS);
                        return;
                    } else {
                        ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.UP);
                        return;
                    }
                }
                FocusSettingDialog.this.mFocusMovingController.cancel();
            }

            @Override // com.sonymobile.cinemapro.view.widget.PressButton.OnPressButtonEventListener
            public void onClick(View view) {
                FocusSettingDialog.this.cancelTouchFocus();
                FocusSettingDialog.this.mFocusMovingController.requestMicroAdjustment(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.mFocusSeekBar.getMin(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusMovingControlListener);
            }
        });
        this.mFocusButtonNear.setOnPressButtonEventListener(new PressButton.OnPressButtonEventListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.17
            @Override // com.sonymobile.cinemapro.view.widget.PressButton.OnPressButtonEventListener
            public void onPress(View view, boolean z) {
                FocusSettingDialog.this.cancelTouchFocus();
                if (z) {
                    FocusSettingDialog.this.mFocusMovingController.startMicroAdjustment(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.mFocusSeekBar.getMax(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusMovingControlListener);
                    if (FocusSettingDialog.this.mIsFocusingByVolumeKey) {
                        ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.VOL_MINUS);
                        return;
                    } else {
                        ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.DOWN);
                        return;
                    }
                }
                FocusSettingDialog.this.mFocusMovingController.cancel();
            }

            @Override // com.sonymobile.cinemapro.view.widget.PressButton.OnPressButtonEventListener
            public void onClick(View view) {
                FocusSettingDialog.this.cancelTouchFocus();
                FocusSettingDialog.this.mFocusMovingController.requestMicroAdjustment(FocusSettingDialog.this.mFocusSeekBar.getProgress(), FocusSettingDialog.this.mFocusSeekBar.getMax(), ((CaptureFps) FocusSettingDialog.this.mSettings.get(UserSettingKey.CAPTURE_FPS)).getCaptureFpsIntValue(), FocusSettingDialog.this.mFocusMovingControlListener);
            }
        });
        this.mFocusSeekBar.setOnSeekBarChangeListener(new OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.18
            @Override // com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
                FocusSettingDialog.this.cancelTouchFocus();
                FocusSettingDialog.this.mFocusMovingController.cancel();
                FocusSettingDialog.this.mSettings.setInt(UserSettingKey.FOCUS_RANGE, seekBar.getProgress());
                if (FocusSettingDialog.this.mSettings.get(UserSettingKey.FOCUS_RANGE) == FocusRange.AF) {
                    FocusSettingDialog.this.mSettings.set(FocusRange.MF);
                }
                ResearchUtil.getInstance().sendFocusChangedEvent(Event.Afkey.CENTER);
            }

            @Override // com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.OnSeekBarChangeListener, android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
                if (z) {
                    FocusSettingDialog.this.mSettings.setInt(UserSettingKey.FOCUS_RANGE, i);
                    FocusSettingDialog.this.mSettings.set(FocusRange.MF);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cancelTouchFocus() {
        if (CamLog.DEBUG) {
            CamLog.m77d("cancel touch focus");
        }
        this.mCameraAccessor.requestClearFocus();
        View view = getView();
        if (view != null) {
            ((TouchAutoFocusView) view.findViewById(C1007R.id.touch_focus_area)).removeChild();
        }
    }

    private void loadSettings() {
        this.mInitialFocusRange = this.mSettings.get(UserSettingKey.FOCUS_RANGE);
        this.mInitialFocusRangeValue = this.mSettings.getInt(UserSettingKey.FOCUS_RANGE);
        bindInitialSettings();
    }

    private void bindInitialSettings() {
        changeDisplay(this.mInitialFocusRange);
        if (this.mSettings.get(UserSettingKey.FOCUS_RANGE) == FocusRange.AF) {
            this.mFocusModeButton.setText(C1007R.string.cinema_rec_manual_focus_txt);
        } else {
            this.mFocusModeButton.setText(C1007R.string.cinema_rec_auto_focus_txt);
        }
        this.mFocusSeekBar.setMax(999);
        this.mFocusSeekBar.setProgress(this.mInitialFocusRangeValue);
        this.mLabelSeekBar1st.setMax(999);
        this.mLabelSeekBar1st.setProgress(getFocusLabelPosition1st());
        this.mLabelPointerSeekBar1st.setMax(999);
        this.mLabelPointerSeekBar1st.setProgress(getFocusLabelPosition1st());
        this.mLabelSeekBar2nd.setMax(999);
        this.mLabelSeekBar2nd.setProgress(getFocusLabelPosition2nd());
        this.mLabelPointerSeekBar2nd.setMax(999);
        this.mLabelPointerSeekBar2nd.setProgress(getFocusLabelPosition2nd());
        setTouchFocus(this.mInitialFocusRange);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setTouchFocus(UserSettingValue userSettingValue) {
        if (userSettingValue == FocusRange.AF) {
            disableTouchFocus();
        } else {
            enableTouchFocus();
        }
    }

    private void enableTouchFocus() {
        View view = getView();
        if (view == null) {
            return;
        }
        TouchAutoFocusView touchAutoFocusView = (TouchAutoFocusView) view.findViewById(C1007R.id.touch_focus_area);
        touchAutoFocusView.setVisibility(0);
        touchAutoFocusView.setCallback(null);
        touchAutoFocusView.setCallback(new TouchAutoFocusView.PreviewTouchListener() { // from class: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog.19
            @Override // com.sonymobile.cinemapro.view.widget.TouchAutoFocusView.PreviewTouchListener
            public void onTouch(Rect rect) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("start touch focus");
                }
                FocusSettingDialog.this.mFocusMovingController.cancel();
                FocusSettingDialog.this.mCameraAccessor.requestClearFocus();
                FocusSettingDialog.this.mCameraAccessor.requestForceTouchFocusMode();
                FocusSettingDialog.this.mCameraAccessor.requestNotifyTouchedPosition(rect);
            }
        });
    }

    private void disableTouchFocus() {
        View view = getView();
        if (view == null) {
            return;
        }
        TouchAutoFocusView touchAutoFocusView = (TouchAutoFocusView) view.findViewById(C1007R.id.touch_focus_area);
        touchAutoFocusView.setVisibility(8);
        touchAutoFocusView.removeChild();
        touchAutoFocusView.setCallback(null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void changeDisplay(UserSettingValue userSettingValue) {
        boolean z = userSettingValue != FocusRange.AF;
        int i = z ? 0 : 4;
        this.mFocusSeekBar.setEnabled(z);
        this.mFocusButtonFar.setVisibility(i);
        this.mFocusButtonNear.setVisibility(i);
        this.mSettingButton.setVisibility(i);
        int i2 = (z && getFocusLabelEnabled()) ? 0 : 4;
        this.mLabelSeekBar1st.setVisibility(i2);
        this.mLabelPointerSeekBar1st.setVisibility(i2);
        this.mPullFocusButton1st.setVisibility(i2);
        this.mLabelSeekBar2nd.setVisibility(i2);
        this.mLabelPointerSeekBar2nd.setVisibility(i2);
        this.mPullFocusButton2nd.setVisibility(i2);
        setNextFocus();
    }

    private boolean getFocusLabelEnabled() {
        return ((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getFocusLabelPosition1st() {
        return ((Integer) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_1ST)).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getFocusLabelPosition2nd() {
        return ((Integer) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_2ND)).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float getFocusSpeed() {
        return ((FocusSpeed) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED)).getFocusSpeedValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setFocusLabelPosition1st(int i) {
        CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_1ST, Integer.valueOf(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setFocusLabelPosition2nd(int i) {
        CinemaSettings.getInstance().set(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_2ND, Integer.valueOf(i));
    }

    private static class OnSeekBarChangeListener implements SeekBar.OnSeekBarChangeListener {
        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
        }

        private OnSeekBarChangeListener() {
        }
    }

    private boolean consumeKeyManualFocus(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
        PressButton pressButton;
        if (this.mSettings.get(UserSettingKey.FOCUS_RANGE) == FocusRange.AF) {
            return true;
        }
        if (C129922.f307x8860e312[translatedKeyCode.ordinal()] == 1) {
            pressButton = this.mFocusButtonFar;
        } else {
            pressButton = this.mFocusButtonNear;
        }
        if (pressButton != null) {
            if (keyEvent.getAction() == 0) {
                if (keyEvent.getRepeatCount() == 0) {
                    this.mIsFocusingByVolumeKey = true;
                    pressButton.setPressed(true);
                }
            } else {
                this.mIsFocusingByVolumeKey = false;
                pressButton.setPressed(false);
            }
        }
        return true;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.view.settingdialog.FocusSettingDialog$22 */
    static /* synthetic */ class C129922 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$keytranslator$KeyEventTranslator$TranslatedKeyCode */
        static final /* synthetic */ int[] f307x8860e312;

        static {
            int[] iArr = new int[KeyEventTranslator.TranslatedKeyCode.values().length];
            f307x8860e312 = iArr;
            try {
                iArr[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_UP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f307x8860e312[KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_DOWN.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected boolean onKeyEvent(KeyEventTranslator.TranslatedKeyCode translatedKeyCode, KeyEvent keyEvent) {
        if (translatedKeyCode == KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_UP || translatedKeyCode == KeyEventTranslator.TranslatedKeyCode.MANUAL_FOCUS_DOWN) {
            return consumeKeyManualFocus(translatedKeyCode, keyEvent);
        }
        return super.onKeyEvent(translatedKeyCode, keyEvent);
    }

    @Override // com.sonymobile.cinemapro.view.settingdialog.BaseDialog
    protected View getInitialFocusView() {
        return this.mFocusSeekBar;
    }
}
