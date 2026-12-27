package com.sonymobile.cinemapro.view.tutorial;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.RelativeLayout;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class TutorialContentView extends RelativeLayout implements View.OnClickListener {
    protected TutorialContent mContent;
    private OnClickCloseButtonListener mOnClickCloseButtonListener;

    public interface OnClickCloseButtonListener {
        void onClickCloseButton(View view);
    }

    protected abstract void onUpdateViewContent();

    public TutorialContentView(Context context) {
        super(context);
    }

    public TutorialContentView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public TutorialContentView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    protected final void setContent(TutorialContent tutorialContent) {
        this.mContent = tutorialContent;
        onUpdateViewContent();
    }

    protected final void setOnClickCloseButtonListener(OnClickCloseButtonListener onClickCloseButtonListener) {
        this.mOnClickCloseButtonListener = onClickCloseButtonListener;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        notifyOnDoneClicked(view);
    }

    protected void notifyOnDoneClicked(View view) {
        OnClickCloseButtonListener onClickCloseButtonListener = this.mOnClickCloseButtonListener;
        if (onClickCloseButtonListener != null) {
            onClickCloseButtonListener.onClickCloseButton(view);
        }
    }

    protected static class TutorialPageInfo {
        final int pageIndexByType;
        final TutorialType type;

        public TutorialPageInfo(TutorialType tutorialType, int i) {
            this.type = tutorialType;
            this.pageIndexByType = i;
        }
    }

    public static abstract class TutorialContent {
        protected int mLayoutId;
        protected Object[] mParams;
        protected TutorialType mTutorialType;

        protected abstract TutorialPageInfo getCurrentTutorialPageInfo();

        protected abstract TutorialPageInfo getCurrentTutorialPageInfo(int i);

        protected abstract int getPages();

        protected abstract List<TutorialType> getTutorialTypes();

        protected abstract void setupResource();

        protected TutorialContent() {
            this(null);
        }

        protected TutorialContent(TutorialType tutorialType) {
            this(tutorialType, null);
        }

        protected TutorialContent(TutorialType tutorialType, Object... objArr) {
            this.mTutorialType = tutorialType;
            setupResource();
            this.mParams = objArr;
        }

        protected boolean equalsWith(TutorialContent tutorialContent) {
            return tutorialContent != null && getClass().equals(tutorialContent.getClass());
        }
    }
}
