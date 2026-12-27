package com.sonymobile.cinemapro.view.tutorial;

import android.content.Context;
import android.graphics.Point;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import android.widget.ViewFlipper;
import com.sonymobile.cinemapro.C1007R;

/* JADX INFO: loaded from: classes.dex */
public class TutorialContainerView extends FrameLayout {
    private ViewFlipper mViewFlipper;

    public TutorialContainerView(Context context) {
        super(context);
    }

    public TutorialContainerView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public TutorialContainerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.mViewFlipper = (ViewFlipper) findViewById(C1007R.id.flipper_view);
    }

    public ViewFlipper getViewFlipper() {
        return this.mViewFlipper;
    }

    public static final class TutorialView extends RelativeLayout {
        private TutorialContentView.TutorialContent mContent;
        private TutorialContentView mContentView;
        private TutorialContentView.OnClickCloseButtonListener mOnClickCloseButtonListener;

        public TutorialView(Context context) {
            super(context);
        }

        public TutorialView(Context context, AttributeSet attributeSet, int i) {
            super(context, attributeSet, i);
        }

        public TutorialView(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        @Override // android.view.View
        public boolean getGlobalVisibleRect(Rect rect, Point point) {
            TutorialContentView tutorialContentView = this.mContentView;
            if (tutorialContentView == null) {
                rect.set(0, 0, 0, 0);
                return false;
            }
            return tutorialContentView.getGlobalVisibleRect(rect, point);
        }

        protected void setOnClickCloseButtonListener(TutorialContentView.OnClickCloseButtonListener onClickCloseButtonListener) {
            if (this.mContent == null) {
                return;
            }
            this.mOnClickCloseButtonListener = onClickCloseButtonListener;
            TutorialContentView tutorialContentView = this.mContentView;
            if (tutorialContentView != null) {
                tutorialContentView.setOnClickCloseButtonListener(onClickCloseButtonListener);
            }
        }

        protected TutorialContentView.TutorialContent getContent() {
            return this.mContent;
        }

        protected boolean setContent(TutorialContentView.TutorialContent tutorialContent) {
            TutorialContentView.TutorialContent tutorialContent2 = this.mContent;
            if (tutorialContent2 != null && tutorialContent2.equalsWith(tutorialContent)) {
                return false;
            }
            this.mContent = tutorialContent;
            if (tutorialContent == null) {
                return false;
            }
            onLayoutToLandscape();
            TutorialContentView tutorialContentView = this.mContentView;
            if (tutorialContentView == null) {
                return false;
            }
            tutorialContentView.setVisibility(0);
            return true;
        }

        protected void release() {
            removeAllViews();
            this.mContentView = null;
            this.mContent = null;
        }

        private TutorialContentView attachContentView(int i) {
            inflate(getContext(), i, this);
            View childAt = getChildAt(getChildCount() - 1);
            if (!TutorialContentView.class.isAssignableFrom(childAt.getClass())) {
                removeAllViews();
                return null;
            }
            return (TutorialContentView) childAt;
        }

        private void onLayoutToLandscape() {
            TutorialContentView tutorialContentViewAttachContentView = attachContentView(this.mContent.mLayoutId);
            this.mContentView = tutorialContentViewAttachContentView;
            if (tutorialContentViewAttachContentView == null) {
                return;
            }
            tutorialContentViewAttachContentView.setContent(this.mContent);
            this.mContentView.setOnClickCloseButtonListener(this.mOnClickCloseButtonListener);
        }
    }
}
