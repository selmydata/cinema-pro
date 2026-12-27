package com.sonyericsson.album.video.player;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.UserSetting;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
class PlayerControllerExpandView extends LinearLayout {
    private static final float BUTTON_DISABLE_ALPHA = 0.5f;
    private static final float BUTTON_ENABLE_ALPHA = 1.0f;
    private static final int FLASH_TIME = 10000;
    private Capability mCapability;
    private VideoPlayerControllerWrapper mController;
    private final List<LinearLayout> mLinearLayoutList;
    private IPlayerControllerExpandViewListener mListener;
    private final View.OnClickListener mOnClickListenerFlashForwardButton;
    private final View.OnClickListener mOnClickListenerFlashRewindButton;
    private final View.OnClickListener mOnClickListenerManualRotation;
    private final View.OnClickListener mOnClickListenerPlayModeButton;
    private final View.OnTouchListener mOnTouchListener;
    private int mOrientation;
    private PlayerViewsController mPlayerViewsController;
    private SeekBarController mSeekBarController;
    private final UserSetting.UserSettingListener mUserSettingListener;
    private final Map<ButtonType, View> mViewMap;

    enum ButtonType {
        FlashBackward,
        FlashFoward,
        PlayMode,
        ManualRotate
    }

    interface IPlayerControllerExpandViewListener {
        void onClick(ButtonType buttonType);

        void onTouch(MotionEvent motionEvent);
    }

    private boolean hasRotationButtonInNavBar() {
        return true;
    }

    public PlayerControllerExpandView(Context context) {
        super(context);
        this.mViewMap = new HashMap();
        this.mLinearLayoutList = new ArrayList();
        this.mOrientation = 1;
        this.mOnClickListenerManualRotation = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.callListener(ButtonType.ManualRotate);
            }
        };
        this.mOnClickListenerPlayModeButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.callListener(ButtonType.PlayMode);
            }
        };
        this.mOnClickListenerFlashForwardButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.startFlash(true);
                PlayerControllerExpandView.this.callListener(ButtonType.FlashFoward);
            }
        };
        this.mOnClickListenerFlashRewindButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.startFlash(false);
                PlayerControllerExpandView.this.callListener(ButtonType.FlashBackward);
            }
        };
        this.mUserSettingListener = new UserSetting.UserSettingListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.5
            @Override // com.sonyericsson.album.video.common.UserSetting.UserSettingListener
            public void onSharedPreferenceChanged(String str) {
                if (Constants.PLAY_MODE_PREFS.equals(str)) {
                    PlayerControllerExpandView.this.updatePlayModeButton();
                }
            }
        };
        this.mOnTouchListener = new View.OnTouchListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                PlayerControllerExpandView.this.mListener.onTouch(motionEvent);
                return false;
            }
        };
    }

    public PlayerControllerExpandView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mViewMap = new HashMap();
        this.mLinearLayoutList = new ArrayList();
        this.mOrientation = 1;
        this.mOnClickListenerManualRotation = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.callListener(ButtonType.ManualRotate);
            }
        };
        this.mOnClickListenerPlayModeButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.callListener(ButtonType.PlayMode);
            }
        };
        this.mOnClickListenerFlashForwardButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.startFlash(true);
                PlayerControllerExpandView.this.callListener(ButtonType.FlashFoward);
            }
        };
        this.mOnClickListenerFlashRewindButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.startFlash(false);
                PlayerControllerExpandView.this.callListener(ButtonType.FlashBackward);
            }
        };
        this.mUserSettingListener = new UserSetting.UserSettingListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.5
            @Override // com.sonyericsson.album.video.common.UserSetting.UserSettingListener
            public void onSharedPreferenceChanged(String str) {
                if (Constants.PLAY_MODE_PREFS.equals(str)) {
                    PlayerControllerExpandView.this.updatePlayModeButton();
                }
            }
        };
        this.mOnTouchListener = new View.OnTouchListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                PlayerControllerExpandView.this.mListener.onTouch(motionEvent);
                return false;
            }
        };
    }

    public PlayerControllerExpandView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mViewMap = new HashMap();
        this.mLinearLayoutList = new ArrayList();
        this.mOrientation = 1;
        this.mOnClickListenerManualRotation = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.callListener(ButtonType.ManualRotate);
            }
        };
        this.mOnClickListenerPlayModeButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.callListener(ButtonType.PlayMode);
            }
        };
        this.mOnClickListenerFlashForwardButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.startFlash(true);
                PlayerControllerExpandView.this.callListener(ButtonType.FlashFoward);
            }
        };
        this.mOnClickListenerFlashRewindButton = new View.OnClickListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayerControllerExpandView.this.startFlash(false);
                PlayerControllerExpandView.this.callListener(ButtonType.FlashBackward);
            }
        };
        this.mUserSettingListener = new UserSetting.UserSettingListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.5
            @Override // com.sonyericsson.album.video.common.UserSetting.UserSettingListener
            public void onSharedPreferenceChanged(String str) {
                if (Constants.PLAY_MODE_PREFS.equals(str)) {
                    PlayerControllerExpandView.this.updatePlayModeButton();
                }
            }
        };
        this.mOnTouchListener = new View.OnTouchListener() { // from class: com.sonyericsson.album.video.player.PlayerControllerExpandView.6
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                PlayerControllerExpandView.this.mListener.onTouch(motionEvent);
                return false;
            }
        };
    }

    void init(Capability capability, IPlayerControllerExpandViewListener iPlayerControllerExpandViewListener, SeekBarController seekBarController, VideoPlayerControllerWrapper videoPlayerControllerWrapper, PlayerViewsController playerViewsController, int i, boolean z) {
        if (capability == null || iPlayerControllerExpandViewListener == null || seekBarController == null || videoPlayerControllerWrapper == null || playerViewsController == null) {
            throw new IllegalArgumentException("parameters must not be null");
        }
        this.mCapability = capability;
        this.mListener = iPlayerControllerExpandViewListener;
        this.mSeekBarController = seekBarController;
        this.mController = videoPlayerControllerWrapper;
        this.mPlayerViewsController = playerViewsController;
        this.mOrientation = i;
        if (!z) {
            setupManualRotateButton();
        }
        setupSecFlashButtons();
        setupPlayModeButton();
        updateButtonLayout();
        setFocusHandlingFromSeekbar();
        UserSetting.getInstance(getContext()).addListener(this.mUserSettingListener);
        initLayout(getActiveView());
    }

    void setButtonVisibility(ButtonType buttonType, boolean z) {
        View view = this.mViewMap.get(buttonType);
        if (view != null) {
            if (z) {
                showButtonLayout(view, false);
            } else {
                hideButtonLayout(view);
            }
        }
    }

    void destroy() {
        UserSetting.getInstance(getContext()).removeListener(this.mUserSettingListener);
        Iterator<View> it = this.mViewMap.values().iterator();
        while (it.hasNext()) {
            it.next().setOnClickListener(null);
        }
        this.mViewMap.clear();
        this.mLinearLayoutList.clear();
        this.mSeekBarController = null;
        this.mController = null;
    }

    boolean isExpandable() {
        for (View view : this.mViewMap.values()) {
            if (view != null && view.getVisibility() == 0) {
                return true;
            }
        }
        return false;
    }

    void updateFlashButtonsVisibility() {
        boolean z = this.mCapability.isEnableSecFlash() && this.mController.getDuration() >= 10000;
        setButtonVisibility(ButtonType.FlashBackward, z);
        setButtonVisibility(ButtonType.FlashFoward, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updatePlayModeButton() {
        int i;
        int i2;
        View view = this.mViewMap.get(ButtonType.PlayMode);
        if (view == null) {
            return;
        }
        int i3 = C07277.f113x3d23365d[UserSetting.getInstance(getContext()).getPlayMode().ordinal()];
        boolean z = false;
        if (i3 == 1) {
            i = C0686R.drawable.mvp_playmode_one_icn;
            i2 = C0686R.string.mvp_playmode_one_txt;
        } else if (i3 == 2) {
            i = C0686R.drawable.mvp_playmode_sequence_icn;
            i2 = C0686R.string.mvp_playmode_sequence_txt;
        } else if (i3 == 3) {
            i = C0686R.drawable.mvp_playmode_sequence_repeat_icn;
            int i4 = C0686R.string.mvp_playmode_sequence_repeat_txt;
            setupButtonText(view, C0686R.string.mvp_playmode_all_txt);
            z = true;
            i2 = i4;
        } else if (i3 == 4) {
            i = C0686R.drawable.mvp_playmode_one_repeat_icn;
            i2 = C0686R.string.mvp_playmode_one_repeat_txt;
        } else {
            Logger.m66e("Illegal play mode is set!");
            return;
        }
        setButtonImageResource(view, i, i2);
        showButtonLayout(view, z);
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.video.player.PlayerControllerExpandView$7 */
    static /* synthetic */ class C07277 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$common$UserSetting$PlayMode */
        static final /* synthetic */ int[] f113x3d23365d;

        static {
            int[] iArr = new int[UserSetting.PlayMode.values().length];
            f113x3d23365d = iArr;
            try {
                iArr[UserSetting.PlayMode.PLAY_MODE_ONE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f113x3d23365d[UserSetting.PlayMode.PLAY_MODE_SEQUENTIAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f113x3d23365d[UserSetting.PlayMode.PLAY_MODE_SEQUENTIAL_REPEAT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f113x3d23365d[UserSetting.PlayMode.PLAY_MODE_ONE_REPEAT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    private List<View> getActiveView() {
        ArrayList arrayList = new ArrayList();
        for (ButtonType buttonType : ButtonType.values()) {
            View view = this.mViewMap.get(buttonType);
            if (view != null) {
                arrayList.add(view);
            }
        }
        return arrayList;
    }

    private void initLayout(List<View> list) {
        int integer = getResources().getInteger(C0686R.integer.player_controller_expand_view_max_column);
        int integer2 = getResources().getInteger(C0686R.integer.player_controller_expand_view_max_row);
        LinearLayout linearLayoutCreateLinearLayout = createLinearLayout();
        this.mLinearLayoutList.add(linearLayoutCreateLinearLayout);
        int i = 0;
        int i2 = 1;
        for (View view : list) {
            if (i >= integer) {
                if (i2 >= integer2) {
                    break;
                }
                linearLayoutCreateLinearLayout = createLinearLayout();
                this.mLinearLayoutList.add(linearLayoutCreateLinearLayout);
                i2++;
                i = 0;
            }
            linearLayoutCreateLinearLayout.addView(view);
            i++;
        }
        setupBaseLinearLayout(this.mLinearLayoutList);
    }

    private void setupBaseLinearLayout(List<LinearLayout> list) {
        LinearLayout linearLayout = (LinearLayout) findViewById(C0686R.id.controller_expand_grid_layout);
        linearLayout.removeAllViews();
        boolean z = getResources().getInteger(C0686R.integer.player_controller_expand_view_column_num_scroll_spec) > 0;
        for (LinearLayout linearLayout2 : list) {
            if (z) {
                HorizontalScrollView horizontalScrollView = new HorizontalScrollView(getContext());
                horizontalScrollView.setLayoutParams(new FrameLayout.LayoutParams(-1, -2));
                horizontalScrollView.addView(linearLayout2);
                horizontalScrollView.setOnTouchListener(this.mOnTouchListener);
                linearLayout.addView(horizontalScrollView);
            } else {
                linearLayout.addView(linearLayout2);
            }
        }
    }

    private LinearLayout createLinearLayout() {
        LinearLayout linearLayout = new LinearLayout(getContext());
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        linearLayout.setOrientation(0);
        linearLayout.setLayoutParams(layoutParams);
        return linearLayout;
    }

    private void setupPlayModeButton() {
        if (this.mCapability.isEnablePlayMode()) {
            setupButtonLayout(ButtonType.PlayMode, this.mOnClickListenerPlayModeButton, C0686R.drawable.mvp_playmode_one_icn, C0686R.string.mvp_playmode_one_txt);
            updatePlayModeButton();
        }
    }

    private void setButtonImageResource(View view, int i, int i2) {
        ImageView imageView;
        if (view == null || (imageView = (ImageView) view.findViewById(C0686R.id.item_button_image)) == null) {
            return;
        }
        imageView.setBackgroundResource(i);
        imageView.setContentDescription(i2 != -1 ? getContext().getString(i2) : "");
    }

    private boolean isStretchEnable() {
        if (this.mOrientation == 1) {
            return false;
        }
        return this.mPlayerViewsController.isStreachable();
    }

    private boolean isShrinkEnable() {
        if (this.mOrientation == 1) {
            return false;
        }
        return this.mPlayerViewsController.isShrinkable();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void callListener(ButtonType buttonType) {
        IPlayerControllerExpandViewListener iPlayerControllerExpandViewListener = this.mListener;
        if (iPlayerControllerExpandViewListener != null) {
            iPlayerControllerExpandViewListener.onClick(buttonType);
        }
    }

    private void setupButtonLayout(ButtonType buttonType, View.OnClickListener onClickListener, int i, int i2) {
        View viewInflate = LayoutInflater.from(getContext()).inflate(C0686R.layout.player_item_button_layout, (ViewGroup) null);
        setupButtonImage(viewInflate, onClickListener, i, i2);
        this.mViewMap.put(buttonType, viewInflate);
        showButtonLayout(viewInflate, false);
    }

    private void setupButtonImage(View view, View.OnClickListener onClickListener, int i, int i2) {
        ImageView imageView = (ImageView) view.findViewById(C0686R.id.item_button_image);
        if (imageView != null) {
            imageView.setOnClickListener(onClickListener);
            imageView.setScaleType(ImageView.ScaleType.CENTER);
            imageView.setBackgroundResource(i);
            imageView.setOnTouchListener(this.mOnTouchListener);
            imageView.setContentDescription(i2 != -1 ? getContext().getString(i2) : "");
        }
    }

    private void setupButtonText(View view, int i) {
        TextView textView = (TextView) view.findViewById(C0686R.id.item_button_text);
        if (textView != null) {
            textView.setText(i);
        }
    }

    private void showButtonLayout(View view, boolean z) {
        if (view != null) {
            view.setVisibility(0);
            TextView textView = (TextView) view.findViewById(C0686R.id.item_button_text);
            if (textView != null) {
                textView.setVisibility(z ? 0 : 8);
            }
        }
    }

    private void hideButtonLayout(View view) {
        if (view != null) {
            view.setVisibility(8);
        }
    }

    public void updateButtonLayout() {
        if (hasRotationButtonInNavBar()) {
            return;
        }
        setButtonVisibility(ButtonType.ManualRotate, true);
    }

    private void setupManualRotateButton() {
        setupButtonLayout(ButtonType.ManualRotate, this.mOnClickListenerManualRotation, C0686R.drawable.mvp_playmode_screenfit, C0686R.string.mvp_accessibility_screen_rotation_txt);
        if (hasRotationButtonInNavBar()) {
            setButtonVisibility(ButtonType.ManualRotate, false);
        } else {
            setButtonVisibility(ButtonType.ManualRotate, true);
        }
    }

    private void setupSecFlashButtons() {
        setupButtonLayout(ButtonType.FlashFoward, this.mOnClickListenerFlashForwardButton, C0686R.drawable.mvp_flash_forward_10sec_icn, C0686R.string.mvp_accessibility_flash_forward_10_txt);
        setupButtonLayout(ButtonType.FlashBackward, this.mOnClickListenerFlashRewindButton, C0686R.drawable.mvp_flash_backward_10sec_icn, C0686R.string.mvp_accessibility_flash_backward_10_txt);
        updateFlashButtonsVisibility();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startFlash(boolean z) {
        VideoPlayerControllerWrapper videoPlayerControllerWrapper;
        SeekBarController seekBarController = this.mSeekBarController;
        if (seekBarController == null || seekBarController.isSeeking() || (videoPlayerControllerWrapper = this.mController) == null) {
            return;
        }
        if (z) {
            if (this.mSeekBarController.isBuffering()) {
                SeekBarController seekBarController2 = this.mSeekBarController;
                if (!seekBarController2.isInBufferingRange(seekBarController2.getCurrentProgress() + 10000)) {
                    return;
                }
            }
            this.mController.flashForward(10000);
            return;
        }
        videoPlayerControllerWrapper.flashRewind(10000);
    }

    private int getCurrentProgress() {
        SeekBarController seekBarController = this.mSeekBarController;
        if (seekBarController != null) {
            return seekBarController.getCurrentProgress();
        }
        return 0;
    }

    private void setButtonEnabled(ButtonType buttonType, boolean z) {
        View view;
        ImageView imageView;
        if (this.mViewMap.isEmpty() || (view = this.mViewMap.get(buttonType)) == null || (imageView = (ImageView) view.findViewById(C0686R.id.item_button_image)) == null) {
            return;
        }
        if (z) {
            imageView.setEnabled(true);
            imageView.setClickable(true);
            imageView.setFocusable(true);
            imageView.setAlpha(1.0f);
            return;
        }
        imageView.setEnabled(false);
        imageView.setClickable(false);
        imageView.setFocusable(false);
        imageView.setAlpha(0.5f);
    }

    boolean isFlashForwardButtonEnabled() {
        if (this.mSeekBarController == null || this.mController == null) {
            return false;
        }
        int currentProgress = getCurrentProgress();
        if (this.mSeekBarController.isBuffering()) {
            currentProgress += 10000;
        }
        return this.mSeekBarController.isInBufferingRange(currentProgress) && this.mController.getDuration() > currentProgress;
    }

    boolean isFlashBackwardButtonEnabled() {
        return getCurrentProgress() > 0;
    }

    void setFlashButtonEnabled(boolean z, boolean z2) {
        setButtonEnabled(ButtonType.FlashBackward, z);
        setButtonEnabled(ButtonType.FlashFoward, z2);
    }

    @Override // android.view.View
    public void setVisibility(int i) {
        super.setVisibility(i);
        setFocusHandlingFromSeekbar();
    }

    private void setFocusHandlingFromSeekbar() {
        View seekBar;
        SeekBarController seekBarController = this.mSeekBarController;
        if (seekBarController == null || (seekBar = seekBarController.getSeekBar()) == null) {
            return;
        }
        if (getVisibility() == 0 && isExpandable()) {
            seekBar.setNextFocusDownId(C0686R.id.item_button_image);
        } else {
            seekBar.setNextFocusDownId(-1);
        }
    }
}
