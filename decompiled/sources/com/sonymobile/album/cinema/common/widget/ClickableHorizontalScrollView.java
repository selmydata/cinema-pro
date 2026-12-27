package com.sonymobile.album.cinema.common.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.HorizontalScrollView;

/* JADX INFO: loaded from: classes.dex */
public class ClickableHorizontalScrollView extends HorizontalScrollView {
    private View mParentView;
    private float mScrollX1;
    private float mScrollX2;

    public ClickableHorizontalScrollView(Context context) {
        super(context);
        this.mScrollX1 = 0.0f;
        this.mScrollX2 = 0.0f;
    }

    public ClickableHorizontalScrollView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mScrollX1 = 0.0f;
        this.mScrollX2 = 0.0f;
    }

    public ClickableHorizontalScrollView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mScrollX1 = 0.0f;
        this.mScrollX2 = 0.0f;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0058  */
    @Override // android.widget.HorizontalScrollView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        motionEvent.offsetLocation(getX(), getY());
        if (this.mParentView == null && getParent() != null && (getParent() instanceof View)) {
            this.mParentView = (View) getParent();
        }
        if (this.mParentView != null) {
            int action = motionEvent.getAction();
            if (action == 0) {
                this.mScrollX1 = motionEvent.getX();
                this.mParentView.onTouchEvent(motionEvent);
            } else if (action == 1) {
                this.mParentView.onTouchEvent(motionEvent);
            } else if (action == 2) {
                float x = motionEvent.getX();
                this.mScrollX2 = x;
                if (Math.abs(x - this.mScrollX1) > 10.0f) {
                    motionEvent.setAction(3);
                    this.mParentView.onTouchEvent(motionEvent);
                    motionEvent.setAction(2);
                }
            } else if (action == 3) {
                this.mParentView.onTouchEvent(motionEvent);
            }
        }
        return super.onTouchEvent(motionEvent);
    }
}
