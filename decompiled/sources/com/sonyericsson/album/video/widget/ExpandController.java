package com.sonyericsson.album.video.widget;

import android.content.Context;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.DecelerateInterpolator;
import android.widget.ImageView;

/* JADX INFO: loaded from: classes.dex */
public class ExpandController {
    private static final long FADE_ANIMATION_DURATION_MSEC = 60;
    private static final int FADE_IN_ANIMATION_START_OFFSET = 0;
    private static final int FADE_OUT_ANIMATION_START_OFFSET = 60;
    private static final long SCROLL_ANIMATION_DURATION_MSEC = 200;
    private final AccessibilityManager mAccessibilityManager;
    private final ScrollAnimation.OnAnimationListener mAnimationListener = new ScrollAnimation.OnAnimationListener() { // from class: com.sonyericsson.album.video.widget.ExpandController.1
        @Override // com.sonyericsson.album.video.widget.ScrollAnimation.OnAnimationListener
        public void onAnimationStart(boolean z) {
        }

        @Override // com.sonyericsson.album.video.widget.ScrollAnimation.OnAnimationListener
        public void onAnimationEnd(boolean z) {
            ExpandController.this.setExpandButtonIcon(z);
        }
    };
    private final int mClosedContentDescriptionId;
    private final int mClosedResouceIconId;
    private final Context mContext;
    private final ImageView mExpandButton;
    private final View mExpandButtonSelector;
    private final View mExpandTarget;
    private final ExpandType mExpandType;
    private final int mExpandedContentDescriptionId;
    private final int mExpandedResouceIconId;
    private Animation mFadeinAnimation;
    private Animation mFadeoutAnimation;
    private boolean mIsEnable;
    private boolean mIsExpanded;
    private final View.OnLayoutChangeListener mLayoutChangeListener;
    private final OnExpandListener mOnExpandListener;
    private ScrollAnimation mScrollAnimation;
    private final View mScrollTarget;

    public enum ExpandType {
        SCROLL,
        VISIBILITY
    }

    public interface OnExpandListener {
        void onExpand(boolean z, boolean z2);
    }

    public ExpandController(Context context, ExpandType expandType, ImageView imageView, View view, View view2, View view3, int i, int i2, int i3, int i4, OnExpandListener onExpandListener, boolean z) {
        if (context == null || imageView == null || view == null || expandType == null) {
            throw new IllegalArgumentException("parameter should not be null");
        }
        this.mContext = context;
        this.mExpandType = expandType;
        this.mExpandButton = imageView;
        this.mExpandButtonSelector = view3;
        this.mExpandTarget = view;
        this.mScrollTarget = view2;
        view2.setY(0.0f);
        this.mOnExpandListener = onExpandListener;
        this.mExpandedResouceIconId = i;
        this.mExpandedContentDescriptionId = i2;
        this.mClosedResouceIconId = i3;
        this.mClosedContentDescriptionId = i4;
        this.mAccessibilityManager = (AccessibilityManager) context.getSystemService("accessibility");
        view3.setOnClickListener(new View.OnClickListener() { // from class: com.sonyericsson.album.video.widget.ExpandController.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view4) {
                if (ExpandController.this.mIsEnable) {
                    if (ExpandController.this.mIsExpanded) {
                        ExpandController.this.expand(false, true);
                    } else {
                        ExpandController.this.expand(true, true);
                    }
                }
            }
        });
        setIsExpanded(z);
        if (expandType.equals(ExpandType.SCROLL)) {
            createScrollAnimation();
            View.OnLayoutChangeListener onLayoutChangeListener = new View.OnLayoutChangeListener() { // from class: com.sonyericsson.album.video.widget.ExpandController.3
                @Override // android.view.View.OnLayoutChangeListener
                public void onLayoutChange(View view4, int i5, int i6, int i7, int i8, int i9, int i10, int i11, int i12) {
                    if (i12 - i10 != i8 - i6) {
                        if (ExpandController.this.mScrollAnimation == null) {
                            ExpandController.this.createScrollAnimation();
                            ExpandController expandController = ExpandController.this;
                            expandController.startScrollAnimation(expandController.mIsExpanded);
                            return;
                        }
                        ExpandController.this.mScrollAnimation.setMaxScrollLength(ExpandController.this.mExpandTarget.getHeight());
                    }
                }
            };
            this.mLayoutChangeListener = onLayoutChangeListener;
            view.addOnLayoutChangeListener(onLayoutChangeListener);
            return;
        }
        this.mLayoutChangeListener = null;
    }

    public void destroy() {
        View.OnLayoutChangeListener onLayoutChangeListener = this.mLayoutChangeListener;
        if (onLayoutChangeListener != null) {
            this.mExpandTarget.removeOnLayoutChangeListener(onLayoutChangeListener);
        }
        this.mExpandButtonSelector.setOnClickListener(null);
    }

    public void setEnable(boolean z) {
        if (z == this.mIsEnable) {
            return;
        }
        if (z) {
            setExpandButtonVisibility(true);
        } else {
            setExpandButtonVisibility(false);
            expand(false, false);
        }
        this.mIsEnable = z;
    }

    public void expand(boolean z) {
        expand(z, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setExpandButtonIcon(boolean z) {
        if (z) {
            int i = this.mExpandedResouceIconId;
            if (i > 0) {
                this.mExpandButton.setImageResource(i);
                int i2 = this.mExpandedContentDescriptionId;
                if (i2 != -1) {
                    this.mExpandButton.setContentDescription(this.mContext.getString(i2));
                    return;
                }
                return;
            }
            this.mExpandButton.setImageDrawable(null);
            this.mExpandButton.setContentDescription("");
            return;
        }
        int i3 = this.mClosedResouceIconId;
        if (i3 > 0) {
            this.mExpandButton.setImageResource(i3);
            int i4 = this.mClosedContentDescriptionId;
            if (i4 != -1) {
                this.mExpandButton.setContentDescription(this.mContext.getString(i4));
                return;
            }
            return;
        }
        this.mExpandButton.setImageDrawable(null);
        this.mExpandButton.setContentDescription("");
    }

    private void setExpandViewVisibility(boolean z) {
        if (z) {
            this.mExpandTarget.setVisibility(0);
            setExpandButtonIcon(true);
        } else {
            this.mExpandTarget.setVisibility(isExpandTypeScroll() ? 4 : 8);
            setExpandButtonIcon(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void createScrollAnimation() {
        if (!isExpandTypeScroll() || this.mExpandTarget.getHeight() == 0) {
            return;
        }
        createFadeAnimation();
        ScrollAnimation scrollAnimation = new ScrollAnimation(this.mScrollTarget, this.mExpandTarget.getHeight(), this.mIsExpanded, this.mAnimationListener);
        this.mScrollAnimation = scrollAnimation;
        scrollAnimation.setDuration(200L);
        this.mScrollAnimation.setInterpolator(new DecelerateInterpolator());
        setExpandViewVisibility(this.mIsExpanded);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startScrollAnimation(boolean z) {
        Animation animation;
        if (this.mScrollAnimation == null || this.mFadeinAnimation == null || (animation = this.mFadeoutAnimation) == null) {
            return;
        }
        if (z) {
            this.mExpandTarget.setVisibility(0);
            this.mExpandTarget.startAnimation(this.mFadeinAnimation);
        } else {
            this.mExpandTarget.startAnimation(animation);
        }
        this.mScrollAnimation.startAnimation(z);
    }

    private boolean isExpandTypeScroll() {
        return this.mExpandType.equals(ExpandType.SCROLL);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void expand(boolean z, boolean z2) {
        if (this.mAccessibilityManager.isTouchExplorationEnabled()) {
            z = true;
        }
        if (z == this.mIsExpanded) {
            return;
        }
        if (isExpandTypeScroll()) {
            startScrollAnimation(z);
        } else {
            setExpandViewVisibility(z);
        }
        OnExpandListener onExpandListener = this.mOnExpandListener;
        if (onExpandListener != null) {
            onExpandListener.onExpand(z, z2);
        }
        this.mIsExpanded = z;
    }

    private void createFadeAnimation() {
        if (this.mFadeinAnimation == null || this.mFadeoutAnimation == null) {
            AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
            this.mFadeinAnimation = alphaAnimation;
            alphaAnimation.setStartOffset(0L);
            this.mFadeinAnimation.setDuration(FADE_ANIMATION_DURATION_MSEC);
            AlphaAnimation alphaAnimation2 = new AlphaAnimation(1.0f, 0.0f);
            this.mFadeoutAnimation = alphaAnimation2;
            alphaAnimation2.setStartOffset(FADE_ANIMATION_DURATION_MSEC);
            this.mFadeoutAnimation.setDuration(FADE_ANIMATION_DURATION_MSEC);
            Animation.AnimationListener animationListener = new Animation.AnimationListener() { // from class: com.sonyericsson.album.video.widget.ExpandController.4
                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationRepeat(Animation animation) {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationStart(Animation animation) {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationEnd(Animation animation) {
                    if (animation.equals(ExpandController.this.mFadeoutAnimation)) {
                        ExpandController.this.mExpandTarget.setVisibility(4);
                    }
                }
            };
            this.mFadeinAnimation.setAnimationListener(animationListener);
            this.mFadeoutAnimation.setAnimationListener(animationListener);
        }
    }

    private void setIsExpanded(boolean z) {
        setExpandButtonVisibility(true);
        this.mIsEnable = true;
        setExpandViewVisibility(z);
        if (isExpandTypeScroll() && !z) {
            this.mScrollTarget.setY(this.mExpandTarget.getHeight());
        }
        OnExpandListener onExpandListener = this.mOnExpandListener;
        if (onExpandListener != null) {
            onExpandListener.onExpand(z, false);
        }
        this.mIsExpanded = z;
    }

    private void setExpandButtonVisibility(boolean z) {
        if (!this.mAccessibilityManager.isTouchExplorationEnabled() && z) {
            this.mExpandButton.setVisibility(0);
            this.mExpandButtonSelector.setVisibility(0);
        } else {
            this.mExpandButton.setVisibility(8);
            this.mExpandButtonSelector.setVisibility(8);
        }
    }
}
