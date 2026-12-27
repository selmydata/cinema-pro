package com.sonyericsson.album.video.player;

import android.content.Context;
import android.view.View;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.widget.ImageView;
import android.widget.TextView;
import com.sonyericsson.album.video.C0686R;

/* JADX INFO: loaded from: classes.dex */
class FeedbackController {
    private static final int FEEDBACK_ANIMATION_DURATION = 1000;
    private static final int FEEDBACK_ANIMATION_START_OFFSET = 200;
    private final AlphaAnimation mAlphaAnimation;
    private final Context mContext;
    private FeedbackType mCurrentFeedbackType;
    private final ImageView mFeedbackIcon;
    private final TextView mFeedbackText;
    private final View mFeedbackView;
    private int mLastFlashSpan;
    private final IFeedbackControllerListener mListener;

    enum FeedbackType {
        FlashForwardFeedback,
        FlashBackwardFeedback
    }

    interface IFeedbackControllerListener {
        void onChangeFeedbackType(FeedbackType feedbackType);

        void onHideFeedback();

        void onShowFeedback();
    }

    FeedbackController(Context context, View view, TextView textView, ImageView imageView, IFeedbackControllerListener iFeedbackControllerListener) {
        AlphaAnimation alphaAnimation = new AlphaAnimation(1.0f, 0.0f);
        this.mAlphaAnimation = alphaAnimation;
        if (context == null || textView == null || view == null || imageView == null || iFeedbackControllerListener == null) {
            throw new IllegalArgumentException("parameters must not be null !");
        }
        this.mContext = context;
        this.mFeedbackView = view;
        this.mFeedbackText = textView;
        this.mFeedbackIcon = imageView;
        this.mListener = iFeedbackControllerListener;
        alphaAnimation.setStartOffset(200L);
        alphaAnimation.setDuration(1000L);
        alphaAnimation.setFillEnabled(true);
        alphaAnimation.setFillAfter(true);
        alphaAnimation.setAnimationListener(new Animation.AnimationListener() { // from class: com.sonyericsson.album.video.player.FeedbackController.1
            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                FeedbackController.this.mCurrentFeedbackType = null;
                FeedbackController.this.mFeedbackView.setVisibility(8);
                FeedbackController.this.mListener.onHideFeedback();
            }
        });
    }

    void showFlashFeedback(int i, boolean z) {
        int i2;
        if (i < 0) {
            this.mLastFlashSpan = 0;
            return;
        }
        int flashSpan = getFlashSpan(i / 1000, z ? FeedbackType.FlashForwardFeedback : FeedbackType.FlashBackwardFeedback);
        String quantityString = this.mContext.getResources().getQuantityString(C0686R.plurals.mv_second_txt, flashSpan, Integer.valueOf(flashSpan));
        if (z) {
            i2 = C0686R.drawable.mvp_feedback_flash_forward_10sec_icn;
        } else {
            i2 = C0686R.drawable.mvp_feedback_flash_backward_10sec_icn;
        }
        showFeedbackTextWithIcon(quantityString, i2);
    }

    void hideFeedback() {
        this.mFeedbackView.clearAnimation();
        this.mFeedbackView.setVisibility(8);
    }

    private void showFeedbackTextWithIcon(String str, int i) {
        this.mFeedbackText.setText(str);
        this.mFeedbackText.setTextSize(0, this.mContext.getResources().getDimension(C0686R.dimen.player_controller_feedback_with_icon_text_size));
        this.mFeedbackText.setVisibility(0);
        this.mFeedbackIcon.setBackgroundResource(i);
        this.mFeedbackIcon.setVisibility(0);
        showFeedback();
    }

    private void showFeedback() {
        this.mFeedbackView.setVisibility(0);
        this.mFeedbackView.startAnimation(this.mAlphaAnimation);
        this.mListener.onShowFeedback();
    }

    private int getFlashSpan(int i, FeedbackType feedbackType) {
        if (feedbackType.equals(this.mCurrentFeedbackType)) {
            this.mLastFlashSpan += i;
        } else {
            this.mLastFlashSpan = i;
        }
        setCurrentFeedbackType(feedbackType);
        return this.mLastFlashSpan;
    }

    private void setCurrentFeedbackType(FeedbackType feedbackType) {
        if (feedbackType.equals(this.mCurrentFeedbackType)) {
            return;
        }
        this.mCurrentFeedbackType = feedbackType;
        this.mListener.onChangeFeedbackType(feedbackType);
    }
}
