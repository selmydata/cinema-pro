package com.sonymobile.album.cinema.common.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.Menu;
import android.widget.LinearLayout;
import android.widget.Space;
import androidx.appcompat.widget.ActionMenuView;

/* JADX INFO: loaded from: classes.dex */
public class ActionMenuViewWrapper extends LinearLayout {
    private ActionMenuView mActionMenuView;
    private LinearLayout.LayoutParams mActionMenuViewLayoutParams;

    public ActionMenuViewWrapper(Context context) {
        this(context, null);
    }

    public ActionMenuViewWrapper(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ActionMenuViewWrapper(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        setOrientation(0);
        setGravity(16);
        ActionMenuView actionMenuView = new ActionMenuView(getContext());
        this.mActionMenuView = actionMenuView;
        actionMenuView.setMinimumHeight(getMinimumHeight());
        this.mActionMenuViewLayoutParams = new LinearLayout.LayoutParams(-2, -2);
        addView(new Space(getContext()), new LinearLayout.LayoutParams(-2, -2, 1.0f));
        addView(this.mActionMenuView, this.mActionMenuViewLayoutParams);
        addView(new Space(getContext()), new LinearLayout.LayoutParams(-2, -2, 1.0f));
    }

    public ActionMenuView getActionMenuView() {
        return this.mActionMenuView;
    }

    public void relayout() {
        Menu menu = this.mActionMenuView.getMenu();
        this.mActionMenuViewLayoutParams.weight = 0.0f;
        int size = menu.size();
        for (int i = 0; i < size; i++) {
            if (menu.getItem(i).isVisible()) {
                this.mActionMenuViewLayoutParams.weight += 1.0f;
            }
        }
        requestLayout();
    }
}
