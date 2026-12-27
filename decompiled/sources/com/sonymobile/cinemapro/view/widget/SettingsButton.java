package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.widget.FrameLayout;
import android.widget.TextView;
import com.sonymobile.cinemapro.C1007R;

/* JADX INFO: loaded from: classes.dex */
public class SettingsButton extends FrameLayout {
    private static final int STYLE_ONE_LINE = 0;
    private static final int STYLE_TWO_LINE = 1;
    private int mStyle;
    private String mTitle;
    private TextView mTitleTextView;
    private String mValue;
    private int mValueId;
    private TextView mValueTextView;

    public SettingsButton(Context context) {
        super(context);
        init(context, null);
    }

    public SettingsButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init(context, attributeSet);
    }

    public SettingsButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init(context, attributeSet);
    }

    private void init(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, C1007R.styleable.SettingsButton);
        this.mTitle = typedArrayObtainStyledAttributes.getString(1);
        this.mValue = typedArrayObtainStyledAttributes.getString(2);
        this.mStyle = typedArrayObtainStyledAttributes.getInt(0, 0);
        this.mValueId = typedArrayObtainStyledAttributes.getResourceId(3, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        if (this.mStyle == 0) {
            inflate(getContext(), C1007R.layout.view_settings_button_one_line, this);
        } else {
            inflate(getContext(), C1007R.layout.view_settings_button_two_line, this);
        }
        this.mTitleTextView = (TextView) findViewById(C1007R.id.title);
        TextView textView = (TextView) findViewById(C1007R.id.value);
        this.mValueTextView = textView;
        textView.setId(this.mValueId);
        this.mTitleTextView.setText(this.mTitle);
        this.mValueTextView.setText(this.mValue);
    }

    public void setTitle(String str) {
        this.mTitle = str;
        TextView textView = this.mTitleTextView;
        if (textView != null) {
            textView.setText(str);
        }
    }

    public void setValue(String str) {
        this.mValue = str;
        TextView textView = this.mValueTextView;
        if (textView != null) {
            textView.setText(str);
        }
    }

    public void setTextColorEnabled(boolean z) {
        TextView textView = this.mValueTextView;
        if (textView != null) {
            textView.setTextColor(getResources().getColorStateList(z ? C1007R.color.cinema_pro_color_state_accent_text : C1007R.color.cinema_pro_color_state_primary_text, getContext().getTheme()));
        }
    }
}
