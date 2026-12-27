package com.sonyericsson.album.video.widget;

import android.view.View;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;

/* JADX INFO: loaded from: classes.dex */
public class ScrollAnimation {
    private static final long DEFAULT_DURATION_MSEC = 1000;
    private boolean mIsAnimated;
    private boolean mIsForward;
    private final OnAnimationListener mListener;
    private int mMaxScrollLength;
    private int mOriginY;
    private int mScrollLength;
    private long mStartTime;
    private final View mTargetView;
    private long mDuration = 1000;
    private Interpolator mInterpolator = new LinearInterpolator();
    private final Runnable mAnimator = new Runnable() { // from class: com.sonyericsson.album.video.widget.ScrollAnimation.1
        @Override // java.lang.Runnable
        public void run() {
            ScrollAnimation scrollAnimation = ScrollAnimation.this;
            int moveY = scrollAnimation.getMoveY(scrollAnimation.mScrollLength, ScrollAnimation.this.mStartTime);
            if (ScrollAnimation.this.mIsForward) {
                ScrollAnimation.this.mTargetView.setY(ScrollAnimation.this.mOriginY - moveY);
            } else {
                ScrollAnimation.this.mTargetView.setY(ScrollAnimation.this.mOriginY + moveY);
            }
            if (ScrollAnimation.this.mScrollLength <= moveY) {
                ScrollAnimation.this.mIsAnimated = false;
                ScrollAnimation.this.mListener.onAnimationEnd(ScrollAnimation.this.mIsForward);
            } else {
                ScrollAnimation.this.mTargetView.postOnAnimation(this);
            }
        }
    };

    public interface OnAnimationListener {
        void onAnimationEnd(boolean z);

        void onAnimationStart(boolean z);
    }

    public ScrollAnimation(View view, int i, boolean z, OnAnimationListener onAnimationListener) {
        if (view == null || onAnimationListener == null) {
            throw new IllegalArgumentException("parameters are not allowed to be null.");
        }
        this.mTargetView = view;
        this.mMaxScrollLength = i;
        this.mScrollLength = i;
        this.mIsForward = z;
        this.mListener = onAnimationListener;
        if (z) {
            return;
        }
        view.setY(i);
    }

    public void setDuration(long j) {
        this.mDuration = j;
    }

    public void setInterpolator(Interpolator interpolator) {
        this.mInterpolator = interpolator;
    }

    public void startAnimation(boolean z) {
        if (this.mIsAnimated && this.mIsForward == z) {
            return;
        }
        int y = (int) this.mTargetView.getY();
        this.mOriginY = y;
        if (z) {
            this.mScrollLength = y;
        } else {
            this.mScrollLength = this.mMaxScrollLength - y;
        }
        this.mIsAnimated = true;
        this.mIsForward = z;
        this.mStartTime = System.currentTimeMillis();
        this.mTargetView.postOnAnimation(this.mAnimator);
        this.mListener.onAnimationStart(this.mIsForward);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getMoveY(int i, long j) {
        long jCurrentTimeMillis = System.currentTimeMillis() - j;
        long j2 = this.mDuration;
        if (jCurrentTimeMillis >= j2) {
            return i;
        }
        return (int) (i * this.mInterpolator.getInterpolation(jCurrentTimeMillis / j2));
    }

    public void setMaxScrollLength(int i) {
        int i2 = this.mMaxScrollLength;
        if (i2 == i) {
            return;
        }
        if (!this.mIsForward) {
            if (this.mIsAnimated) {
                this.mScrollLength += i - i2;
            } else {
                View view = this.mTargetView;
                view.setY(view.getY() + (i - i2));
            }
        }
        this.mMaxScrollLength = i;
    }
}
