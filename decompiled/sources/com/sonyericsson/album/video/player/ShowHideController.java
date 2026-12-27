package com.sonyericsson.album.video.player;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Message;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.DeviceProperty;
import com.sonyericsson.album.video.widget.SystemUiVisibilitySetter;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class ShowHideController {
    private static final long ANIMATION_TIME = 175;
    private static final int MSG_HIDE = 0;
    private static final int MSG_HIDE_CONTROLLER = 1;
    private static final int MSG_HIDE_EXTRA_REVERSE = 3;
    private static final int MSG_HIDE_NAVIGATION_MENU = 2;
    private static final int MSG_SHOW = 4;
    private static final int MSG_SHOW_EXTRA_REVERSE = 5;
    private static final int MSG_SHOW_NAVIGATION_MENU = 6;
    private final AccessibilityManager mAccessibilityManager;
    private final ActionBarController mActionBarController;
    private final Activity mActivity;
    private PlayerControllerView mControllerView;
    private boolean mEnableHide;
    private View mExtraReverseToggleTargetView;
    private View mExtraTargetView;
    private final Animation mFadeInAnimation;
    private final Animation mFadeOutAnimation;
    private final OnShowHideListener mOnShowHideListener;
    private View mRootView;
    private final ShowHideHandler mShowHideHandler;
    private final ShowHideHandlerTask mShowHideHandlerTask;

    interface OnShowHideListener {
        void onHide();

        void onHideAnimationEnd();

        void onRequestBackGroundClear();

        void onRequestBackGroundSettings();

        void onShow();
    }

    /* JADX WARN: Multi-variable type inference failed */
    ShowHideController(Activity activity, ActionBarController actionBarController, View view, OnShowHideListener onShowHideListener) {
        Object[] objArr = 0;
        ShowHideHandlerTask showHideHandlerTask = new ShowHideHandlerTask();
        this.mShowHideHandlerTask = showHideHandlerTask;
        if (activity == null || actionBarController == null || view == null) {
            throw new IllegalArgumentException("parameters are not allowed to be null");
        }
        this.mActivity = activity;
        this.mActionBarController = actionBarController;
        this.mOnShowHideListener = onShowHideListener;
        this.mAccessibilityManager = (AccessibilityManager) activity.getSystemService("accessibility");
        this.mShowHideHandler = new ShowHideHandler(showHideHandlerTask);
        Animation animationLoadAnimation = AnimationUtils.loadAnimation(activity, C0686R.anim.overlay_fade_in);
        this.mFadeInAnimation = animationLoadAnimation;
        animationLoadAnimation.setDuration(ANIMATION_TIME);
        Animation animationLoadAnimation2 = AnimationUtils.loadAnimation(activity, C0686R.anim.overlay_fade_out);
        this.mFadeOutAnimation = animationLoadAnimation2;
        animationLoadAnimation2.setDuration(ANIMATION_TIME);
        animationLoadAnimation2.setAnimationListener(new Animation.AnimationListener() { // from class: com.sonyericsson.album.video.player.ShowHideController.1
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                if (ShowHideController.this.mOnShowHideListener != null) {
                    ShowHideController.this.mOnShowHideListener.onRequestBackGroundClear();
                }
            }
        });
        enableHide(true);
        setRootView(view);
    }

    private void setRootView(View view) {
        if (view == null) {
            throw new IllegalArgumentException("root view is not allowed to be null");
        }
        View view2 = this.mRootView;
        if (view2 != view) {
            if (view2 != null) {
                setSystemBarsVisibility(this.mActivity, true);
            }
            this.mRootView = view;
            PlayerControllerView playerControllerView = this.mControllerView;
            if (playerControllerView != null) {
                playerControllerView.clearAnimation();
                this.mControllerView.setVisibility(8);
            }
            PlayerControllerView playerControllerView2 = (PlayerControllerView) view.findViewById(C0686R.id.controller_view);
            this.mControllerView = playerControllerView2;
            if (playerControllerView2 == null) {
                throw new IllegalArgumentException("controller view is not found");
            }
        }
    }

    void setExtraTargetView(View view) {
        this.mExtraTargetView = view;
    }

    void setExtraReverseToggleTargetView(View view) {
        this.mExtraReverseToggleTargetView = view;
    }

    void cancelShowHideRequest() {
        this.mShowHideHandler.clear();
    }

    void hide(int i) {
        this.mShowHideHandler.hide(i);
    }

    void hidePlayController(int i) {
        this.mShowHideHandler.hidePlayController(i);
    }

    void hideNavigation(int i) {
        this.mShowHideHandler.hideNavigation(i);
    }

    void hideExtraReverseTargetView(int i) {
        this.mShowHideHandler.hideExtraReverseTargetView(i);
    }

    void show() {
        this.mShowHideHandler.show();
    }

    void showAndDelayedHide() {
        PlayerControllerView playerControllerView = this.mControllerView;
        if (playerControllerView == null) {
            this.mShowHideHandler.showAndDelayedHide();
            return;
        }
        if (playerControllerView.isPlaying() && !this.mControllerView.isSeeking()) {
            if (this.mControllerView.isWinding()) {
                this.mShowHideHandler.show();
                return;
            } else {
                this.mShowHideHandler.showAndDelayedHide();
                return;
            }
        }
        this.mShowHideHandler.show();
    }

    void showExtraReverseTargetView() {
        this.mShowHideHandler.showExtraReverseTargetView();
    }

    void showNavigation() {
        this.mShowHideHandler.showNavigation();
    }

    boolean isShowing() {
        return this.mControllerView.getVisibility() == 0;
    }

    boolean isShowExtraReverseView() {
        View view = this.mExtraReverseToggleTargetView;
        return view != null && view.getVisibility() == 0;
    }

    boolean isHideEnabled() {
        return this.mEnableHide;
    }

    void enableHide(boolean z) {
        if (this.mAccessibilityManager.isTouchExplorationEnabled()) {
            z = false;
        }
        this.mEnableHide = z;
    }

    void initPlayerModeDisplay() {
        OnShowHideListener onShowHideListener;
        setSystemBarsVisibility(this.mActivity, false);
        PlayerControllerView playerControllerView = this.mControllerView;
        if (playerControllerView != null && playerControllerView.isInitialized()) {
            boolean zIsPlaying = this.mControllerView.isPlaying();
            if (zIsPlaying && (onShowHideListener = this.mOnShowHideListener) != null) {
                onShowHideListener.onRequestBackGroundClear();
            }
            if (!zIsPlaying || !isHideEnabled()) {
                showControllerView();
                showActionBar(false);
                showSystemBars();
            }
        }
        if (this.mAccessibilityManager.isTouchExplorationEnabled()) {
            show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showControllerView() {
        if (isShowing()) {
            return;
        }
        this.mControllerView.setVisibility(0);
        this.mControllerView.enableUserInput();
        this.mControllerView.startAnimation(this.mFadeInAnimation);
        View view = this.mExtraTargetView;
        if (view != null) {
            view.setVisibility(0);
            this.mExtraTargetView.startAnimation(this.mFadeInAnimation);
        }
        OnShowHideListener onShowHideListener = this.mOnShowHideListener;
        if (onShowHideListener != null) {
            onShowHideListener.onShow();
            this.mOnShowHideListener.onRequestBackGroundSettings();
        }
        this.mControllerView.playButtonRequestFocus();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideControllerView() {
        if (isHideEnabled() && isShowing()) {
            this.mControllerView.setVisibility(4);
            this.mControllerView.startAnimation(this.mFadeOutAnimation);
            View view = this.mExtraTargetView;
            if (view != null) {
                view.setVisibility(4);
                this.mExtraTargetView.startAnimation(this.mFadeOutAnimation);
            }
            OnShowHideListener onShowHideListener = this.mOnShowHideListener;
            if (onShowHideListener != null) {
                onShowHideListener.onHide();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showExtraReverseView() {
        if (this.mExtraReverseToggleTargetView != null) {
            this.mOnShowHideListener.onRequestBackGroundSettings();
            this.mExtraReverseToggleTargetView.setVisibility(0);
            this.mExtraReverseToggleTargetView.startAnimation(this.mFadeInAnimation);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideExtraReverseView() {
        View view;
        if (isHideEnabled() && (view = this.mExtraReverseToggleTargetView) != null) {
            view.setVisibility(4);
            this.mExtraReverseToggleTargetView.startAnimation(this.mFadeOutAnimation);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showSystemBars() {
        setSystemBarsVisibility(this.mActivity, true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideSystemBars() {
        if (isHideEnabled()) {
            setSystemBarsVisibility(this.mActivity, false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showActionBar(boolean z) {
        if (this.mActionBarController.isShowing()) {
            return;
        }
        this.mActionBarController.show(z);
    }

    void hideActionBarWithoutAnimation() {
        hideActionBar(false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideActionBar(boolean z) {
        if (isHideEnabled() && this.mActionBarController.isShowing()) {
            this.mActionBarController.hide(z);
        }
    }

    private void startAlphaAnimation(final Drawable drawable, ValueAnimator valueAnimator) {
        valueAnimator.setDuration(ANIMATION_TIME);
        valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.sonyericsson.album.video.player.ShowHideController.2
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator2) {
                drawable.setAlpha(((Integer) valueAnimator2.getAnimatedValue()).intValue());
            }
        });
        valueAnimator.start();
    }

    private void setSystemBarsVisibility(Activity activity, boolean z) {
        if (DeviceProperty.hasHWMenuKey(activity)) {
            return;
        }
        SystemUiVisibilitySetter.setSystemBarsVisibility(activity, z);
    }

    private class ShowHideHandlerTask {
        private ShowHideHandlerTask() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void handleMessage(Message message) {
            switch (message.what) {
                case 0:
                    ShowHideController.this.hideControllerView();
                    ShowHideController.this.hideActionBar(true);
                    ShowHideController.this.hideSystemBars();
                    break;
                case 1:
                    ShowHideController.this.hideControllerView();
                    ShowHideController.this.hideActionBar(true);
                    break;
                case 2:
                    ShowHideController.this.hideSystemBars();
                    break;
                case 3:
                    ShowHideController.this.hideExtraReverseView();
                    break;
                case 4:
                    ShowHideController.this.showControllerView();
                    ShowHideController.this.showActionBar(true);
                    ShowHideController.this.showSystemBars();
                    break;
                case 5:
                    ShowHideController.this.showExtraReverseView();
                    break;
                case 6:
                    ShowHideController.this.showSystemBars();
                    break;
            }
        }
    }

    private static class ShowHideHandler extends Handler {
        private final WeakReference<ShowHideHandlerTask> mTask;

        private ShowHideHandler(ShowHideHandlerTask showHideHandlerTask) {
            if (showHideHandlerTask == null) {
                throw new IllegalArgumentException("Task should not be null.");
            }
            this.mTask = new WeakReference<>(showHideHandlerTask);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            ShowHideHandlerTask showHideHandlerTask = this.mTask.get();
            if (showHideHandlerTask != null) {
                showHideHandlerTask.handleMessage(message);
            }
            super.handleMessage(message);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void clear() {
            removeMessages(0);
            removeMessages(1);
            removeMessages(2);
            removeMessages(3);
            removeMessages(5);
            removeMessages(6);
            removeMessages(4);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void hide(int i) {
            removeMessages(0);
            removeMessages(1);
            removeMessages(2);
            sendEmptyMessageDelayed(0, i);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void hidePlayController(int i) {
            removeMessages(0);
            removeMessages(1);
            removeMessages(2);
            long j = i;
            sendEmptyMessageDelayed(1, j);
            sendEmptyMessageDelayed(2, j);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void hideNavigation(int i) {
            removeMessages(2);
            sendEmptyMessageDelayed(2, i);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void hideExtraReverseTargetView(int i) {
            removeMessages(3);
            sendEmptyMessageDelayed(3, i);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void show() {
            removeMessages(0);
            removeMessages(1);
            removeMessages(2);
            sendEmptyMessage(4);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void showAndDelayedHide() {
            removeMessages(0);
            removeMessages(1);
            removeMessages(2);
            sendEmptyMessage(4);
            sendEmptyMessageDelayed(0, 3000L);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void showExtraReverseTargetView() {
            removeMessages(3);
            sendEmptyMessage(5);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void showNavigation() {
            removeMessages(2);
            sendEmptyMessage(6);
        }
    }
}
