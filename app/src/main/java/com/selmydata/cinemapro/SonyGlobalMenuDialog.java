package com.selmydata.cinemapro;

import android.app.Activity;
import android.graphics.Color;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.util.LinkedHashMap;
import java.util.Map;

/** Native action-list menu. The option drum remains reserved for individual camera settings. */
final class SonyGlobalMenuDialog {
    static final int ACTION_PROJECT_NAME = 0;
    static final int ACTION_RESCAN_CAMERAS = 1;
    static final int ACTION_RESET_SETTINGS = 2;
    static final int ACTION_TOGGLE_HISTOGRAM = 3;

    static final int GUIDE_OFF = 0;
    static final int GUIDE_239 = 1;
    static final int GUIDE_16_9 = 2;
    static final int GUIDE_4_3 = 3;
    static final int GUIDE_1_1 = 4;

    interface Listener {
        void onAction(int action);
        void onFrameGuideSelected(int selection);
    }

    private static final String OVERLAY_TAG = "cinema-pro-global-menu-overlay";

    private SonyGlobalMenuDialog() {}

    static void show(Activity activity, int selectedGuide, boolean histogramEnabled,
                     Listener listener) {
        if (activity == null || activity.isFinishing()) return;
        FrameLayout host = activity.findViewById(R.id.control_frame);
        if (host == null) return;

        View old = host.findViewWithTag(OVERLAY_TAG);
        if (old != null) host.removeView(old);

        View overlay = LayoutInflater.from(activity).inflate(
                R.layout.dialog_setting_base, host, false);
        overlay.setTag(OVERLAY_TAG);
        host.addView(overlay, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));

        TextView title = overlay.findViewById(R.id.top_title);
        if (title != null) title.setText("MENU");
        View actionBar = overlay.findViewById(R.id.setting_view);
        View cancel = overlay.findViewById(R.id.alt_button);
        View confirm = overlay.findViewById(R.id.ok_button);
        if (actionBar != null) actionBar.setVisibility(View.GONE);
        if (cancel != null) cancel.setVisibility(View.GONE);
        if (confirm != null) confirm.setVisibility(View.GONE);

        FrameLayout content = overlay.findViewById(R.id.custom_content);
        if (content == null) {
            host.removeView(overlay);
            return;
        }
        content.removeAllViews();
        View menu = LayoutInflater.from(activity).inflate(
                R.layout.dialog_global_menu_native, content, false);
        content.addView(menu, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));

        View histogramRow = menu.findViewById(R.id.menu_histogram);
        TextView histogramValue = menu.findViewById(R.id.menu_histogram_value);
        if (histogramValue != null) histogramValue.setText(histogramEnabled ? "ON" : "OFF");

        final boolean[] dismissed = {false};
        Runnable dismiss = () -> {
            if (dismissed[0]) return;
            dismissed[0] = true;
            if (overlay.getParent() instanceof ViewGroup) {
                ((ViewGroup) overlay.getParent()).removeView(overlay);
            }
        };

        bindAction(menu, R.id.menu_project_name, ACTION_PROJECT_NAME, dismiss, listener);
        bindAction(menu, R.id.menu_rescan_cameras, ACTION_RESCAN_CAMERAS, dismiss, listener);
        bindAction(menu, R.id.menu_reset_settings, ACTION_RESET_SETTINGS, dismiss, listener);
        bindAction(menu, R.id.menu_histogram, ACTION_TOGGLE_HISTOGRAM, dismiss, listener);

        Map<Integer, Integer> guideViews = new LinkedHashMap<>();
        guideViews.put(R.id.guide_off, GUIDE_OFF);
        guideViews.put(R.id.guide_239, GUIDE_239);
        guideViews.put(R.id.guide_16_9, GUIDE_16_9);
        guideViews.put(R.id.guide_4_3, GUIDE_4_3);
        guideViews.put(R.id.guide_1_1, GUIDE_1_1);
        for (Map.Entry<Integer, Integer> entry : guideViews.entrySet()) {
            TextView option = menu.findViewById(entry.getKey());
            if (option == null) continue;
            int selection = entry.getValue();
            option.setClickable(true);
            option.setFocusable(true);
            option.setSelected(selection == selectedGuide);
            styleGuideOption(activity, option, selection == selectedGuide);
            option.setOnClickListener(v -> {
                dismiss.run();
                if (listener != null) listener.onFrameGuideSelected(selection);
            });
        }

        View left = overlay.findViewById(R.id.left);
        View bottom = overlay.findViewById(R.id.bottom);
        View viewfinder = overlay.findViewById(R.id.view_finder_area);
        View.OnClickListener close = v -> dismiss.run();
        if (left != null) left.setOnClickListener(close);
        if (bottom != null) bottom.setOnClickListener(close);
        if (viewfinder != null) viewfinder.setOnClickListener(close);
        overlay.setOnClickListener(close);
        overlay.setFocusableInTouchMode(true);
        overlay.setOnKeyListener((v, keyCode, event) -> {
            if (keyCode == KeyEvent.KEYCODE_BACK && event.getAction() == KeyEvent.ACTION_UP) {
                dismiss.run();
                return true;
            }
            return false;
        });
        overlay.requestFocus();
    }

    private static void bindAction(View menu, int viewId, int action, Runnable dismiss,
                                   Listener listener) {
        View target = menu.findViewById(viewId);
        if (target == null) return;
        target.setClickable(true);
        target.setFocusable(true);
        target.setOnClickListener(v -> {
            dismiss.run();
            if (listener != null) listener.onAction(action);
        });
    }

    private static void styleGuideOption(Activity activity, TextView option, boolean selected) {
        option.setBackgroundColor(selected
                ? activity.getColor(R.color.setting_picker_center_color) : Color.TRANSPARENT);
        option.setTextColor(activity.getColor(selected
                ? R.color.cinema_pro_text_color_activated
                : R.color.cinema_pro_text_color_primary));
    }
}