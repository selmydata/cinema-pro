package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.FrameLayout;
import android.widget.TextView;

import com.selmydata.cinemapro.R;

/**
 * Small compatibility implementation of Sony's SettingsButton view.
 * It inflates the recovered original one-line/two-line XML content and
 * preserves its title/value IDs so the host Activity can bind the controls.
 */
public final class SettingsButton extends FrameLayout {
    private static final String APP_NS = "http://schemas.android.com/apk/res-auto";
    private TextView titleView;
    private TextView valueView;

    public SettingsButton(Context context) {
        this(context, null);
    }

    public SettingsButton(Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }

    public SettingsButton(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        inflateRecoveredLayout(context, attrs);
    }

    private void inflateRecoveredLayout(Context context, AttributeSet attrs) {
        int style = attrs == null ? 1 : attrs.getAttributeIntValue(APP_NS, "style", 1);
        int layoutId = style == 0
                ? R.layout.view_settings_button_one_line
                : R.layout.view_settings_button_two_line;
        LayoutInflater.from(context).inflate(layoutId, this, true);

        titleView = findViewById(R.id.title);
        valueView = findViewById(R.id.value);
        if (attrs == null) return;

        String title = readStringAttribute(context, attrs, "title");
        String value = readStringAttribute(context, attrs, "value");
        if (titleView != null && title != null) titleView.setText(title);
        if (valueView != null && value != null) valueView.setText(value);

        int valueId = attrs.getAttributeResourceValue(APP_NS, "value_id", 0);
        if (valueView != null && valueId != 0) valueView.setId(valueId);
    }

    private static String readStringAttribute(Context context, AttributeSet attrs, String name) {
        int resourceId = attrs.getAttributeResourceValue(APP_NS, name, 0);
        if (resourceId != 0) {
            try {
                return context.getString(resourceId);
            } catch (RuntimeException ignored) {
                // Fall through to the literal attribute value.
            }
        }
        return attrs.getAttributeValue(APP_NS, name);
    }

    public void setTitle(String title) {
        if (titleView != null) titleView.setText(title);
    }

    public void setValue(String value) {
        if (valueView != null) valueView.setText(value);
    }

    public void setTextColorEnabled(boolean enabled) {
        if (valueView == null) return;
        ColorStateList colors = getResources().getColorStateList(
                enabled ? R.color.cinema_pro_color_state_accent_text
                        : R.color.cinema_pro_color_state_primary_text,
                getContext().getTheme());
        valueView.setTextColor(colors);
    }
}
